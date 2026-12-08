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

import 'package:fiber_app/src/values/kit_common/language/locale_tag.dart';
import 'package:fiber_app/src/values/money/currency/device_locale.dart';
import 'package:meta/meta.dart';

/// Where `Currency.current` reads the region and the language of the user,
/// and how a language tag gives a country.
///
/// It reads the locale of the device until `Currency.useLocale` replaces
/// both functions, as the `S.delegate` of strings and the `runApp` of fiber_app
/// do. A tag is read by [LocaleTag], as format reads it, so any spelling a
/// device or a settings screen uses gives the same country: `pt-BR`,
/// `pt_BR`, `PT_br`, `pt_BR.UTF-8` or `pt-BR-u-ca-gregory`.
@internal
// ignore: avoid_classes_with_only_static_members
abstract final class CurrencyLocale {
  /// The region of the device, such as `FR`, `null` when it gives none.
  static String? Function() region = _deviceRegion;

  /// The language tag of the app, such as `fr` or `pt-BR`.
  static String Function() language = deviceLocaleName;

  /// The country of [tag], or the most likely one for its language among
  /// [likely]: `BR` for `pt-BR`, `FR` for `fr`, `TW` for `zh-Hant`.
  ///
  /// It is `null` for a tag that names an area, as `es-419` names Latin
  /// America, or no known language.
  static String? regionOf({
    required String tag,
    required Map<String, String> likely,
  }) {
    final locale = LocaleTag.parse(tag);
    if (locale.hasArea) return null;
    final country = locale.country;
    if (country != null) return country;
    final script = locale.script;
    if (script != null) {
      final scripted = likely['${locale.language}-$script'];
      if (scripted != null) return scripted;
    }
    return likely[locale.language];
  }

  /// The country [tag] names itself, such as `FR` for `fr_FR.UTF-8`, `null`
  /// when it names none.
  static String? explicitRegionOf(String tag) => LocaleTag.parse(tag).country;

  static String? _deviceRegion() => explicitRegionOf(deviceLocaleName());
}
