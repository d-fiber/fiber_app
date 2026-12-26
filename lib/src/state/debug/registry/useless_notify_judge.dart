// Copyright (C) 2026 Fiber
//
// All rights reserved. This script, including its code and logic, is the
// exclusive property of Fiber. Redistribution, reproduction,
// or modification of any part of this script is strictly prohibited
// without prior written permission from Fiber.
//
// Conditions of use:
// - The code may not be copied, duplicated, or used, in whole or in part,
//   for any purpose without explicit authorization.
// - Redistribution of this code, with or without modification, is not
//   permitted unless expressly agreed upon by Fiber.
// - The name "Fiber" and any associated branding, logos, or
//   trademarks may not be used to endorse or promote derived products
//   or services without prior written approval.
//
// Disclaimer:
// THIS SCRIPT AND ITS CODE ARE PROVIDED "AS IS" WITHOUT WARRANTY OF ANY KIND,
// EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE, OR NON-INFRINGEMENT. IN NO EVENT SHALL
// Fiber BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
// EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING BUT NOT LIMITED TO LOSS OF USE,
// DATA, PROFITS, OR BUSINESS INTERRUPTION) ARISING OUT OF OR RELATED TO THE USE
// OR INABILITY TO USE THIS SCRIPT, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
//
// Unauthorized copying or reproduction of this script, in whole or in part,
// is a violation of applicable intellectual property laws and will result
// in legal action.

import 'package:fiber_app/src/state/debug/control/debug_protocol.dart';
import 'package:fiber_app/src/state/debug/control/debug_settings.dart';
import 'package:fiber_app/src/state/debug/records/providers/consumer_record.dart';
import 'package:fiber_app/src/state/debug/records/providers/notifier_record.dart';
import 'package:fiber_app/src/state/debug/records/providers/pending_notify.dart';
import 'package:fiber_app/src/state/debug/records/providers/useless_site_count.dart';
import 'package:fiber_app/src/state/debug/trace/stack_frames.dart';
import 'package:flutter/foundation.dart';
import 'package:fiber_app/src/state/debug/support/provider_log_tag.dart';
import 'package:fiber_log/write.dart' show log;

/// Decides which notifies were useless, because no `ProviderBuilder`
/// rebuilt for them, and reports them. Used in debug mode only.
@internal
final class UselessNotifyJudge {
  /// A judge of the notifies of the tracked notifiers.
  const UselessNotifyJudge();

  /// Judges the pending notifies of [notifier] once its builders were
  /// evaluated, when each one that changed is dirty.
  ///
  /// With [isDeferred], some builders are hidden and evaluate when shown:
  /// the notifies are dropped without judging them.
  void resolve({required NotifierRecord notifier, bool isDeferred = false}) {
    final pending = List.of(notifier.pending);
    notifier.pending.clear();
    if (isDeferred) return;
    for (final notify in pending) {
      if (notifier.isUseful(notify: notify)) continue;
      if (notifier.isCheckingOnBuild) {
        // Judged once those builders checked their select.
        notifier.awaiting.add(notify);
      } else {
        _report(notifier: notifier, notify: notify);
      }
    }
  }

  /// Judges the notifies of [notifiers] not evaluated yet as if they were
  /// now.
  void settle(List<NotifierRecord> notifiers) {
    for (final notifier in notifiers) {
      if (notifier.pending.isNotEmpty) {
        resolve(notifier: notifier);
      }
      if (notifier.awaiting.isNotEmpty) {
        judgeAwaiting(notifier: notifier, isForced: true);
      }
    }
  }

  /// [record] was built, or found its select unchanged: the notifies that
  /// waited for its check on build can be judged.
  void settleCheckOnBuild(ConsumerRecord record) {
    if (!record.isCheckingOnBuild) return;
    record.isCheckingOnBuild = false;
    final notifier = record.notifier;
    if (notifier != null && notifier.awaiting.isNotEmpty) {
      judgeAwaiting(notifier: notifier, settled: record);
    }
  }

  /// Judges the notifies that waited for builders checking on build.
  ///
  /// [settled] is a builder that is still dirty, because it is building,
  /// but will not rebuild because of these notifies. With [isForced], the
  /// notifies are judged even if a builder still checks on build.
  void judgeAwaiting({required NotifierRecord notifier, bool isForced = false, ConsumerRecord? settled}) {
    final awaiting = List.of(notifier.awaiting);
    notifier.awaiting.clear();
    for (final notify in awaiting) {
      if (notifier.isUseful(notify: notify, settled: settled)) continue;
      if (!isForced && notifier.isCheckingOnBuild) {
        notifier.awaiting.add(notify);
      } else {
        _report(notifier: notifier, notify: notify);
      }
    }
  }

  /// Counts [notify] as useless for [notifier], posts it to DevTools and
  /// prints it when `ProviderDebug.isWarningOnUselessNotify` asks for it.
  void _report({required NotifierRecord notifier, required PendingNotify notify}) {
    final frames = debugNotifyFrames(notify.stack);
    final origin = frames.isEmpty ? '<unknown>' : frames.first;
    notifier.uselessNotifies++;
    final site = notifier.uselessSites.putIfAbsent(origin, UselessSiteCount.new)
      ..count += 1
      ..stack = frames;
    postProviderEvent(
      eventKind: providerUselessNotifyEvent,
      eventData: {'notifierId': notifier.id, 'notifierType': notifier.type, 'origin': origin, 'count': site.count},
    );
    if (isDebugWarningOnUselessNotify) {
      log.warning(
        message:
            'provider: useless notifyListeners() on '
            '${notifier.type}#${notifier.id}, no ProviderBuilder rebuilt.\n'
            '  called from ${frames.take(3).join('\n              ')}',
        tag: providerLogTag,
      );
    }
  }
}
