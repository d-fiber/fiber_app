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

import 'package:fiber_app/fiber_app.dart';

/// A few amounts computed with each feature of `Money`, written with
/// `toString`, which is the same in every language.
final class Samples {
  /// The samples, which hold no state.
  const Samples();

  /// The same price created from minor units and parsed from a text.
  List<String> creating() => [
    '${const Money.minor(minorUnits: 1999, currency: .eur)}',
    '${Money.parse(text: '19.99', currency: .eur)}',
  ];

  /// The same 1234 minor units in three currencies with 2, 0 and 3
  /// decimals.
  List<String> currencies() => [
    for (final currency in [Currency.eur, Currency.jpy, Currency.kwd])
      '${Money.minor(minorUnits: 1234, currency: currency)} (${currency.digits} digits)',
  ];

  /// 0.10 plus 0.20, which is exactly 0.30, unlike with a `double`.
  List<String> exactSum() {
    final sum =
        Money.parse(text: '0.10', currency: .eur) +
        Money.parse(text: '0.20', currency: .eur);
    return ['$sum', '${sum == Money.parse(text: '0.30', currency: .eur)}'];
  }

  /// A product, a division and a percentage, each rounded once by the mode
  /// given in the call.
  List<String> rounding() {
    final price = Money.parse(text: '1.25', currency: .eur);
    return [
      '${price.multiply(factor: 0.5)}',
      '${price.multiply(factor: 0.5, rounding: .halfUp)}',
      '${Money.parse(text: '1', currency: .eur).divide(divisor: 3, rounding: .up)}',
      '${Money.parse(text: '19.99', currency: .eur).percent(percent: 20)}',
    ];
  }

  /// 10 EUR split in three shares and allocated by ratios, every cent kept.
  List<String> sharing() {
    final bill = Money.parse(text: '10', currency: .eur);
    return [
      bill.split(3).join(' + '),
      bill.allocate([2, 1, 1]).join(' + '),
    ];
  }

  /// The sum of the three shares of 10 EUR, and of no amount at all.
  List<String> sum() => [
    '${Money.sum(
      amounts: Money.parse(text: '10', currency: .eur).split(3),
      currency: .eur,
    )}',
    '${Money.sum(amounts: const [], currency: .jpy)}',
  ];

  /// Two amounts compared, the larger one, and a list sorted.
  List<String> comparison() {
    final small = Money.parse(text: '4.20', currency: .eur);
    final large = Money.parse(text: '7.40', currency: .eur);
    return [
      '${small < large}',
      '${small.max(large)}',
      ([large, small]..sort()).join(' < '),
    ];
  }

  /// The message of the error thrown when euros and dollars are added.
  String mixedCurrencies() {
    try {
      return '${Money.parse(text: '1', currency: .eur) + Money.parse(text: '1', currency: .usd)}';
      // ignore: avoid_catching_errors, `money` throws a typed Error to match
    } on CurrencyMismatchError catch (error) {
      return error.message;
    }
  }
}
