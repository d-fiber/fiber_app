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

import 'package:fiber_app/src/format/generator/writing/constant_kind.dart';
import 'package:meta/meta.dart';

/// The values of the generated locales file, each equal value built once.
///
/// A regional locale such as `fr_CA` holds mostly the same phrases as its
/// language, so writing every value in place would repeat them a hundred
/// times. [intern] hands out a reference for each value and counts its
/// uses; [render] then writes a value used once in place, and declares a
/// value used more than once as a constant that every use names, so a
/// shared value costs a name each.
@internal
final class SharedConstants {
  /// The id of each value already interned, by its kind and its expression.
  final Map<String, int> _ids = {};

  /// The values interned, by id.
  final List<_Value> _values = [];
  int _sharedCount = 0;

  /// A reference [intern] handed out: the id between two NUL characters,
  /// which no CLDR text holds.
  static final RegExp _reference = RegExp('\u0000([0-9]+)\u0000');

  /// How many values [render] declared as shared constants.
  int get sharedCount => _sharedCount;

  /// A reference to the value of [kind] built by [expression], to put in
  /// an expression that [render] resolves.
  String intern({required ConstantKind kind, required String expression}) {
    final key = '${kind.type} $expression';
    final id = _ids.putIfAbsent(key, () {
      _values.add(_Value(kind: kind, expression: expression));
      return _values.length - 1;
    });
    return '\u0000$id\u0000';
  }

  /// [code] with its references resolved, followed by the declarations of
  /// the values used more than once.
  String render(String code) {
    final names = _sharedNames(_usesIn(code));
    String resolve(String text) => text.replaceAllMapped(_reference, (match) {
      final id = _idOf(match);
      return names[id] ?? resolve(_values[id].expression);
    });

    final buffer = StringBuffer(resolve(code))..writeln();
    for (final MapEntry(key: id, value: name) in names.entries) {
      final value = _values[id];
      buffer.writeln(
        'const ${value.kind.type} $name = ${resolve(value.expression)};',
      );
    }
    _sharedCount = names.length;
    return buffer.toString();
  }

  /// How many times [code] names each value, counting the values named
  /// inside a value once, when it is first named.
  List<int> _usesIn(String code) {
    final uses = List<int>.filled(_values.length, 0);
    void count(String text) {
      for (final match in _reference.allMatches(text)) {
        final id = _idOf(match);
        uses[id]++;
        if (uses[id] == 1) {
          count(_values[id].expression);
        }
      }
    }

    count(code);
    return uses;
  }

  /// The name of each value used more than once, by id: `_f0`, `_f1` for
  /// the plural forms, `_s0` for the values by style.
  Map<int, String> _sharedNames(List<int> uses) {
    final names = <int, String>{};
    final counters = <String, int>{};
    for (var id = 0; id < _values.length; id++) {
      if (uses[id] > 1) {
        final prefix = _values[id].kind.prefix;
        final index = counters[prefix] ?? 0;
        counters[prefix] = index + 1;
        names[id] = '_$prefix$index';
      }
    }
    return names;
  }

  /// The id a match of [_reference] holds.
  static int _idOf(Match match) => int.parse(match[1] ?? '0');
}

/// A value of the generated file before it is written.
final class _Value {
  /// What the value is, which gives its type.
  final ConstantKind kind;

  /// The Dart expression that builds it, references to other values
  /// included.
  final String expression;

  const _Value({required this.kind, required this.expression});
}
