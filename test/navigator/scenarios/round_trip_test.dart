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

import 'dart:math';

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter_test/flutter_test.dart';

/// How many random values each type is tried with.
const int _tries = 500;

/// A kind of value tried both in the path and in the query, as the
/// generated code writes and reads it.
final class _Kind<T extends Object> {
  final String name;
  final T Function(Random random) generate;
  final T? Function(String? text) parse;

  const _Kind({
    required this.name,
    required this.generate,
    required this.parse,
  });

  /// Whether [value] comes back as [parsed].
  bool same({required T value, required T? parsed}) => switch (value) {
    final double number when number.isNaN => parsed is double && parsed.isNaN,
    _ => parsed == value,
  };
}

enum _Planet { mercury, venus, earth, mars }

/// A random text of up to 12 characters from a mix of ASCII, the
/// characters a URL escapes, accents and emoji.
String _text(Random random) {
  const pool = [
    'a',
    'Z',
    '0',
    ' ',
    '/',
    '?',
    '#',
    '&',
    '=',
    '+',
    '%',
    '.',
    '~',
    '-',
    '_',
    ':',
    '@',
    r'$',
    '"',
    "'",
    r'\',
    '\n',
    'é',
    'ß',
    '中',
    '🍕',
    '👩‍👩‍👧',
  ];
  return [
    for (var index = random.nextInt(12) + 1; index > 0; index--)
      pool[random.nextInt(pool.length)],
  ].join();
}

int _integer(Random random) => switch (random.nextInt(4)) {
  0 => random.nextInt(1 << 32) - (1 << 31),
  1 => -9007199254740991,
  2 => 9007199254740991,
  _ => random.nextInt(100),
};

double _decimal(Random random) => switch (random.nextInt(6)) {
  0 => double.nan,
  1 => double.infinity,
  2 => -double.maxFinite,
  3 => double.minPositive,
  _ => (random.nextDouble() - 0.5) * pow(10, random.nextInt(40) - 20),
};

DateTime _date(Random random) {
  final seconds = random.nextInt(1 << 32) * (random.nextBool() ? 1 : -1);
  return DateTime.fromMicrosecondsSinceEpoch(
    seconds * 1000000 + random.nextInt(1000000),
    isUtc: random.nextBool(),
  );
}

final List<_Kind<Object>> _kinds = [
  _Kind<String>(name: 'String', generate: _text, parse: (text) => text),
  const _Kind<int>(name: 'int', generate: _integer, parse: parseRouteInt),
  const _Kind<double>(
    name: 'double',
    generate: _decimal,
    parse: parseRouteDouble,
  ),
  _Kind<num>(
    name: 'num',
    generate: (random) =>
        random.nextBool() ? _integer(random) : _decimal(random),
    parse: parseRouteNum,
  ),
  _Kind<bool>(
    name: 'bool',
    generate: (random) => random.nextBool(),
    parse: parseRouteBool,
  ),
  _Kind<_Planet>(
    name: 'enum',
    generate: (random) => _Planet.values[random.nextInt(_Planet.values.length)],
    parse: (text) => parseRouteEnum(values: _Planet.values, text: text),
  ),
  const _Kind<DateTime>(
    name: 'DateTime',
    generate: _date,
    parse: parseRouteDateTime,
  ),
  _Kind<Duration>(
    name: 'Duration',
    generate: (random) => Duration(microseconds: _integer(random)),
    parse: parseRouteDuration,
  ),
  _Kind<Uri>(
    name: 'Uri',
    generate: (random) => Uri(
      scheme: 'https',
      host: 'example.com',
      path: '/${_text(random)}',
      queryParameters: {'q': _text(random)},
      fragment: _text(random),
    ),
    parse: parseRouteUri,
  ),
];

final RoutePattern _pattern = RoutePattern('/value/:value');

void main() {
  for (final kind in _kinds) {
    test('a ${kind.name} in the path comes back the same', () {
      // Arrange
      final random = Random(kind.name.hashCode);
      final values = [for (var i = 0; i < _tries; i++) kind.generate(random)];

      // Act
      final lost = [
        for (final value in values)
          if (!['', '.', '..'].contains(encodeRouteValue(value)))
            if (!kind.same(
              value: value,
              parsed: kind.parse(
                _pattern.match(
                  Uri.parse(
                    routeLocation(
                      path: '/value/${routeSegment(value)}',
                      query: const {},
                    ),
                  ).path,
                )?['value'],
              ),
            ))
              value,
      ];

      // Assert
      expect(lost, isEmpty);
    });

    test('a ${kind.name} in the query comes back the same', () {
      // Arrange
      final random = Random(kind.name.hashCode + 1);
      final values = [for (var i = 0; i < _tries; i++) kind.generate(random)];

      // Act
      final lost = [
        for (final value in values)
          if (!kind.same(
            value: value,
            parsed: kind.parse(
              RouteState(
                uri: Uri.parse(
                  routeLocation(
                    path: '/value',
                    query: {'value': encodeRouteValue(value)},
                  ),
                ),
                pathParameters: const {},
              ).query('value'),
            ),
          ))
            value,
      ];

      // Assert
      expect(lost, isEmpty);
    });
  }

  for (final text in ['', '.', '..']) {
    test('the path value "$text" throws an UnwritablePathValueError', () {
      // Arrange
      final value = text;

      // Act
      String segment() => routeSegment(value);

      // Assert
      expect(segment, throwsA(isA<UnwritablePathValueError>()));
    });
  }

  test('an empty text comes back the same in the query', () {
    // Arrange
    final location = routeLocation(path: '/value', query: {'value': ''});

    // Act
    final value = RouteState(
      uri: Uri.parse(location),
      pathParameters: const {},
    ).query('value');

    // Assert
    expect(value, '');
  });
}
