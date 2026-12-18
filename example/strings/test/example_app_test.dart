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

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:strings_example/gen/app/strings.g.dart';
import 'package:strings_example/main.dart';

void main() {
  testWidgets('the texts follow the language of the phone', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('fr', 'CA')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(const ExampleApp());

    expect(S.current, Language.fr);
    expect(find.text('Bonjour'), findsOne);
  });

  testWidgets('picking a language changes the texts at once', (tester) async {
    await tester.pumpWidget(const ExampleApp());

    await tester.tap(find.text('fr'));
    await tester.pumpAndSettle();

    expect(find.text('Bonjour'), findsOne);
    expect(find.text('Choisissez une langue ; les textes changent tout de suite.'), findsOne);
  });

  testWidgets('the phone language follows the phone again', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    await tester.tap(find.text('fr'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Langue du téléphone'));
    await tester.pumpAndSettle();

    expect(S.current, Language.en);
    expect(find.text('Hello'), findsOne);
  });

  testWidgets('languageOf gives a text in one language, whatever S.current', (tester) async {
    await tester.pumpWidget(const ExampleApp());

    final title = S.languageOf(Language.fr).home.title;

    expect(S.current, Language.en);
    expect(title, 'Bonjour');
    expect(find.text('Hello'), findsOne);
  });

  testWidgets('the same id in two groups keeps two different texts', (tester) async {
    await tester.pumpWidget(const ExampleApp());

    final texts = [S.home.next, S.common.next];

    expect(texts, ['Get started', 'Next']);
    expect(find.text('Get started'), findsOne);
  });

  testWidgets('an empty cell shows the first text of its row', (tester) async {
    await tester.pumpWidget(const ExampleApp());

    await tester.tap(find.text('fr'));
    await tester.pumpAndSettle();

    expect(find.text('Suivant'), findsOne);
    expect(find.text('Written in English only.'), findsOne);
  });

  testWidgets('a text with variables shows the values it is given', (tester) async {
    await tester.pumpWidget(const ExampleApp());

    expect(find.text('3 New tasks'), findsOne);
    expect(find.text('Hello Ana, 2 tasks left'), findsOne);
    expect(find.text('5, 4, 3 tasks'), findsOne);
  });

  testWidgets('each language places the variables where it needs them', (tester) async {
    await tester.pumpWidget(const ExampleApp());

    await tester.tap(find.text('fr'));
    await tester.pumpAndSettle();

    expect(find.text('3 nouvelles tâches'), findsOne);
    expect(find.text('2 tâches restent, Ana'), findsOne);
    expect(find.text('5, 4, 3 tâches'), findsOne);
  });
}
