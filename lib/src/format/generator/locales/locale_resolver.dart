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

import 'package:fiber_app/src/format/generator/locales/cldr_language.dart';
import 'package:fiber_app/src/format/generator/locales/locale_resolution.dart';
import 'package:meta/meta.dart';

/// Finds the CLDR folder of each intl locale among the folders CLDR has.
///
/// intl and CLDR do not name locales alike: intl has `pt_BR` where CLDR has
/// `pt` for Brazil and `pt-PT` for Portugal, and `sr_Latn` where CLDR has
/// `sr-Latn`. The resolver tries the exact tag, then the tag CLDR deems
/// likely with its script, then that script alone, then the language.
@internal
final class LocaleResolver {
  /// The folders CLDR has, such as `pt` and `pt-PT`.
  final Set<String> available;

  /// The likely full tag of each tag, such as `pt` to `pt-Latn-BR`.
  final Map<String, String> likely;

  /// An ISO 3166 country code, such as `BR`.
  static final RegExp _countryPattern = RegExp(r'^[A-Z]{2}$');

  /// A UN M49 area code, such as `419` for Latin America.
  static final RegExp _areaPattern = RegExp(r'^[0-9]{3}$');

  /// A resolver among the folders [available], with the [likely] subtags of
  /// `likelySubtags.json`, such as `pt` to `pt-Latn-BR`.
  const LocaleResolver({required this.available, required this.likely});

  /// The CLDR folder of the intl [locale], `null` in the resolution when
  /// none fits.
  LocaleResolution resolve(String locale) {
    final parts = locale.split('_');
    final language = cldrLanguageOf(parts.first);
    final tag = [language, ...parts.skip(1)].join('-');
    final maximized = likely[tag] ?? likely[language];
    final maximizedParts = maximized?.split('-') ?? const <String>[];
    final candidates = <String>[tag];
    if (maximized != null && maximizedParts.length == 3) {
      final script = maximizedParts[1];
      final region = parts.length > 1 && parts.last.length == 2
          ? parts.last
          : maximizedParts[2];
      candidates
        ..add('$language-$script-$region')
        ..add('$language-$script');
    }
    candidates.add(language);
    final region = _regionOf(parts: parts, maximizedParts: maximizedParts);
    for (final candidate in candidates) {
      if (available.contains(candidate)) {
        return LocaleResolution(
          locale: locale,
          folder: candidate,
          region: region,
          isApproximate: _isApproximate(
            parts: parts,
            language: language,
            folder: candidate,
          ),
        );
      }
    }
    return LocaleResolution(
      locale: locale,
      folder: null,
      region: region,
      isApproximate: true,
    );
  }

  /// The country of an intl locale split into [parts]: its own region when
  /// it names a country, `null` when it names a wider area such as `419`,
  /// else the region of its likely tag [maximizedParts].
  static String? _regionOf({
    required List<String> parts,
    required List<String> maximizedParts,
  }) {
    if (parts.length > 1 && _countryPattern.hasMatch(parts.last)) {
      return parts.last;
    }
    if (parts.length > 1 && _areaPattern.hasMatch(parts.last)) return null;
    if (maximizedParts.length == 3 &&
        _countryPattern.hasMatch(maximizedParts[2])) {
      return maximizedParts[2];
    }
    return null;
  }

  /// Whether [folder] stands in for a region or script of [parts] that
  /// differs from the default one of [language].
  bool _isApproximate({
    required List<String> parts,
    required String language,
    required String folder,
  }) {
    if (parts.length == 1 || folder == parts.join('-')) return false;
    final defaultParts = (likely[language] ?? '').split('-');
    final folderParts = (likely[folder] ?? folder).split('-');
    final asked = parts.skip(1).toSet();
    final covered = {...defaultParts.skip(1), ...folderParts.skip(1)};
    return !asked.every(covered.contains);
  }
}
