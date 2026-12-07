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

import 'dart:convert';

import 'package:fiber_app/src/strings/csv/reading/csv_decoding.dart';
import 'package:fiber_app/src/strings/csv/reading/not_utf8_csv_file.dart';
import 'package:fiber_app_lints/strings.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../strings/support/refusals.dart';

void main() {
  test('UTF-8 bytes give their text, without the byte order mark', () {
    // Arrange
    final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode('group;id;fr\nc;a;Café\n')];

    // Act
    final text = decodeCsv(bytes);

    // Assert
    expect(text, 'group;id;fr\nc;a;Café\n');
    expect(parseCsv(text).last, ['c', 'a', 'Café']);
  });

  test('a Latin-1 accent is refused with the line it is on', () {
    // Arrange
    final bytes = [...utf8.encode('group;id;fr\nc;a;Caf'), 0xE9, 0x0A];

    // Act
    String decode() => decodeCsv(bytes);

    // Assert
    expect(
      decode,
      throwsA(isRefusal<NotUtf8CsvFile>(['Line 2', 'not UTF-8', 'CSV UTF-8'])),
    );
  });

  test('the line counts CRLF and lone CR ends like the reader', () {
    // Arrange
    final bytes = [...utf8.encode('group;id;fr\r\nc;a;A\rc;b;'), 0xE9];

    // Act
    String decode() => decodeCsv(bytes);

    // Assert
    expect(
      decode,
      throwsA(isA<NotUtf8CsvFile>().having((error) => error.line, 'line', 3)),
    );
  });

  test('a UTF-16 file is refused on its first line', () {
    // Arrange
    final bytes = [0xFF, 0xFE, 0x67, 0x00, 0x72, 0x00];

    // Act
    String decode() => decodeCsv(bytes);

    // Assert
    expect(decode, throwsA(isRefusal<NotUtf8CsvFile>(['Line 1'])));
  });
}
