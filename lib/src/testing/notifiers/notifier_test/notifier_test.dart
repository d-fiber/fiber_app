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

import 'dart:async';

import 'package:fiber_app/src/state/debug/trace/stack_frames.dart' show debugNotifyOrigin;
import 'package:fiber_app/src/testing/notifiers/lifecycle/disposed_notifier.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

/// Declares a test of a view model without any widget.
///
/// Use it to catch the two common mistakes of a view model: a method that
/// forgets to notify (the screen does not update) and one that notifies
/// several times (the screen rebuilds for nothing). On a wrong count, the
/// failure names the line that made each notify.
///
/// [build] creates the notifier, [act] calls its methods, [expectNotifies]
/// is the number of notifies [act] must make (an `int` or a matcher such as
/// `greaterThan(0)`), and [verify] checks the state afterwards. [act] and
/// [verify] may be async. The notifier is disposed at the end unless
/// [isDisposing] is `false`. [skip] and [tags] are passed to `test`.
///
/// ```dart
/// notifierTest<CartVM>(
///   'toggle notifies once',
///   build: CartVM.new,
///   act: (provider) => provider.toggle(0),
///   expectNotifies: 1,
///   verify: (provider) => expect(provider.state.items[0].selected, isTrue),
/// );
/// ```
void notifierTest<T extends ChangeNotifier>(
  String description, {
  required T Function() build,
  FutureOr<void> Function(T notifier)? act,
  Object? expectNotifies,
  FutureOr<void> Function(T notifier)? verify,
  bool isDisposing = true,
  Object? skip,
  Object? tags,
}) {
  test(
    description,
    () => runNotifierTest<T>(
      build: build,
      act: act,
      expectNotifies: expectNotifies,
      verify: verify,
      isDisposing: isDisposing,
    ),
    skip: skip,
    tags: tags,
  );
}

/// Runs the checks of [notifierTest] inside a test you already wrote.
///
/// Use it to run several notifier checks in one test:
///
/// ```dart
/// test('cart', () async {
///   await runNotifierTest<CartVM>(
///     build: CartVM.new,
///     act: (provider) => provider.toggle(0),
///     expectNotifies: 1,
///   );
/// });
/// ```
Future<void> runNotifierTest<T extends ChangeNotifier>({
  required T Function() build,
  FutureOr<void> Function(T notifier)? act,
  Object? expectNotifies,
  FutureOr<void> Function(T notifier)? verify,
  bool isDisposing = true,
}) async {
  final notifier = build();
  final origins = <String>[];
  void listener() => origins.add(debugNotifyOrigin(StackTrace.current));
  notifier.addListener(listener);
  try {
    await act?.call(notifier);
    notifier.removeListener(listener);
    if (expectNotifies != null) {
      _expectNotifyOrigins(origins: origins, expectNotifies: expectNotifies);
    }
    await verify?.call(notifier);
  } finally {
    notifier.removeListener(listener);
    if (isDisposing && !isDisposedNotifier(notifier)) {
      notifier.dispose();
    }
  }
}

void _expectNotifyOrigins({required List<String> origins, required Object expectNotifies}) {
  final count = origins.length;
  final matcher = wrapMatcher(expectNotifies);
  if (matcher.matches(count, {})) return;
  final description = StringDescription();
  matcher.describe(description);
  fail(
    'Expected notifyListeners() calls during act: $description\n'
    '  Actual: $count${count == 0 ? '' : ', from:'}\n'
    '${[for (final origin in origins) '    $origin'].join('\n')}',
  );
}
