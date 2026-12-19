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

/// The list comparison Pigeon writes in a Dart bridge, which walks the list
/// with `indexed` and a `(int, dynamic)` record.
final RegExp _recordListComparison = RegExp(
  r'a\.indexed\s*\.every\(\s*\(\(int, dynamic\) item\)\s*=>\s*'
  r'_deepEquals\(item\.\$2, b\[item\.\$1\]\),?\s*\)',
);

/// The same comparison by index, without a record.
const String _indexListComparison =
    'Iterable<int>.generate(a.length)'
    '.every((index) => _deepEquals(a[index], b[index]))';

/// [source], a Dart bridge written by Pigeon, with its list comparison
/// walking the indexes instead of `indexed` records, since the code of
/// fiber_app uses no record.
///
/// Throws a [StateError] when a record is still there afterwards: a new
/// version of Pigeon writes the comparison another way, and
/// [_recordListComparison] has to follow it.
///
/// ```dart
/// withoutRecords(r'a.indexed.every(((int, dynamic) item) => _deepEquals(item.$2, b[item.$1]))');
/// // 'Iterable<int>.generate(a.length).every((index) => _deepEquals(a[index], b[index]))'
/// ```
String withoutRecords(String source) {
  final rewritten = source.replaceAll(_recordListComparison, _indexListComparison);
  if (rewritten.contains('.indexed') || rewritten.contains('(int, dynamic)')) {
    throw StateError('Pigeon wrote a record tool/bridge/dart_records.dart does not rewrite.');
  }
  return rewritten;
}
