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

import 'package:fiber_app/src/tooling/shared/cldr/json_values.dart';
import 'package:meta/meta.dart';

/// The currencies regions use today as legal tender, read from the
/// `region` object of `currencyData.json` of CLDR.
///
/// A currency a region no longer uses (`_to`), or that is not legal tender
/// (`_tender: false`), is left out.
///
/// ```dart
/// final tenders = LegalTenders.of(currencyData);
/// tenders.codes;            // [AED, AFN, ...]
/// tenders.byRegion['FR'];   // EUR
/// ```
@internal
final class LegalTenders {
  /// The code of every currency in use, sorted, each once.
  final List<String> codes;

  /// The first currency in use of each region, by region, the regions
  /// sorted.
  final Map<String, String> byRegion;

  const LegalTenders._({required this.codes, required this.byRegion});

  /// The legal tenders of the `currencyData` object of CLDR.
  factory LegalTenders.of(Map<String, Object?> currencyData) {
    final regions = jsonObjectOf(currencyData['region']);
    final codes = <String>[];
    final byRegion = <String, String>{};
    for (final region in regions.keys.toList()..sort()) {
      for (final item in jsonArrayOf(regions[region])) {
        for (final currency in jsonObjectOf(item).entries) {
          if (_isCurrentTender(jsonObjectOf(currency.value))) {
            if (!codes.contains(currency.key)) {
              codes.add(currency.key);
            }
            byRegion.putIfAbsent(region, () => currency.key);
          }
        }
      }
    }
    return LegalTenders._(codes: codes..sort(), byRegion: byRegion);
  }

  /// Whether a currency of a region, with its [details], is still in use
  /// and legal tender.
  static bool _isCurrentTender(Map<String, Object?> details) =>
      !details.containsKey('_to') && details['_tender'] != 'false';
}
