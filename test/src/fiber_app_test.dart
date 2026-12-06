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

import 'package:fiber_analytika/testing.dart';
import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_logan/logan.dart' show Logan;
import 'package:fiber_logan/testing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';

AppRouter _router() => AppRouter(
  initialLocation: '/home',
  routes: [
    ViewRoute(path: '/home', view: Text, build: (_) => const Text('home')),
  ],
);

void main() {
  setUp(() => FiberApp.debugServicesInitialized = true);

  tearDown(() async {
    await FiberApp.dispose();
    FiberApp.debugServicesInitialized = null;
  });

  testWidgets('initialize throws when the services are not initialized', (
    tester,
  ) async {
    // Arrange
    FiberApp.debugServicesInitialized = false;

    // Act
    final initializing = FiberApp.initialize();

    // Assert
    await expectLater(
      initializing,
      throwsA(isA<FiberServicesNotInitializedError>()),
    );
    expect(FiberApp.isInitialized.value, isFalse);
    expect(AnalytikaCapture.isRunning.value, isFalse);
  });

  testWidgets('initialize throws while Logan and Analytika are not started', (
    tester,
  ) async {
    // Arrange
    FiberApp.debugServicesInitialized = null;

    // Act
    final initializing = FiberApp.initialize();

    // Assert
    await expectLater(
      initializing,
      throwsA(isA<FiberServicesNotInitializedError>()),
    );
  });

  testWidgets('initialize runs once Logan and Analytika are started', (
    tester,
  ) async {
    // Arrange
    FiberApp.debugServicesInitialized = null;
    final database = sqlite3.openInMemory();
    await tester.runAsync(() async {
      await startLoganForTest(database: database);
      await startAnalytikaForTest(database: database);
    });
    addTearDown(
      () => tester.runAsync(() async {
        await FiberApp.dispose();
        await Analytika.dispose();
        await Logan.dispose();
      }),
    );

    // Act
    await tester.runAsync(FiberApp.initialize);

    // Assert
    expect(FiberApp.isInitialized.value, isTrue);
  });

  testWidgets('initialize can run once the services are initialized', (
    tester,
  ) async {
    // Arrange
    FiberApp.debugServicesInitialized = false;
    await expectLater(
      FiberApp.initialize(),
      throwsA(isA<FiberServicesNotInitializedError>()),
    );
    FiberApp.debugServicesInitialized = true;

    // Act
    await FiberApp.initialize();

    // Assert
    expect(FiberApp.isInitialized.value, isTrue);
  });

  testWidgets('initialize starts every part of the capture', (tester) async {
    // Act
    await FiberApp.initialize();

    // Assert
    expect(FiberApp.isInitialized.value, isTrue);
    expect(AnalytikaCapture.running.value, CapturePart.every);
  });

  testWidgets('initialize starts only the parts of the capture it is given', (
    tester,
  ) async {
    // Act
    await FiberApp.initialize(capture: {CapturePart.screens});

    // Assert
    expect(AnalytikaCapture.running.value, {CapturePart.screens});
  });

  testWidgets('initialize gives the observers of the logs and the analytics '
      'to every router', (tester) async {
    // Arrange
    await FiberApp.initialize();
    final router = _router();
    addTearDown(router.dispose);

    // Act
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));

    // Assert
    final navigator = tester.widget<Navigator>(find.byType(Navigator));
    expect(navigator.observers[0], isA<LoganNavigatorObserver>());
    expect(navigator.observers[1], isA<AnalytikaNavigatorObserver>());
    expect(
      navigator.observers.whereType<LoganNavigatorObserver>(),
      hasLength(1),
    );
    expect(
      navigator.observers.whereType<AnalytikaNavigatorObserver>(),
      hasLength(1),
    );
  });

  testWidgets('Format writes in the language of the device by default', (
    tester,
  ) async {
    // Arrange
    tester.platformDispatcher.localeTestValue = const Locale('fr', 'FR');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);

    // Act
    await FiberApp.initialize();

    // Assert
    expect(Format.language, 'fr_FR');
  });

  testWidgets('Format follows a change of language of the device', (
    tester,
  ) async {
    // Arrange
    tester.platformDispatcher.localeTestValue = const Locale('de');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    await FiberApp.initialize();

    // Act
    tester.platformDispatcher.localeTestValue = const Locale('it');

    // Assert
    expect(Format.language, 'it');
  });

  testWidgets('Currency.current follows the region of the device first', (
    tester,
  ) async {
    // Arrange
    tester.platformDispatcher.localeTestValue = const Locale('en', 'CH');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);

    // Act
    await FiberApp.initialize();

    // Assert
    expect(Currency.current, Currency.chf);
  });

  testWidgets('Currency.current takes the language when the device names '
      'no region', (tester) async {
    // Arrange
    tester.platformDispatcher.localeTestValue = const Locale('ja');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);

    // Act
    await FiberApp.initialize();

    // Assert
    expect(Currency.current, Currency.jpy);
  });

  testWidgets('initialize keeps the language a strings delegate gave first', (
    tester,
  ) async {
    // Arrange
    tester.platformDispatcher.localeTestValue = const Locale('fr', 'FR');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    Format.useLanguage(() => 'de');
    addTearDown(
      () => Format.useLanguage(
        () => tester.platformDispatcher.locale.toLanguageTag(),
      ),
    );

    // Act
    await FiberApp.initialize();

    // Assert
    expect(Format.language, 'de');
  });

  testWidgets('initialize enables the debug of provider in a debug build', (
    tester,
  ) async {
    // Act
    await FiberApp.initialize();

    // Assert
    expect(ProviderDebug.enabled, isTrue);
  });

  testWidgets('a second initialize gives the future of the first', (
    tester,
  ) async {
    // Arrange
    final first = FiberApp.initialize();

    // Act
    final second = FiberApp.initialize(enableProviderDebug: false);

    // Assert
    expect(second, same(first));
    await second;
    expect(AppRouter.defaultObservers.factories, hasLength(2));
  });

  testWidgets('dispose undoes what initialize did', (tester) async {
    // Arrange
    await FiberApp.initialize();

    // Act
    await FiberApp.dispose();

    // Assert
    expect(FiberApp.isInitialized.value, isFalse);
    expect(AnalytikaCapture.isRunning.value, isFalse);
    expect(AppRouter.defaultObservers.factories, isEmpty);
    expect(AnalytikaCapture.describer, isNull);
    expect(ProviderDebug.enabled, isFalse);
  });

  testWidgets('initialize names the screens by the pattern of their route', (
    tester,
  ) async {
    // Act
    await FiberApp.initialize();

    // Assert
    expect(AnalytikaCapture.describer, describeNavigatorScreen);
  });

  testWidgets('initialize can run again after dispose', (tester) async {
    // Arrange
    await FiberApp.initialize();
    await FiberApp.dispose();

    // Act
    await FiberApp.initialize();

    // Assert
    expect(FiberApp.isInitialized.value, isTrue);
    expect(AppRouter.defaultObservers.factories, hasLength(2));
  });

  testWidgets('initialize starts the image cache with its options', (
    tester,
  ) async {
    // Act
    await FiberApp.initialize(
      imageCache: const NetworkImageCacheOptions(ttl: Duration(days: 7)),
    );

    // Assert
    expect(NetworkImageCache.isInitialized.value, isTrue);
    expect(NetworkImageCache.instance.options.ttl, const Duration(days: 7));
  });

  testWidgets('dispose stops the image cache', (tester) async {
    // Arrange
    await FiberApp.initialize();

    // Act
    await FiberApp.dispose();

    // Assert
    expect(NetworkImageCache.isInitialized.value, isFalse);
  });

  testWidgets('initialize refuses image options it cannot use', (tester) async {
    // Act
    final initializing = FiberApp.initialize(
      imageCache: const NetworkImageCacheOptions(ttl: Duration.zero),
    );

    // Assert
    await expectLater(
      initializing,
      throwsA(
        isA<NetworkImageException>().having(
          (error) => error.code,
          'code',
          NetworkImageErrorCode.invalidOptions,
        ),
      ),
    );
    expect(FiberApp.isInitialized.value, isFalse);
  });
  group('FiberApp.isInitialized', () {
    testWidgets('is false before initialize', (tester) async {
      // Act
      final isInitialized = FiberApp.isInitialized.value;

      // Assert
      expect(isInitialized, isFalse);
    });

    testWidgets('emits false, true, then false over one initialize and '
        'dispose', (tester) async {
      // Arrange
      final values = <bool>[];
      final subscription = FiberApp.isInitialized.stream.listen(values.add);
      addTearDown(subscription.cancel);
      await tester.pump();

      // Act
      await FiberApp.initialize();
      await tester.pump();
      await FiberApp.dispose();
      await tester.pump();

      // Assert
      expect(values, [false, true, false]);
    });

    testWidgets('stays false when initialize fails', (tester) async {
      // Arrange
      FiberApp.debugServicesInitialized = false;
      final values = <bool>[];
      final subscription = FiberApp.isInitialized.stream.listen(values.add);
      addTearDown(subscription.cancel);
      await tester.pump();

      // Act
      final initializing = FiberApp.initialize();

      // Assert
      await expectLater(
        initializing,
        throwsA(isA<FiberServicesNotInitializedError>()),
      );
      await tester.pump();
      expect(FiberApp.isInitialized.value, isFalse);
      expect(values, [false]);
    });
  });
}
