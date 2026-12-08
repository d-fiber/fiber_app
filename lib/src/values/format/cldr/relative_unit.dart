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

import 'package:fiber_app/src/values/format/cldr/plural_forms.dart';
import 'package:meta/meta.dart';

/// How a language writes a moment some units of one kind away, in one
/// style: the counted forms and the words for the closest offsets.
///
/// The counted forms are `in {0} days` and `{0} days ago`, which take any
/// number. The words name an offset without a number, such as `yesterday`
/// for -1 day, `today` for 0, `après-demain` for +2 days in French, or
/// `now` for 0 second; a language has words for a few units and offsets
/// only, so each is `null` when it has none.
///
/// ```dart
/// day.phrase(-1);                                    // hier
/// day.future.format(category: .other, number: '3'); // dans 3 jours
/// ```
@immutable
final class RelativeUnit {
  /// The forms of a moment some units ahead: `in {0} days`.
  final PluralForms future;

  /// The forms of a moment some units behind: `{0} days ago`.
  final PluralForms past;

  /// The word for two units behind, such as `avant-hier` or `vorgestern`.
  final String? beforePrevious;

  /// The word for one unit behind, such as `yesterday` or `last month`.
  final String? previous;

  /// The word for this unit, such as `today`, `this year` or `now`.
  final String? current;

  /// The word for one unit ahead, such as `tomorrow` or `next week`.
  final String? next;

  /// The word for two units ahead, such as `après-demain` or `übermorgen`.
  final String? afterNext;

  /// The counted forms [future] and [past], and the words the language has.
  const RelativeUnit({
    required this.future,
    required this.past,
    this.beforePrevious,
    this.previous,
    this.current,
    this.next,
    this.afterNext,
  });

  /// The word for [offset] units away, from -2 to 2, or `null` when the
  /// language has none for it.
  String? phrase(int offset) => switch (offset) {
    -2 => beforePrevious,
    -1 => previous,
    0 => current,
    1 => next,
    2 => afterNext,
    _ => null,
  };
}
