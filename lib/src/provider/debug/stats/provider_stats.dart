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
import 'package:fiber_app/src/provider/debug/stats/consumer_stats.dart';
import 'package:fiber_app/src/provider/debug/stats/notifier_stats.dart';
import 'package:flutter/foundation.dart';

/// A snapshot of all the debug stats, see `ProviderDebug.stats`.
///
/// Use it at the end of a session or a test to see which notifiers notify
/// for nothing and which builders rebuild too much:
///
/// ```dart
/// final stats = ProviderDebug.stats;
/// expect(stats.uselessNotifies, 0);
/// debugPrint(stats.report());
/// ```
@immutable
final class ProviderStats {
  /// Whether the tracking was enabled when the snapshot was taken.
  final bool enabled;

  /// One entry per tracked `ProviderBuilder`, the disposed ones included
  /// until `ProviderDebug.reset`.
  final List<ConsumerStats> consumers;

  /// One entry per notifier listened to by a tracked `ProviderBuilder`.
  final List<NotifierStats> notifiers;

  /// The stats of [consumers] and [notifiers].
  const ProviderStats({
    required this.enabled,
    required this.consumers,
    required this.notifiers,
  });

  /// The number of useless notifies, all notifiers included.
  int get uselessNotifies =>
      notifiers.fold(0, (sum, notifier) => sum + notifier.uselessNotifies);

  /// The advice about inefficient selects, see [ConsumerStats.hints],
  /// prefixed by the label of each builder.
  List<String> get hints => [
    for (final consumer in consumers)
      for (final hint in consumer.hints) '${consumer.label}: $hint',
  ];

  /// These stats as a JSON-compatible map, the payload of
  /// `ProviderDebug.statsExtension`.
  Map<String, Object?> toJson() => {
    'enabled': enabled,
    'consumers': [for (final consumer in consumers) consumer.toJson()],
    'notifiers': [for (final notifier in notifiers) notifier.toJson()],
    'hints': hints,
  };

  /// A human-readable summary: the notifiers with their useless notifies,
  /// the builders with their builds, and the hints.
  String report() {
    final buffer = StringBuffer('provider debug report')
      ..write(enabled ? '' : ' (tracking disabled)')
      ..writeln();
    if (consumers.isEmpty && notifiers.isEmpty) {
      buffer.writeln(
        enabled
            ? '  Nothing tracked yet.'
            : '  Nothing tracked. Call ProviderDebug.enable().',
      );
      return buffer.toString();
    }
    _writeNotifiers(buffer);
    _writeConsumers(buffer);
    _writeHints(buffer);
    return buffer.toString();
  }

  void _writeNotifiers(StringBuffer buffer) {
    buffer.writeln('Notifiers:');
    for (final notifier in notifiers) {
      buffer.writeln(
        '  ${notifier.label}: ${notifier.notifies} notifies, ${notifier.uselessNotifies} useless, '
        '${notifier.consumers} consumer(s)',
      );
      for (final site in notifier.uselessSites) {
        buffer.writeln('    useless x${site.count} from ${site.origin}');
      }
    }
  }

  void _writeConsumers(StringBuffer buffer) {
    buffer.writeln('Consumers:');
    for (final consumer in consumers) {
      buffer.writeln(
        '  ${consumer.label}${consumer.hasSelect ? ' [select]' : ''}'
        '${consumer.mounted ? '' : ' (disposed)'}: '
        '${consumer.builds} builds, ${consumer.skippedNotifies} skipped notifies',
      );
      if (consumer.rebuildReasons.isNotEmpty) {
        final reasons = [
          for (final entry in consumer.rebuildReasons.entries)
            '${entry.key.description} x${entry.value}',
        ];
        buffer.writeln('    reasons: ${reasons.join(', ')}');
      }
      final last = consumer.lastRebuild;
      if (last != null && last.reason != RebuildReason.firstBuild) {
        buffer.writeln('    last: ${last.message}');
      }
    }
  }

  void _writeHints(StringBuffer buffer) {
    final hints = this.hints;
    if (hints.isEmpty) return;
    buffer.writeln('Hints:');
    for (final hint in hints) {
      buffer.writeln('  $hint');
    }
  }

  @override
  String toString() => report();
}
