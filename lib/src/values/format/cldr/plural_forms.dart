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

/// The ways one phrase is written for each plural category of a language,
/// as Unicode CLDR lists them, `{0}` standing for the number.
///
/// English writes `{0} day` for one and `{0} days` for any other count,
/// while Polish needs a form for a few (`{0} dni`) and another for many
/// (`{0} dni` again, but `{0} lat` for years), and Arabic six. The caller
/// asks the plural rules of the language for the category of the number
/// as written, and [select] gives the form of that category. Some forms
/// have no `{0}`, as the Arabic `يوم` for one day.
///
/// ```dart
/// const days = PluralForms(one: '{0} day', other: '{0} days');
/// days.format(category: .other, number: '3'); // 3 days
/// days.format(category: .one, number: '1');   // 1 day
/// ```
@immutable
final class PluralForms {
  /// The form of the zero category, which Arabic, Latvian and a few other
  /// languages have; `null` falls back to [other].
  final String? zero;

  /// The form of the one category: 1 in English, 0 to 1.5 in French;
  /// `null` falls back to [other].
  final String? one;

  /// The form of the two category, as in Arabic, Hebrew or Welsh; `null`
  /// falls back to [other].
  final String? two;

  /// The form of the few category, as 2 to 4 in Polish or Russian; `null`
  /// falls back to [other].
  final String? few;

  /// The form of the many category, as 5 to 20 in Polish or Russian; `null`
  /// falls back to [other].
  final String? many;

  /// The form of any count no other category takes.
  final String other;

  /// What a form writes in place of the number.
  static const String _placeholder = '{0}';

  /// The forms of one phrase, [other] being required since every language
  /// has that category.
  const PluralForms({
    required this.other,
    this.zero,
    this.one,
    this.two,
    this.few,
    this.many,
  });

  /// The form of [category], or [other] when the phrase has none for it.
  String select(PluralCategory category) =>
      switch (category) {
        .zero => zero,
        .one => one,
        .two => two,
        .few => few,
        .many => many,
        .other => other,
      } ??
      other;

  /// The form of [category] with `{0}` replaced by [number], the count as
  /// the language writes it: `format(category: .other, number: '1 500')`
  /// gives `1 500 jours` in French.
  ///
  /// With [needsNumber] true, a form without `{0}`, such as the Arabic
  /// `ساعة` for one hour, gives way to [other], so that a number that
  /// carries information the words do not, such as the minus sign of
  /// `-1 hour`, is never dropped.
  String format({
    required PluralCategory category,
    required String number,
    bool needsNumber = false,
  }) {
    final form = select(category);
    final kept = needsNumber && !form.contains(_placeholder) ? other : form;
    return kept.replaceAll(_placeholder, number);
  }
}
