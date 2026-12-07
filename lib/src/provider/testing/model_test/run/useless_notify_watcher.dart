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

import 'package:fiber_app/src/provider/debug/trace/stack_frames.dart'
    show debugNotifyOrigin;
import 'package:fiber_app/src/provider/testing/model_test/notifier_snapshot.dart';
import 'package:flutter/foundation.dart';

/// Watches the notifies of a notifier and keeps the origin of each one
/// after which the snapshot of the notifier did not change.
///
/// Such a notify is useless: whatever listens to the notifier rebuilds for
/// nothing. Snapshots are compared with deep equality on lists, sets and
/// maps, and with `==` otherwise.
@internal
final class UselessNotifyWatcher<T extends ChangeNotifier> {
  final T _notifier;
  final NotifierSnapshot<T> _snapshot;
  Object? _last;

  /// The origins of the useless notifies seen so far, e.g.
  /// `CartVM.rename (cart_vm.dart:12:5)`.
  final List<String> origins = [];

  /// Starts watching a notifier, whose state the snapshot function copies.
  UselessNotifyWatcher({
    required T notifier,
    required NotifierSnapshot<T> snapshot,
  }) : _notifier = notifier,
       _snapshot = snapshot,
       _last = snapshot(notifier) {
    _notifier.addListener(_onNotify);
  }

  /// Stops watching.
  void stop() => _notifier.removeListener(_onNotify);

  void _onNotify() {
    final value = _snapshot(_notifier);
    if (_deepEquals(a: value, b: _last)) {
      origins.add(debugNotifyOrigin(StackTrace.current));
    }
    _last = value;
  }
}

bool _deepEquals({required Object? a, required Object? b}) {
  if (identical(a, b)) return true;
  if (a is List<Object?> && b is List<Object?>) return _listEquals(a: a, b: b);
  if (a is Set<Object?> && b is Set<Object?>) {
    return a.length == b.length && a.every(b.contains);
  }
  if (a is Map<Object?, Object?> && b is Map<Object?, Object?>) {
    return _mapEquals(a: a, b: b);
  }
  return a == b;
}

bool _listEquals({required List<Object?> a, required List<Object?> b}) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (!_deepEquals(a: a[i], b: b[i])) return false;
  }
  return true;
}

bool _mapEquals({
  required Map<Object?, Object?> a,
  required Map<Object?, Object?> b,
}) {
  if (a.length != b.length) return false;
  for (final key in a.keys) {
    if (!b.containsKey(key) || !_deepEquals(a: a[key], b: b[key])) return false;
  }
  return true;
}
