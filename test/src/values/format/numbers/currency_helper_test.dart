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
import 'package:fiber_app/src/values/format/language/format_language.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../format/support/normalize.dart';

CurrencyHelper _helper(String tag) =>
    CurrencyHelper(language: FormatLanguage.fixed(tag));

void main() {
  test('writes a price in euros by default', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final text = helper.price(amount: 12.5);

    // Assert
    expect(normalize(text), '12,50 €');
  });

  test('writes a price in the currency of the call', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final text = helper.price(amount: 12.5, currency: .usd);

    // Assert
    expect(text, r'$12.50');
  });

  test('uses the currency set on the helper', () {
    // Arrange
    final helper = _helper('de')..currency = .chf;

    // Act
    final text = helper.price(amount: 12.5);

    // Assert
    expect(normalize(text), '12,50 CHF');
  });

  test('shows the decimals of the currency', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final yen = helper.price(amount: 1234, currency: .jpy);
    final dinar = helper.price(amount: 1.5, currency: .bhd);

    // Assert
    expect(normalize(yen), 'JPY1,234');
    expect(normalize(dinar), contains('1.500'));
  });

  test('shows the decimals the call asks for', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final text = helper.price(amount: 12, digits: 0);

    // Assert
    expect(normalize(text), '12 €');
  });

  test('shortens a large price', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final text = helper.compact(amount: 1250000);

    // Assert
    expect(normalize(text), '1,25 M €');
  });

  test('gives the symbol of a currency', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final euro = helper.symbol();
    final dollar = helper.symbol(.usd);

    // Assert
    expect(euro, '€');
    expect(dollar, 'USD');
  });

  test('writes a currency whose symbol is shared with its ISO code', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final kuwaiti = helper.price(amount: 1.5, currency: .kwd);
    final bahraini = helper.price(amount: 1.5, currency: .bhd);

    // Assert
    expect(normalize(kuwaiti), '1,500 KWD');
    expect(normalize(bahraini), '1,500 BHD');
  });

  test('keeps the shared symbol of the currency of the region', () {
    // Arrange
    final american = _helper('en_US');
    final swedish = _helper('sv');
    final japanese = _helper('ja');

    // Act
    final dollar = american.symbol(.usd);
    final canadian = american.symbol(.cad);
    final krona = swedish.symbol(.sek);
    final norwegian = swedish.symbol(.nok);
    final yen = japanese.symbol(.jpy);
    final yuan = japanese.symbol(.cny);

    // Assert
    expect(dollar, r'$');
    expect(canadian, 'CAD');
    expect(krona, 'kr');
    expect(norwegian, 'NOK');
    expect(yen, '¥');
    expect(yuan, 'CNY');
  });

  test('a compact price uses the same symbol as a full one', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final compact = helper.compact(amount: 1250000, currency: .kwd);

    // Assert
    expect(normalize(compact), contains('KWD'));
  });

  test('gives the currency of the region of the language', () {
    // Arrange
    final swiss = _helper('fr_CH');
    final french = _helper('fr');
    final brazilian = _helper('pt_BR');
    final latin = _helper('es_419');

    // Act
    final swissCurrency = swiss.regional;
    final frenchCurrency = french.regional;
    final brazilianCurrency = brazilian.regional;
    final latinCurrency = latin.regional;

    // Assert
    expect(swissCurrency, Currency.chf);
    expect(frenchCurrency, Currency.eur);
    expect(brazilianCurrency, Currency.brl);
    expect(latinCurrency, Currency.eur, reason: 'Latin America has none');
  });

  test('writes a money in its own currency from its minor units', () {
    // Arrange
    final helper = _helper('fr');
    final total =
        Money.of(amount: 0.1, currency: .eur) +
        Money.of(amount: 0.2, currency: .eur);

    // Act
    final euros = helper.format(money: total);
    final dinars = helper.format(
      money: Money.parse(text: '1234.5', currency: .kwd),
    );
    final yens = helper.format(
      money: const Money.minor(minorUnits: 1234, currency: Currency.jpy),
    );

    // Assert
    expect(normalize(euros), '0,30 €');
    expect(normalize(dinars), '1 234,500 KWD');
    expect(normalize(yens), '1 234 JPY');
  });

  test('writes a money with fewer digits rounded to even', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final down = helper.format(
      money: Money.parse(text: '12.50', currency: .eur),
      digits: 0,
    );
    final up = helper.format(
      money: Money.parse(text: '13.50', currency: .eur),
      digits: 0,
    );
    final more = helper.format(
      money: Money.parse(text: '12.5', currency: .eur),
      digits: 3,
    );

    // Assert
    expect(normalize(down), '12 €');
    expect(normalize(up), '14 €');
    expect(normalize(more), '12,500 €');
  });

  test('writes a negative money and a large one exactly', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final refund = helper.format(
      money: Money.parse(text: '-3.74', currency: .eur),
    );
    final large = helper.format(
      money: Money.parse(text: '12345678901.23', currency: .usd),
    );

    // Assert
    expect(refund, '-€3.74');
    expect(large, r'$12,345,678,901.23');
  });

  test('shortens a money with the symbol of its currency', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final euros = helper.formatCompact(
      Money.of(amount: 1250000, currency: .eur),
    );
    final dinars = helper.formatCompact(
      Money.of(amount: 1250000, currency: .kwd),
    );

    // Assert
    expect(normalize(euros), '1,25 M €');
    expect(normalize(dinars), contains('KWD'));
  });

  test('formats every currency in several languages', () {
    // Arrange
    const tags = ['fr', 'en', 'ja', 'ar'];
    final texts = <String>[];

    // Act
    for (final tag in tags) {
      final helper = _helper(tag);
      for (final currency in Currency.values) {
        texts
          ..add(helper.price(amount: 1234.5, currency: currency))
          ..add(helper.compact(amount: 1234567, currency: currency))
          ..add(helper.symbol(currency));
      }
    }

    // Assert
    expect(texts, hasLength(tags.length * Currency.values.length * 3));
    expect(texts, everyElement(isNotEmpty));
  });

  test('writes the same currency in two languages one after the other', () {
    // Arrange
    var tag = 'fr';
    final helper = CurrencyHelper(language: FormatLanguage(() => tag));
    final money = Money.parse(text: '1234.5', currency: .usd);

    // Act
    final french = helper.format(money: money);
    tag = 'en_US';
    final english = helper.format(money: money);

    // Assert
    expect(normalize(french), '1 234,50 USD');
    expect(english, r'$1,234.50');
  });
}
