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

import 'package:fiber_app/src/provider/debug/explain/rebuild_reason.dart';
import 'package:fiber_app/src/provider/debug/stats/debug_consumer_id.dart';
import 'package:fiber_app/src/provider/debug/stats/debug_notifier_id.dart';
import 'package:flutter/foundation.dart';

/// Why a `ProviderBuilder` rebuilt, see `ProviderDebug.explainRebuilds`.
///
/// Use it to find what made a part of a screen rebuild: the reason, the
/// selected values that changed, and the method that notified. Read the
/// recent ones in `ProviderDebug.rebuildLog`, or turn on the printing:
///
/// ```dart
/// ProviderDebug.explainRebuilds = true;
/// // Prints, for each rebuild:
/// // provider: [cart] rebuilt: select[1] false → true, after CartVM.toggle (cart_vm.dart:42:5)
/// ```
@immutable
final class RebuildExplanation {
  /// The `ConsumerStats.id` of the builder.
  final DebugConsumerId consumerId;

  /// The `ConsumerStats.label` of the builder.
  final String label;

  /// Why the builder ran.
  final RebuildReason reason;

  /// The changes of the selected value, at most 6 (see [totalChanges]), for
  /// example `select[1] false → true`. Empty without select.
  final List<String> changes;

  /// The number of changes found.
  final int totalChanges;

  /// The method that made the last notify before this build, when a notify
  /// caused it: `CartVM.toggle (cart_vm.dart:42:5)`.
  final String? origin;

  /// The number of notifies since the previous build of this builder.
  final int notifies;

  /// Extra information, for example for a `ProviderBuilder.child` rebuilt by
  /// its parent: `same child: only the builder part rebuilt`.
  final String? detail;

  /// The `NotifierStats.id` of the notifier the builder listened to during
  /// this build, `null` when unknown.
  final DebugNotifierId? notifierId;

  /// When the build happened, in microseconds since the epoch, `null` when
  /// unknown.
  final int? timestamp;

  /// The explanation of a build of the builder [consumerId].
  const RebuildExplanation({
    required this.consumerId,
    required this.label,
    required this.reason,
    this.changes = const [],
    this.totalChanges = 0,
    this.origin,
    this.notifies = 0,
    this.detail,
    this.notifierId,
    this.timestamp,
  });

  /// The explanation in one line, without the label:
  /// `select[1] false → true, after CartVM.toggle (cart_vm.dart:42:5)`.
  String get message {
    final buffer = StringBuffer()..write(_reasonText);
    if (origin case final origin?) {
      buffer.write(', after $origin');
      if (notifies > 1) {
        buffer.write(' (+${notifies - 1} other notifies)');
      }
    }
    return buffer.toString();
  }

  String get _reasonText {
    final changesText = _changesText;
    switch (reason) {
      case RebuildReason.selectChanged:
        return changesText.isEmpty ? reason.description : changesText;
      case RebuildReason.shownAgain || RebuildReason.parentRebuilt:
        final details = [?detail, if (changesText.isNotEmpty) changesText];
        return details.isEmpty
            ? reason.description
            : '${reason.description} (${details.join('; ')})';
      case RebuildReason.firstBuild ||
          RebuildReason.notifierChanged ||
          RebuildReason.noSelect ||
          RebuildReason.other:
        return reason.description;
    }
  }

  String get _changesText {
    if (changes.isEmpty) return '';
    final more = totalChanges > changes.length
        ? ', ... ${totalChanges - changes.length} more'
        : '';
    return '${changes.join(', ')}$more';
  }

  /// This explanation as a JSON-compatible map, for DevTools.
  ///
  /// [notifierId] and [timestamp] came after the other keys: a reader must
  /// accept their absence, sent by older apps.
  Map<String, Object?> toJson() => {
    'consumerId': consumerId,
    'label': label,
    'reason': reason.name,
    'changes': changes,
    'totalChanges': totalChanges,
    'origin': origin,
    'notifies': notifies,
    'detail': detail,
    'message': message,
    'notifierId': notifierId,
    'timestamp': timestamp,
  };

  @override
  String toString() => '[$label] rebuilt: $message';
}
