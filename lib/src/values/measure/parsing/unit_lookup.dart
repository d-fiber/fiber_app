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

import 'package:fiber_app/src/values/measure/quantity/named_unit.dart';
import 'package:meta/meta.dart';

/// The units of one quantity found by the text a measure gives them.
///
/// A symbol or a name matches as written first, so `Mm` and `mm` stay
/// apart where both exist; then without regard to case, unless two units
/// of the quantity spell the same once folded, so `KM` reads as `km`.
@internal
final class UnitLookup<U extends NamedUnit> {
  /// Each symbol and name as written, to its unit.
  final Map<String, U> _exact = {};

  /// Each symbol and name in lower case, to its unit when only one unit
  /// spells it so.
  final Map<String, U> _folded = {};

  /// A lookup over [units], every value of one unit enum.
  UnitLookup(List<U> units) {
    final folded = <String, List<U>>{};
    for (final unit in units) {
      for (final text in [unit.symbol, ...unit.names]) {
        _exact.putIfAbsent(text, () => unit);
        final matches = folded.putIfAbsent(text.toLowerCase(), () => <U>[]);
        if (!matches.contains(unit)) matches.add(unit);
      }
    }
    for (final MapEntry(key: text, value: matches) in folded.entries) {
      if (matches.length == 1) {
        _folded[text] = matches.single;
      }
    }
  }

  /// The unit [text] names, or `null` when it names none.
  U? find(String text) => _exact[text] ?? _folded[text.toLowerCase()];
}
