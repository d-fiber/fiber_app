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

import 'package:fiber_app/src/values/format/cldr/plural_category.dart';
import 'package:meta/meta.dart';

/// The patterns of one CLDR phrase for each plural category it gives, such
/// as `{0} hour` for one and `{0} hours` for other.
@internal
final class PluralPatterns {
  /// No pattern at all, written as `{0}` for every count.
  static const PluralPatterns empty = PluralPatterns({});

  /// The pattern of each category CLDR defines.
  final Map<PluralCategory, String> byCategory;

  /// The patterns [byCategory].
  const PluralPatterns(this.byCategory);

  /// The keys of [json] that start with [prefix], such as
  /// `unitPattern-count-one`.
  factory PluralPatterns.fromJson({
    required Map<String, Object?> json,
    required String prefix,
  }) => PluralPatterns({
    for (final category in PluralCategory.values)
      if (json['$prefix-count-${category.name}'] case final String value)
        category: value,
  });
}
