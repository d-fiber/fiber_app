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

import 'package:fiber_app/src/testing/common/failure_text.dart';
import 'package:fiber_app/src/testing/common/random_seed.dart';
import 'package:fiber_app/src/testing/monkey/monkey.dart';
import 'package:fiber_app/src/testing/monkey/monkey_observer.dart';
import 'package:fiber_app/src/testing/monkey/monkey_report.dart';
import 'package:fiber_app/src/testing/monkey/settings/monkey_weights.dart';
import 'package:fiber_log/write.dart' show LogTag, log;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pumps [widget], then does [steps] random actions on it, and fails on
/// the first error.
///
/// Use it to find the crashes a scripted test does not reach: a double tap
/// during a request, a back press while a search is waiting, an emoji in a
/// field that expects a number. The actions are taps, long presses, scrolls,
/// texts typed in fields, back presses and waits (see [MonkeyWeights]).
///
/// ```dart
/// testWidgets('cart survives a monkey', (tester) async {
///   await monkeyTest(
///     tester: tester,
///     widget: const MaterialApp(home: CartPage()),
///     steps: 300,
///     seed: 1,
///   );
/// });
/// ```
///
/// It fails, with the seed and the log of the actions, on:
///
/// - an exception thrown by a callback or a build, or an error nobody
///   caught;
/// - [isCheckingNotifyAfterDispose]: a `ProviderNotifier` that notifies after its
///   screen was closed, from an async method or a subscription still running;
/// - [isCheckingUselessNotifies]: a useless notify (see
///   `expectNoUselessNotifies`);
/// - [isCheckingLeaks]: at the end, a `ProviderNotifier` created during the test
///   and never disposed, or disposed but still holding subscriptions.
///
/// With [isUnmountingAtEnd], the screen is removed at the end and [maxPump] is
/// waited 3 times, so that work still running after it is gone is caught
/// too.
///
/// The same [seed] does the same actions; without one, a random seed is
/// chosen and printed on failure. Widgets found by [exclude] are never
/// touched, and with [only], only the widgets it finds are:
/// `exclude: [find.text('Log out')]` keeps the monkey off the "Log out"
/// button. Back presses and waits are not filtered. [texts] replaces the
/// texts typed in fields. With [isLogWritten], the actions of a passing run are
/// written in the logs, tagged `monkey`.
Future<MonkeyReport> monkeyTest({
  required WidgetTester tester,
  required Widget widget,
  int steps = 300,
  int? seed,
  List<Finder> exclude = const [],
  Finder? only,
  MonkeyWeights weights = const MonkeyWeights(),
  Duration maxPump = const Duration(seconds: 2),
  List<String>? texts,
  bool isCheckingNotifyAfterDispose = true,
  bool isCheckingUselessNotifies = false,
  bool isCheckingLeaks = false,
  bool isUnmountingAtEnd = true,
  bool isLogWritten = false,
}) async {
  final actualSeed = seed ?? newRandomSeed();
  final monkey = Monkey(
    tester: tester,
    seed: actualSeed,
    exclude: exclude,
    only: only,
    weights: weights,
    maxPump: maxPump,
    texts: texts ?? _defaultTexts,
    observer: MonkeyObserver(
      isCheckingNotifyAfterDispose: isCheckingNotifyAfterDispose,
      isCheckingUselessNotifies: isCheckingUselessNotifies,
      isCheckingLeaks: isCheckingLeaks,
    ),
  );
  final failure = await monkey.run(widget: widget, steps: steps, isUnmountingAtEnd: isUnmountingAtEnd);
  if (failure != null) {
    fail(failure);
  }
  if (isLogWritten) {
    log.info(
      message:
          'monkeyTest (seed $actualSeed):\n'
          '${indentLines(lines: monkey.log, indent: '  ')}',
      tag: const LogTag('monkey'),
    );
  }
  return MonkeyReport(seed: actualSeed, log: List.unmodifiable(monkey.log));
}

/// The texts typed in fields by default: empty, blank, numeric, long,
/// accented and with markup or quotes.
const _defaultTexts = [
  '',
  'a',
  'hello world',
  '0',
  '-1',
  '3.14',
  '   ',
  'émoji 😀',
  'a very long text that goes on and on and on and on and on and on and on',
  '<script>',
  "'; DROP TABLE",
];
