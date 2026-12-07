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

import 'dart:async';

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:navigator_example/color_view.dart';
import 'package:navigator_example/gen/app_routes.g.dart';
import 'package:navigator_example/home_view.dart';
import 'package:navigator_example/shade.dart';

Future<AppRouter> _pumpApp(WidgetTester tester) async {
  final appRouter = router();
  addTearDown(appRouter.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: appRouter));
  await tester.pumpAndSettle();
  return appRouter;
}

BuildContext _context(WidgetTester tester) =>
    tester.element(find.byType(Scaffold).last);

void main() {
  testWidgets('the app starts on the initial view', (tester) async {
    // Arrange
    final appRouter = await _pumpApp(tester);

    // Act
    final location = appRouter.location.value;

    // Assert
    expect(location, Uri.parse('/home'));
    expect(appRouter.isOn<HomeView>().value, isTrue);
  });

  testWidgets('a path parameter goes in the path', (tester) async {
    // Arrange
    final appRouter = await _pumpApp(tester);

    // Act
    unawaited(_context(tester).navigator.greeting('Ada'));
    await tester.pumpAndSettle();

    // Assert
    expect(appRouter.location.value, Uri.parse('/greeting/Ada'));
    expect(find.text('Hello Ada'), findsOneWidget);
  });

  testWidgets('a query parameter goes in the query', (tester) async {
    // Arrange
    final appRouter = await _pumpApp(tester);

    // Act
    unawaited(_context(tester).navigator.counter(3));
    await tester.pumpAndSettle();

    // Assert
    expect(appRouter.location.value, Uri.parse('/counter?count=3'));
    expect(find.text('Count 3'), findsOneWidget);
  });

  testWidgets('an enum parameter goes in the query by its name', (
    tester,
  ) async {
    // Arrange
    final appRouter = await _pumpApp(tester);

    // Act
    unawaited(_context(tester).navigator.color(Shade.amber));
    await tester.pumpAndSettle();

    // Assert
    expect(appRouter.location.value, Uri.parse('/color?shade=amber'));
    expect(appRouter.isOn<ColorView>().value, isTrue);
    expect(find.text('amber'), findsOneWidget);
  });

  testWidgets('a deep link reads its parameters back from the URL', (
    tester,
  ) async {
    // Arrange
    await _pumpApp(tester);

    // Act
    await tester.binding.handlePushRoute('/greeting/Bob');
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('Hello Bob'), findsOneWidget);
  });

  testWidgets('pop closes the current view', (tester) async {
    // Arrange
    final appRouter = await _pumpApp(tester);
    unawaited(_context(tester).navigator.counter(1));
    await tester.pumpAndSettle();

    // Act
    _context(tester).navigator.pop();
    await tester.pumpAndSettle();

    // Assert
    expect(appRouter.isOn<HomeView>().value, isTrue);
  });
}
