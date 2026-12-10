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

import 'package:flutter/foundation.dart';

/// The start of the failure message of a check of the kit, such as
/// `expectBudget failed (reason):` followed by one indented line per error.
@internal
StringBuffer describeFailedCheck({required String check, required List<String> errors, required String? reason}) {
  final buffer = StringBuffer('$check failed');
  if (reason != null) {
    buffer.write(' ($reason)');
  }
  buffer.writeln(':');
  for (final error in errors) {
    buffer.writeln('  $error');
  }
  return buffer;
}

/// [lines] joined by line breaks, each starting with [indent].
@internal
String indentLines({required Iterable<String> lines, required String indent}) =>
    lines.map((line) => '$indent$line').join('\n');

/// [word] followed by an `s` unless [count] is 1, e.g. `builds` for 0.
@internal
String plural({required String word, required int count}) => count == 1 ? word : '${word}s';

/// [duration] in milliseconds, e.g. `300ms`.
@internal
String formatMilliseconds(Duration duration) => '${duration.inMilliseconds}ms';
