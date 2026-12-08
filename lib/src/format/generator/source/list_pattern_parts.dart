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

/// The four joins of a CLDR list pattern, such as `{0} and {1}`, each empty
/// when CLDR leaves it out.
@internal
final class ListPatternParts {
  /// A pattern CLDR does not define.
  static const ListPatternParts empty = ListPatternParts(
    two: '',
    start: '',
    middle: '',
    end: '',
  );

  /// The join of a list of two items.
  final String two;

  /// The join of the first two items of a longer list.
  final String start;

  /// The join of two items in the middle of a longer list.
  final String middle;

  /// The join of the last two items of a longer list.
  final String end;

  /// The joins of a list pattern.
  const ListPatternParts({
    required this.two,
    required this.start,
    required this.middle,
    required this.end,
  });

  /// A list pattern of `listPatterns.json`.
  factory ListPatternParts.fromJson(Map<String, Object?> json) {
    String part(String key) => json[key]?.toString() ?? '';
    return ListPatternParts(
      two: part('2'),
      start: part('start'),
      middle: part('middle'),
      end: part('end'),
    );
  }
}
