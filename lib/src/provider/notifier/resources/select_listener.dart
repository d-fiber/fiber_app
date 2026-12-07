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

import 'package:fiber_app/src/provider/select/snapshot/snapshot.dart';
import 'package:flutter/foundation.dart';

/// The listener added to [source] by `ProviderNotifier.listenTo`: calls
/// [onChange] when the value [select] returns changes.
@internal
final class SelectListener<S extends ChangeNotifier, V> {
  /// The longest chain of changes made during [onChange] before the
  /// listener gives up on a cycle.
  static const int _maxRounds = 100;

  /// The notifier that called `listenTo`, named in the error of a cycle.
  final ChangeNotifier owner;

  /// The notifier listened to.
  final S source;

  /// Reads the value that is compared at each notify of [source].
  final V Function(S source) select;

  /// Receives each new value.
  final void Function(V value) onChange;
  V _value;
  Object? _snapshot;
  bool _isRemoved = false;
  bool _isRunning = false;

  /// Whether [source] notified again while [onChange] was running.
  bool _notifiedAgain = false;

  /// A listener of [source] for [owner], not listening until [listen].
  SelectListener({
    required this.owner,
    required this.source,
    required this.select,
    required this.onChange,
  }) : _value = select(source) {
    _snapshot = snapshotOf(_value);
  }

  /// The last value [select] returned that differs from the one before.
  V get value => _value;

  /// Whether [remove] was called.
  bool get isRemoved => _isRemoved;

  /// Starts listening to [source].
  void listen() => source.addListener(_onNotify);

  /// Stops listening to [source]. Allowed on a disposed source.
  void remove() {
    _isRemoved = true;
    source.removeListener(_onNotify);
  }

  /// Calls [onChange] when the selected value changed; a notify made during
  /// [onChange] is handled once it returns, with the latest value.
  void _onNotify() {
    if (_isRemoved) return;
    if (_isRunning) {
      _notifiedAgain = true;
      return;
    }
    _isRunning = true;
    try {
      var rounds = 0;
      do {
        _notifiedAgain = false;
        final value = select(source);
        if (snapshotMatches(snapshot: _snapshot, value: value)) continue;
        _value = value;
        _snapshot = snapshotOf(value);
        if (++rounds > _maxRounds) {
          assert(
            false,
            '${objectRuntimeType(owner, 'ProviderNotifier')}.listenTo('
            '${objectRuntimeType(source, 'ChangeNotifier')}): the selected '
            'value changed again during onChange $_maxRounds times in a row: '
            'a cycle between notifiers that never settles (A changes B which '
            'changes A ...). Stopped.',
          );
          return;
        }
        onChange(value);
      } while (_notifiedAgain && !_isRemoved);
    } finally {
      _isRunning = false;
      _notifiedAgain = false;
    }
  }
}
