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
import 'package:fiber_app/src/navigator/builder/model/dart_code.dart';
import 'package:fiber_app/src/navigator/builder/model/url_value_kind.dart';
import 'package:fiber_app/src/navigator/builder/model/view_declaration.dart';
import 'package:fiber_app/src/navigator/builder/model/view_parameter.dart';
import 'package:fiber_app/src/navigator/builder/writing/routes_library_writer.dart';
import 'package:fiber_app/src/navigator/runtime/matching/route_matcher.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/view_fixture.dart';

/// [count] views spread over 20 folders, each with a path and a query
/// parameter.
List<ViewDeclaration> _views(int count) => [
  for (var index = 0; index < count; index++)
    ViewDeclaration(
      className: 'Screen${index}View',
      library: Uri.parse('package:app/folder${index % 20}/screen_$index.dart'),
      name: 'screen$index',
      isInitial: false,
      folders: ['folder${index % 20}'],
      parameters: const [
        PathParameter(
          name: 'id',
          kind: UrlValueKind.integer,
          type: DartCode('int'),
          valueType: DartCode('int'),
        ),
        QueryParameter(
          name: 'tab',
          kind: UrlValueKind.string,
          type: DartCode('String'),
          valueType: DartCode('String'),
        ),
      ],
    ),
];

void main() {
  test('resolving among 1,000 routes stays under a millisecond', () {
    // Arrange
    final matcher = RouteMatcher([
      for (var index = 0; index < 1000; index++)
        ViewRoute(
          path: '/folder${index % 20}/screen$index/:id',
          view: SizedBox,
          build: (_) => const SizedBox(),
        ),
    ]);
    final last = Uri.parse('/folder19/screen999/42?tab=a');
    final watch = Stopwatch()..start();

    // Act
    for (var index = 0; index < 1000; index++) {
      matcher.match(last);
    }
    final perMatch = watch.elapsedMicroseconds / 1000;

    // Assert
    debugPrint('Worst-case match among 1,000 routes: $perMatch µs');
    expect(matcher.match(last)?.pathParameters, {'id': '42'});
    expect(perMatch, lessThan(1000));
  });

  test('writing the code of 500 views takes under 10 seconds', () {
    // Arrange
    final views = _views(500);
    final watch = Stopwatch()..start();

    // Act
    final code = writeRoutes(views);

    // Assert
    debugPrint(
      'writeRoutes for 500 views: ${watch.elapsedMilliseconds} ms, '
      '${code.length} characters',
    );
    expect(watch.elapsed, lessThan(const Duration(seconds: 10)));
  });

  test(
    'reading, writing and compiling 500 views takes under 2 minutes',
    () async {
      // Arrange
      final fixture = await ViewFixture.create();
      addTearDown(fixture.dispose);
      final files = {
        for (var index = 0; index < 500; index++)
          'folder${index % 20}/screen_$index.dart': simpleView(
            className: 'Screen${index}View',
            name: 'screen$index',
            parameters: 'required this.id, this.tab',
            fields: 'final int id; final String? tab;',
          ),
      };
      final watch = Stopwatch()..start();

      // Act
      final outcome = await fixture.build(scenario: 'many', files: files);

      // Assert
      debugPrint('Fixture build of 500 views: ${watch.elapsedMilliseconds} ms');
      expect(outcome.views, hasLength(500));
      expect(outcome.compileErrors, isEmpty);
      expect(watch.elapsed, lessThan(const Duration(minutes: 2)));
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );
}
