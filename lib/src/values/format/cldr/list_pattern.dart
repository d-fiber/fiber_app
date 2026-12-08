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

import 'package:meta/meta.dart';

/// How a language joins the parts of a list, as Unicode CLDR writes it,
/// `{0}` and `{1}` standing for the two sides of each join.
///
/// A list of two takes [two]; a longer one takes [start] for its first
/// join, [middle] for the inner ones and [end] for the last, since French
/// writes `1 heure, 5 minutes et 9 secondes` with a comma first and `et`
/// last.
///
/// ```dart
/// const units = ListPattern(
///   two: '{0} et {1}',
///   start: '{0}, {1}',
///   middle: '{0}, {1}',
///   end: '{0} et {1}',
/// );
/// units.join(['1 heure', '5 minutes']); // 1 heure et 5 minutes
/// ```
@immutable
final class ListPattern {
  /// The join of a list of exactly two parts.
  final String two;

  /// The first join of a list of three parts or more.
  final String start;

  /// Each inner join of a list of four parts or more.
  final String middle;

  /// The last join of a list of three parts or more.
  final String end;
  static final RegExp _placeholder = RegExp(r'\{([01])\}');

  /// The four joins of a list.
  const ListPattern({
    required this.two,
    required this.start,
    required this.middle,
    required this.end,
  });

  /// [parts] joined as the language joins them: an empty string for no
  /// part, the part itself for one.
  String join(List<String> parts) {
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts.first;
    if (parts.length == 2) {
      return _fill(pattern: two, first: parts[0], second: parts[1]);
    }
    var result = _fill(
      pattern: end,
      first: parts[parts.length - 2],
      second: parts.last,
    );
    for (var index = parts.length - 3; index > 0; index--) {
      result = _fill(pattern: middle, first: parts[index], second: result);
    }
    return _fill(pattern: start, first: parts.first, second: result);
  }

  static String _fill({
    required String pattern,
    required String first,
    required String second,
  }) => pattern.replaceAllMapped(
    _placeholder,
    (match) => match[1] == '0' ? first : second,
  );
}
