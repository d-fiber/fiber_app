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

import 'dart:math' as math;

/// The random arguments of a `NotifierAction`, the same on every run with
/// the same seed.
///
/// Draw the arguments from it rather than from `Random`: a failure then
/// prints which values each step drew, and the same seed replays them.
///
/// ```dart
/// final r = ModelRandom(42);
/// r.index(3); // the same value on every run with seed 42
/// r.draws; // ['index(3)=1']
/// ```
final class ModelRandom {
  final math.Random _random;
  final List<String> _draws = [];

  /// A generator drawing from [seed].
  ModelRandom(int seed) : _random = math.Random(seed);

  /// The values drawn so far, such as `index(3)=1`.
  List<String> get draws => List.unmodifiable(_draws);

  /// An int between [min] and [max], both included.
  int integer({int min = 0, int max = 100}) {
    assert(min <= max, 'integer: min ($min) > max ($max)');
    return _log(
      call: 'integer($min..$max)',
      value: min + _random.nextInt(math.min(max - min + 1, 1 << 32)),
    );
  }

  /// An index in a list of [length] elements: `0 <= index < length`.
  ///
  /// [length] must be positive: guard the action with `when:`.
  int index(int length) {
    assert(length > 0, 'index: length must be positive (use when:)');
    return _log(call: 'index($length)', value: _random.nextInt(length));
  }

  /// `true` with the given [probability].
  bool boolean([double probability = 0.5]) =>
      _log(call: 'boolean', value: _random.nextDouble() < probability);

  /// A double in `[0, 1)`.
  double real() => _log(call: 'real', value: _random.nextDouble());

  /// One of [values], which must not be empty.
  E pick<E>(List<E> values) {
    assert(values.isNotEmpty, 'pick: no values');
    return _log(call: 'pick', value: values[_random.nextInt(values.length)]);
  }

  /// A string of [minLength] to [maxLength] characters from [chars].
  ///
  /// The default characters include spaces, an accent and an emoji, the
  /// inputs a text field usually gets wrong.
  String string({
    int minLength = 0,
    int maxLength = 10,
    String chars = 'abcXYZ019 -_éè😀',
  }) {
    final runes = chars.runes.toList();
    final length = minLength + _random.nextInt(maxLength - minLength + 1);
    return _log(
      call: 'string',
      value: String.fromCharCodes([
        for (var i = 0; i < length; i++) runes[_random.nextInt(runes.length)],
      ]),
    );
  }

  /// A duration between [min] and [max].
  Duration duration({Duration min = Duration.zero, required Duration max}) {
    final range = max.inMicroseconds - min.inMicroseconds;
    return _log(
      call: 'duration',
      value:
          min +
          Duration(
            microseconds: range <= 0
                ? 0
                : (_random.nextDouble() * range).round(),
          ),
    );
  }

  T _log<T>({required String call, required T value}) {
    _draws.add('$call=${_show(value)}');
    return value;
  }
}

String _show(Object? value) => switch (value) {
  final String text => "'$text'",
  final Duration duration => '${duration.inMilliseconds}ms',
  _ => _shorten('$value'),
};

String _shorten(String text) =>
    text.length > 40 ? '${text.substring(0, 37)}...' : text;
