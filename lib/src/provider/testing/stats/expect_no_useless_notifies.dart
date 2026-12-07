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

import 'package:fiber_app/src/provider/debug/provider_debug.dart'
    show ProviderDebug;
import 'package:fiber_app/src/provider/debug/stats/notifier_stats.dart'
    show NotifierStats;
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

/// Fails the current test if a `notifyListeners()` was useless: no
/// `ProviderBuilder` rebuilt because of it.
///
/// A useless notify usually means a method notifies without changing what
/// the screen shows. The failure names the line of each one.
///
/// Call `resetProviderStats` in `setUp` first, and call this after
/// `tester.pump()`. Pass [notifier] to check that notifier alone; [reason]
/// is added to the failure message.
///
/// ```dart
/// await tester.tap(find.text('Add'));
/// await tester.pump();
/// expectNoUselessNotifies();
/// ```
void expectNoUselessNotifies({ChangeNotifier? notifier, String? reason}) {
  if (!ProviderDebug.enabled) {
    fail(
      'expectNoUselessNotifies: ProviderDebug is not enabled. '
      'Call resetProviderStats() (e.g. in setUp) first.',
    );
  }
  final offenders = _checkedNotifiers(notifier)
      .where((stats) => stats.uselessNotifies > 0)
      .toList();
  if (offenders.isNotEmpty) {
    fail(_describeUselessNotifies(offenders: offenders, reason: reason));
  }
}

List<NotifierStats> _checkedNotifiers(ChangeNotifier? notifier) {
  if (notifier == null) return ProviderDebug.stats.notifiers;
  final stats = ProviderDebug.statsFor(notifier);
  if (stats == null) {
    fail(
      'expectNoUselessNotifies: ${objectRuntimeType(notifier, 'notifier')} '
      'is not tracked: no ProviderBuilder listening to it was built since '
      'tracking was enabled.',
    );
  }
  return [stats];
}

String _describeUselessNotifies({
  required List<NotifierStats> offenders,
  required String? reason,
}) {
  final buffer = StringBuffer('Expected no useless notifyListeners()');
  if (reason != null) {
    buffer.write(' ($reason)');
  }
  buffer.writeln(', found:');
  for (final stats in offenders) {
    buffer.writeln(
      '  ${stats.label}: ${stats.uselessNotifies} useless out of '
      '${stats.notifies} notifies',
    );
    for (final site in stats.uselessSites) {
      buffer.writeln('    x${site.count} from ${site.origin}');
      for (final frame in site.stack.skip(1)) {
        buffer.writeln('        $frame');
      }
    }
  }
  return buffer.toString();
}
