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

import 'package:fiber_app/src/values/format/cldr/format_style.dart';
import 'package:meta/meta.dart';

/// One piece of language data in the three widths of Unicode CLDR, the long
/// one always there and the others only when they differ.
///
/// A missing [narrow] means the [short] form, and a missing [short] the
/// [long] one, which keeps the generated data small.
///
/// ```dart
/// const units = ByStyle(long: 'hours', short: 'h');
/// units.of(.narrow); // h
/// ```
@immutable
final class ByStyle<T extends Object> {
  /// The form that spells every word.
  final T long;

  /// The abbreviated form, `null` when it is the [long] one.
  final T? short;

  /// The form with symbols only, `null` when it is the [short] one.
  final T? narrow;

  /// The [long] form, and the [short] and [narrow] ones when they differ.
  const ByStyle({required this.long, this.short, this.narrow});

  /// The form of [style], falling back from narrow to short to long.
  T of(FormatStyle style) => switch (style) {
    .long => long,
    .short => short ?? long,
    .narrow => narrow ?? short ?? long,
  };
}
