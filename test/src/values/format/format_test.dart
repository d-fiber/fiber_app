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
import 'package:flutter_test/flutter_test.dart';

import '../../../format/support/normalize.dart';

/// The languages of a test app, as strings generates them.
enum _Language implements TaggedLanguage {
  en('en'),
  fr('fr'),
  ptBr('pt-BR');

  const _Language(this.tag);

  @override
  final String tag;
}

void main() {
  tearDown(() => Format.set(() => 'en'));

  test('makes every helper follow the language it is given', () {
    // Arrange
    var language = 'fr';
    Format.set(() => language);

    // Act
    final french = Format.relative.format(
      value: -1,
      unit: .day,
      numeric: .auto,
    );
    language = 'de';
    final german = Format.relative.format(
      value: -1,
      unit: .day,
      numeric: .auto,
    );

    // Assert
    expect(french, 'hier');
    expect(german, 'gestern');
  });

  test('formats with each helper of the facade', () {
    // Arrange
    Format.set(() => 'fr');

    // Act
    final date = Format.date.short(DateTime(2026, 11, 27));
    final number = Format.number.percent(ratio: 0.25);
    final price = Format.currency.price(amount: 12.5);
    final duration = Format.duration.clock(const Duration(minutes: 3));
    final size = Format.unit.fileSize(size: const DataSize.bytes(2048));

    // Assert
    expect(date, '27/11/2026');
    expect(normalize(number), '25 %');
    expect(normalize(price), '12,50 €');
    expect(duration, '03:00');
    expect(normalize(size), '2,0 ko');
  });

  test('writes in the language given to languageOf, whatever the app', () {
    // Arrange
    var language = 'de';
    Format.set(() => language);
    final french = Format.languageOf(_Language.fr);

    // Act
    final whileGerman = french.relative.format(
      value: -1,
      unit: .day,
      numeric: .auto,
    );
    language = 'en';
    final whileEnglish = french.relative.format(
      value: -1,
      unit: .day,
      numeric: .auto,
    );

    // Assert
    expect(whileGerman, 'hier');
    expect(whileEnglish, 'hier');
  });

  test('builds each language of languageOf once', () {
    // Arrange
    final first = Format.languageOf(_Language.ptBr);

    // Act
    final again = Format.languageOf(_Language.ptBr);
    final other = Format.languageOf(_Language.en);

    // Assert
    expect(identical(first, again), isTrue);
    expect(identical(first.currency, again.currency), isTrue);
    expect(identical(first, other), isFalse);
  });

  test('formats with each helper of languageOf', () {
    // Arrange
    Format.set(() => 'en');
    final french = Format.languageOf(_Language.fr);

    // Act
    final date = french.date.long(DateTime(2026, 11, 27));
    final relative = french.relative.format(value: -5, unit: .minute);
    final number = french.number.percent(ratio: 0.25);
    final price = french.currency.format(
      money: Money.parse(text: '12.50', currency: .eur),
    );
    final duration = french.duration.long(
      duration: const Duration(hours: 1, minutes: 5),
    );
    final distance = french.unit.distance(length: Length.meters(1250));

    // Assert
    expect(date, 'vendredi 27 novembre 2026');
    expect(relative, 'il y a 5 minutes');
    expect(normalize(number), '25 %');
    expect(normalize(price), '12,50 €');
    expect(normalize(duration), '1 heure et 5 minutes');
    expect(normalize(distance), '1,3 km');
  });

  test('writes prices of languageOf in the currency of Format.currency', () {
    // Arrange
    final french = Format.languageOf(_Language.fr);
    Format.currency.currency = .usd;
    addTearDown(() => Format.currency.currency = .eur);

    // Act
    final price = french.currency.price(amount: 12.5);

    // Assert
    expect(normalize(price), '12,50 USD');
  });

  test('keeps the facade on the language of the app after languageOf', () {
    // Arrange
    Format.set(() => 'de');
    Format.languageOf(_Language.fr).date.long(DateTime(2026, 11, 27));

    // Act
    final date = Format.date.long(DateTime(2026, 11, 27));

    // Assert
    expect(date, 'Freitag, 27. November 2026');
  });
}
