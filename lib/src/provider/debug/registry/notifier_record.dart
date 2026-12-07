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

import 'package:fiber_app/src/provider/debug/registry/pending_notify.dart';
import 'package:fiber_app/src/provider/debug/registry/tracked_consumer.dart';
import 'package:fiber_app/src/provider/debug/registry/useless_site_count.dart';
import 'package:fiber_app/src/provider/debug/stats/debug_notifier_id.dart';
import 'package:fiber_app/src/provider/debug/stats/notifier_stats.dart';
import 'package:fiber_app/src/provider/debug/stats/useless_notify_site.dart';
import 'package:flutter/foundation.dart';

/// What the tracking knows of one notifier.
@internal
final class NotifierRecord {
  /// The number given to the notifier, from 1.
  final DebugNotifierId id;

  /// The runtime type of the notifier.
  final String type;

  /// Whether it is listed in the stats; a reset removes the unused ones.
  bool isListed = false;

  /// See [NotifierStats.notifies].
  int notifies = 0;

  /// The sequence number of the last update of a `ProviderOpacity` or
  /// `ProviderPaint` render object.
  int lastRenderUpdate = 0;

  /// [notifies], never reset, for the rebuild explanations.
  int totalNotifies = 0;

  /// The last notify, for the rebuild explanations.
  PendingNotify? lastNotify;

  /// See [NotifierStats.uselessNotifies].
  int uselessNotifies = 0;

  /// The useless notifies by calling method.
  final Map<String, UselessSiteCount> uselessSites = {};

  /// The notifies not judged yet.
  final List<PendingNotify> pending = [];

  /// The evaluated notifies that only a builder checking its select on build
  /// may still make useful, see [TrackedConsumer.isCheckingOnBuild].
  final List<PendingNotify> awaiting = [];

  /// The tracked builders listening to it.
  final Set<TrackedConsumer> consumers = {};

  /// Whether its notifies are counted, while a tracked builder uses it.
  ///
  /// They are reported by the dispatcher of the notifier: the tracking adds
  /// no listener of its own.
  bool isListening = false;

  /// Whether a tracked builder ever listened to it. Otherwise it only
  /// remembers its last notify, for the rebuild explanations.
  bool isSeenByConsumer = false;

  /// The record number [id] of a notifier of runtime [type].
  NotifierRecord({required this.id, required this.type});

  /// Whether a builder is dirty only to check its select on build.
  bool get isCheckingOnBuild => consumers.any(
    (consumer) => consumer.isCheckingOnBuild && consumer.isDirty,
  );

  /// Starts counting the notifies for [consumer].
  void attach(TrackedConsumer consumer) {
    isSeenByConsumer = true;
    consumers.add(consumer);
    isListening = true;
  }

  /// Stops counting the notifies for [consumer].
  void detach(TrackedConsumer consumer) {
    consumers.remove(consumer);
    if (consumers.isEmpty) {
      stopListening();
    }
  }

  /// Stops counting the notifies, for every builder.
  void stopListening() {
    isListening = false;
    consumers.clear();
  }

  /// Whether [notify] was useful.
  ///
  /// It is if a builder rebuilt since, is going to rebuild (not only to
  /// check its select on build), or has no `select` (it then rebuilds on
  /// every notify), or if a `ProviderOpacity` or `ProviderPaint` applied a
  /// new value since. [settled] is a builder that is still dirty but will
  /// not rebuild because of these notifies.
  bool isUseful({required PendingNotify notify, TrackedConsumer? settled}) {
    return lastRenderUpdate > notify.sequence ||
        consumers.any(
          (consumer) =>
              (consumer.state != null && !consumer.hasSelect) ||
              consumer.lastBuild > notify.sequence ||
              (consumer.willRebuild && !identical(consumer, settled)),
        );
  }

  /// Its stats as of now.
  NotifierStats snapshot() {
    final sites = uselessSites.entries.toList()
      ..sort((a, b) => b.value.count.compareTo(a.value.count));
    return NotifierStats(
      id: id,
      type: type,
      notifies: notifies,
      uselessNotifies: uselessNotifies,
      consumers: consumers.where((consumer) => consumer.state != null).length,
      uselessSites: [
        for (final entry in sites)
          UselessNotifySite(
            origin: entry.key,
            count: entry.value.count,
            stack: entry.value.stack,
          ),
      ],
    );
  }

  /// Sets its notify counters back to zero and forgets its useless sites.
  void resetCounts() {
    notifies = 0;
    uselessNotifies = 0;
    uselessSites.clear();
  }

  /// Stops listing it in the reports and drops the notifies it holds.
  void unlist() {
    isListed = false;
    pending.clear();
    awaiting.clear();
  }
}
