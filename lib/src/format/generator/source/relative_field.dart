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

import 'package:fiber_app/src/format/generator/source/plural_patterns.dart';
import 'package:fiber_app/src/format/generator/source/relative_offset.dart';
import 'package:fiber_app/src/kit_common/generator/json_values.dart';
import 'package:meta/meta.dart';

/// One date field of CLDR: the counted forms and the words of a relative
/// time in one unit and one style, such as `in {0} days` and `tomorrow`.
@internal
final class RelativeField {
  /// A field CLDR does not define.
  static const RelativeField empty = RelativeField(
    future: PluralPatterns.empty,
    past: PluralPatterns.empty,
    phrases: {},
  );

  /// The forms of a moment some units ahead.
  final PluralPatterns future;

  /// The forms of a moment some units behind.
  final PluralPatterns past;

  /// The word of each offset the language has one for.
  final Map<RelativeOffset, String> phrases;

  /// A field of [future] and [past] forms and the [phrases] of its offsets.
  const RelativeField({
    required this.future,
    required this.past,
    required this.phrases,
  });

  /// A field of `dateFields.json`, such as the one of `day-short`.
  factory RelativeField.fromJson(Map<String, Object?> json) => RelativeField(
    future: PluralPatterns.fromJson(
      json: jsonObjectOf(json['relativeTime-type-future']),
      prefix: 'relativeTimePattern',
    ),
    past: PluralPatterns.fromJson(
      json: jsonObjectOf(json['relativeTime-type-past']),
      prefix: 'relativeTimePattern',
    ),
    phrases: {
      for (final offset in RelativeOffset.values)
        if (json['relative-type-${offset.offset}'] case final String phrase)
          offset: phrase,
    },
  );
}
