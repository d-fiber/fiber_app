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

import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The languages of an app: the one it shows, the ones it is written in,
/// and the texts of each.
///
/// These three values only make sense together: a [locale] outside
/// [supportedLocales] is never picked, and a language of
/// [supportedLocales] without its texts in [delegates] shows the texts of
/// another. Held in one value, the languages of the app are given in one
/// place, to the root of the app, `App`, `Desktop` or `Web`, or to `RootWidgetsApp`.
///
/// When [locale] is null, the app picks the first language of the device
/// it supports, or the first of [supportedLocales] when it supports none,
/// see [resolve], and picks again when the language of the device changes.
/// The direction of the texts of every language Flutter knows is always
/// added after [delegates], so a language read from right to left needs
/// nothing more.
///
/// ```dart
/// App(
///   router: router,
///   localization: Localization(
///     supportedLocales: S.delegate.supportedLocales,
///     delegates: [S.delegate, ...GlobalMaterialLocalizations.delegates],
///   ),
/// );
/// ```
@immutable
final class Localization with Parity {
  /// The language of the app; the language of the device among
  /// [supportedLocales] when null.
  final Locale? locale;

  /// The languages the app is written in, the first one when the device
  /// speaks none of them; American English by default.
  final List<Locale> supportedLocales;

  /// The texts of the app and of its widgets in each language, such as
  /// `S.delegate` and `GlobalMaterialLocalizations.delegates`; none by
  /// default.
  final List<LocalizationsDelegate<Object?>> delegates;

  /// The languages of an app, each value left out set to its default.
  const Localization({
    this.locale,
    this.supportedLocales = const <Locale>[Locale('en', 'US')],
    this.delegates = const <LocalizationsDelegate<Object?>>[],
  });

  /// The language the app shows on a device that speaks [preferred], its
  /// favorite first.
  ///
  /// It is [locale] when given. Else it is the first language of
  /// [preferred] the app is written in: the same locale, or the first of
  /// [supportedLocales] with the same language, so that a device in
  /// Canadian French shows the French of the app. When the device speaks
  /// none of them, it is the first of [supportedLocales].
  ///
  /// ```dart
  /// const Localization(supportedLocales: [Locale('en'), Locale('fr')])
  ///     .resolve(const [Locale('de'), Locale('fr', 'CA')]); // Locale('fr')
  /// ```
  Locale resolve(List<Locale> preferred) {
    final fixed = locale;
    if (fixed != null) return fixed;
    for (final wanted in preferred) {
      if (supportedLocales.contains(wanted)) return wanted;
      for (final supported in supportedLocales) {
        if (supported.languageCode == wanted.languageCode) return supported;
      }
    }
    return supportedLocales.first;
  }

  @override
  void props(ParityProps props) => props
    ..value(name: 'locale', value: locale)
    ..value(name: 'supportedLocales', value: supportedLocales)
    ..value(name: 'delegates', value: delegates);
}
