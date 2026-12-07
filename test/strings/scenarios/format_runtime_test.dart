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

@Timeout(Duration(minutes: 5))
library;

import 'package:fiber_app_lints/strings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import 'support/flutter_app.dart';

/// Two languages, one with a region, as an app built on format has them.
const String _csv =
    'group;id;en;fr;de-CH\n'
    'common;next;Next;Suivant;Weiter\n';

/// The widget test run inside the generated app.
const String _appTest = '''
import 'package:fiber_format/format.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scenario_app/gen/strings.g.dart';

Widget app(Locale locale) => Localizations(
  locale: locale,
  delegates: const [S.delegate, DefaultWidgetsLocalizations.delegate],
  child: Builder(
    builder: (context) {
      S.of(context);
      return Text(
        Format.date.long(DateTime(2026, 11, 27)),
        textDirection: TextDirection.ltr,
      );
    },
  ),
);

void main() {
  testWidgets('the delegate makes Format and Currency follow the app', (
    tester,
  ) async {
    final before = Format.date.long(DateTime(2026, 11, 27));

    await tester.pumpWidget(app(const Locale('fr')));

    expect(before, 'Friday, November 27, 2026');
    expect(find.text('vendredi 27 novembre 2026'), findsOneWidget);
    expect(Currency.current, Currency.usd, reason: 'the phone is in the US');

    await tester.pumpWidget(app(const Locale('de', 'CH')));
    await tester.pump();

    expect(S.current, Language.deCh);
    expect(find.text('Freitag, 27. November 2026'), findsOneWidget);
  });
}
''';

void main() {
  test(
    'the generated delegate ties Format and Currency to the app language',
    () async {
      // Arrange
      final files = {
        'lib/gen/strings.g.dart': writeStrings(
          table: StringTable.parse(_csv),
          csvPath: 'assets/strings.csv',
          format: FormatLibrary.fiberFormat,
        ),
        'test/format_test.dart': _appTest,
      };
      final format = p.normalize(p.absolute('../../packages/app/kit/format'));

      // Act
      final output = await runFlutterApp(
        files,
        pathDependencies: {'fiber_format': format},
      );

      // Assert
      expect(output, contains('All tests passed!'));
    },
  );
}
