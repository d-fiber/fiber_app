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

import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/src/values/format/language/format_language.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/normalize.dart';

const List<int> _sizesWithOneDecimal = [
  750,
  2000,
  1500000,
  3200000000,
  4100000000000,
];

final class _RoundTripCase {
  final String tag;
  final String decimalSeparator;

  const _RoundTripCase({required this.tag, required this.decimalSeparator});
}

const List<_RoundTripCase> _cases = [
  _RoundTripCase(tag: 'en_US', decimalSeparator: '.'),
  _RoundTripCase(tag: 'en_GB', decimalSeparator: '.'),
  _RoundTripCase(tag: 'de', decimalSeparator: ','),
  _RoundTripCase(tag: 'ja', decimalSeparator: '.'),
];

void main() {
  for (final example in _cases) {
    test('a size written in ${example.tag} reads back to its bytes', () {
      // Arrange
      final helper = UnitHelper(FormatLanguage.fixed(example.tag));

      // Act
      final parsed = [
        for (final size in _sizesWithOneDecimal)
          DataSize.parse(
            normalize(helper.fileSize(size: DataSize.bytes(size)))
                .replaceAll(example.decimalSeparator, '.'),
          ).bytes,
      ];

      // Assert
      expect(parsed, _sizesWithOneDecimal);
    });
  }

  test('a kilobyte is written for 1000 bytes, not 1024', () {
    // Arrange
    final helper = UnitHelper(FormatLanguage.fixed('en_US'));

    // Act
    final decimal = helper.fileSize(size: const DataSize.bytes(1000));
    final binary = helper.fileSize(size: DataSize.kibibytes(1), digits: 3);

    // Assert
    expect(decimal, '1.0 kB');
    expect(binary, '1.024 kB');
  });
}
