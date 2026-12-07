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

import 'package:fiber_app/src/strings/csv/reading/not_utf8_csv_file.dart';
import 'package:fiber_app_lints/strings.dart';

/// The text of a CSV file read as [bytes], which must be UTF-8, without the
/// byte order mark some editors write at its start.
///
/// Throws a [NotUtf8CsvFile] naming the line of the first byte that is not
/// UTF-8.
///
/// ```dart
/// decodeCsv(await File('assets/strings.csv').readAsBytes());
/// ```
String decodeCsv(List<int> bytes) {
  try {
    return utf8.decode(bytes);
  } on FormatException catch (error) {
    throw NotUtf8CsvFile(_lineAt(bytes: bytes, offset: error.offset ?? 0));
  }
}

/// The line of the byte at [offset] in [bytes], counting line breaks as
/// the CSV reader does: `\n`, `\r\n` or a lone `\r`.
LineNumber _lineAt({required List<int> bytes, required int offset}) {
  var line = LineNumber.first;
  for (var index = 0; index < offset && index < bytes.length; index++) {
    final isLineBreak =
        bytes[index] == _lineFeed ||
        (bytes[index] == _carriageReturn &&
            (index + 1 >= bytes.length || bytes[index + 1] != _lineFeed));
    if (isLineBreak) {
      line = line.next;
    }
  }
  return line;
}

/// The byte of a line feed.
const int _lineFeed = 0x0A;

/// The byte of a carriage return.
const int _carriageReturn = 0x0D;
