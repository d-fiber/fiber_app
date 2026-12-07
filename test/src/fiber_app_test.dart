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
import 'package:fiber_app/testing.dart';
import 'package:flutter/foundation.dart' show SynchronousFuture;
import 'package:flutter/material.dart' hide runApp;

const String _home = 'home';

AppRouter _router() => AppRouter(
  initialLocation: '/home',
  routes: [
    ViewRoute(path: '/home', view: Text, build: (_) => const Text(_home)),
  ],
);

Future<void> _noServices() async {}

/// A date whose long form differs in each language the tests use.
final DateTime _friday = DateTime(2026, 11, 27);

/// Gives `Format` German when it loads, as the `S.delegate` of strings gives
/// the language of the app.
final class _GermanDelegate extends LocalizationsDelegate<_German> {
  const _GermanDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<_German> load(Locale locale) {
    Format.set(() => 'de');
    return SynchronousFuture<_German>(const _German());
  }

  @override
  bool shouldReload(_GermanDelegate old) => false;
}

/// What [_GermanDelegate] loads, as `S` is what the `S.delegate` loads.
final class _German {
  const _German();
}

FiberApp _app({
  Future<void> Function() services = _noServices,
  AppRouter Function() router = _router,
  NetworkImageCacheOptions imageCache = const NetworkImageCacheOptions(),
  List<CapturePart> capture = CapturePart.values,
  bool enableProviderDebug = true,
}) => FiberApp(
  services: services,
  router: router,
  imageCache: imageCache,
  capture: AnalytikaCaptureOptions(parts: capture),
  debug: FiberDebugOptions(enableProviderDebug: enableProviderDebug),
);

/// Runs [app] as `main` does, inside the real time a start awaits, then
/// draws its first frame.
Future<void> _run(WidgetTester tester, FiberApp app) async {
  addTearDown(() => tester.runAsync(FiberApp.dispose));
  await tester.runAsync(() => runApp(app));
  await tester.pump();
}

void main() {
  group('runApp', () {
    testWidgets('awaits the services before it starts the app side', (
      tester,
    ) async {
      // Arrange
      final services = Completer<void>();
      final startedBeforeServices = <bool>[];
      Future<void> slowServices() {
        startedBeforeServices.add(FiberApp.isInitialized.value);
        return services.future;
      }

      addTearDown(() => tester.runAsync(FiberApp.dispose));

      // Act
      final running = runApp(_app(services: slowServices));
      await tester.pump();

      // Assert
      expect(startedBeforeServices, [false]);
      expect(FiberApp.isInitialized.value, isFalse);
      expect(find.byType(FiberApp), findsNothing);
      services.complete();
      await tester.runAsync(() => running);
      await tester.pump();
      expect(FiberApp.isInitialized.value, isTrue);
      expect(find.text(_home), findsOneWidget);
    });

    testWidgets('starts the app side before the router of the first frame', (
      tester,
    ) async {
      // Arrange
      final startedBeforeRouter = <bool>[];
      AppRouter router() {
        startedBeforeRouter.add(FiberApp.isInitialized.value);
        return _router();
      }

      // Act
      await _run(tester, _app(router: router));

      // Assert
      expect(startedBeforeRouter, [true]);
      final navigator = tester.widget<Navigator>(find.byType(Navigator));
      expect(navigator.observers[0], isA<LoganNavigatorObserver>());
      expect(navigator.observers[1], isA<AnalytikaNavigatorObserver>());
    });

    testWidgets('throws the error of the services and shows nothing', (
      tester,
    ) async {
      // Arrange
      final error = StateError('The database cannot open.');
      Future<void> failingServices() async => throw error;
      addTearDown(() => tester.runAsync(FiberApp.dispose));

      // Act
      final running = runApp(_app(services: failingServices));

      // Assert
      await expectLater(running, throwsA(same(error)));
      await tester.pump();
      expect(FiberApp.isInitialized.value, isFalse);
      expect(find.byType(FiberApp), findsNothing);
    });

    testWidgets('throws the error of the start of the app side and stops '
        'what it started', (tester) async {
      // Arrange
      final app = _app(
        imageCache: const NetworkImageCacheOptions(ttl: Duration.zero),
      );
      addTearDown(() => tester.runAsync(FiberApp.dispose));

      // Act
      final running = runApp(app);

      // Assert
      await expectLater(
        running,
        throwsA(
          isA<NetworkImageException>().having(
            (error) => error.code,
            'code',
            NetworkImageErrorCode.invalidOptions,
          ),
        ),
      );
      await tester.pump();
      expect(FiberApp.isInitialized.value, isFalse);
      expect(find.byType(FiberApp), findsNothing);
    });

    testWidgets('starts every part of the capture', (tester) async {
      // Act
      await _run(tester, _app());

      // Assert
      expect(FiberApp.isInitialized.value, isTrue);
      expect(AnalytikaCapture.running.value, CapturePart.every);
    });

    testWidgets('starts only the parts of the capture it is given', (
      tester,
    ) async {
      // Act
      await _run(tester, _app(capture: [CapturePart.screens]));

      // Assert
      expect(AnalytikaCapture.running.value, {CapturePart.screens});
    });

    testWidgets('gives one observer of the logs and one of the analytics to '
        'the router', (tester) async {
      // Act
      await _run(tester, _app());

      // Assert
      final navigator = tester.widget<Navigator>(find.byType(Navigator));
      expect(
        navigator.observers.whereType<LoganNavigatorObserver>(),
        hasLength(1),
      );
      expect(
        navigator.observers.whereType<AnalytikaNavigatorObserver>(),
        hasLength(1),
      );
    });

    testWidgets('makes Format write in the language of the device', (
      tester,
    ) async {
      // Arrange
      tester.platformDispatcher.localeTestValue = const Locale('fr', 'FR');
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);

      // Act
      await _run(tester, _app());

      // Assert
      expect(Format.date.long(_friday), 'vendredi 27 novembre 2026');
    });

    testWidgets('makes Format follow a change of language of the device', (
      tester,
    ) async {
      // Arrange
      tester.platformDispatcher.localeTestValue = const Locale('de');
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);
      await _run(tester, _app());

      // Act
      tester.platformDispatcher.localeTestValue = const Locale('it');

      // Assert
      expect(Format.date.long(_friday), 'venerdì 27 novembre 2026');
    });

    testWidgets('makes Currency.current follow the region of the device', (
      tester,
    ) async {
      // Arrange
      tester.platformDispatcher.localeTestValue = const Locale('en', 'CH');
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);

      // Act
      await _run(tester, _app());

      // Assert
      expect(Currency.current, Currency.chf);
    });

    testWidgets('makes Currency.current take the language when the device '
        'names no region', (tester) async {
      // Arrange
      tester.platformDispatcher.localeTestValue = const Locale('ja');
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);

      // Act
      await _run(tester, _app());

      // Assert
      expect(Currency.current, Currency.jpy);
    });

    testWidgets('lets a strings delegate that loads with the first frame '
        'replace the language of the device', (tester) async {
      // Arrange
      tester.platformDispatcher.localeTestValue = const Locale('fr', 'FR');
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);
      const app = FiberApp(
        services: _noServices,
        router: _router,
        localization: FiberLocalization(delegates: [_GermanDelegate()]),
      );
      addTearDown(
        () =>
            Format.set(() => tester.platformDispatcher.locale.toLanguageTag()),
      );

      // Act
      await _run(tester, app);

      // Assert
      expect(Format.date.long(_friday), 'Freitag, 27. November 2026');
    });

    testWidgets('replaces a language given before it with the one of the '
        'device', (tester) async {
      // Arrange
      tester.platformDispatcher.localeTestValue = const Locale('fr', 'FR');
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);
      Format.set(() => 'de');

      // Act
      await _run(tester, _app());

      // Assert
      expect(Format.date.long(_friday), 'vendredi 27 novembre 2026');
    });

    testWidgets('enables the debug of provider in a debug build', (
      tester,
    ) async {
      // Act
      await _run(tester, _app());

      // Assert
      expect(ProviderDebug.enabled, isTrue);
    });

    testWidgets('leaves the debug of provider off when told to', (
      tester,
    ) async {
      // Act
      await _run(tester, _app(enableProviderDebug: false));

      // Assert
      expect(ProviderDebug.enabled, isFalse);
    });

    testWidgets('starts the image cache with its options', (tester) async {
      // Act
      await _run(
        tester,
        _app(
          imageCache: const NetworkImageCacheOptions(ttl: Duration(days: 7)),
        ),
      );

      // Assert
      expect(NetworkImageCache.isInitialized.value, isTrue);
      expect(NetworkImageCache.instance.options.ttl, const Duration(days: 7));
    });

    testWidgets('keeps the options of the first start when called again', (
      tester,
    ) async {
      // Arrange
      await _run(tester, _app());

      // Act
      await tester.runAsync(() => runApp(_app(capture: [CapturePart.screens])));
      await tester.pump();

      // Assert
      expect(AnalytikaCapture.running.value, CapturePart.every);
      expect(AppRouter.defaultObservers.factories, hasLength(2));
    });
  });

  group('FiberApp.dispose', () {
    testWidgets('undoes what runApp started', (tester) async {
      // Arrange
      await _run(tester, _app());

      // Act
      await tester.runAsync(FiberApp.dispose);

      // Assert
      expect(FiberApp.isInitialized.value, isFalse);
      expect(AnalytikaCapture.isRunning.value, isFalse);
      expect(AppRouter.defaultObservers.factories, isEmpty);
      expect(ProviderDebug.enabled, isFalse);
      expect(NetworkImageCache.isInitialized.value, isFalse);
    });

    testWidgets('lets runApp start the app again', (tester) async {
      // Arrange
      await _run(tester, _app());
      await tester.runAsync(FiberApp.dispose);

      // Act
      await _run(tester, _app());

      // Assert
      expect(FiberApp.isInitialized.value, isTrue);
      expect(AppRouter.defaultObservers.factories, hasLength(2));
    });

    testWidgets('does nothing before runApp', (tester) async {
      // Act
      await tester.runAsync(FiberApp.dispose);

      // Assert
      expect(FiberApp.isInitialized.value, isFalse);
    });
  });

  group('FiberApp.isInitialized', () {
    testWidgets('emits false, true, then false over one start and dispose', (
      tester,
    ) async {
      // Arrange
      final values = <bool>[];
      final subscription = FiberApp.isInitialized.stream.listen(values.add);
      addTearDown(subscription.cancel);
      await tester.pump();

      // Act
      await _run(tester, _app());
      await tester.runAsync(FiberApp.dispose);
      await tester.pump();

      // Assert
      expect(values, [false, true, false]);
    });
  });

  group('FiberApp', () {
    testWidgets('gives every parameter to FiberWidgetsApp', (tester) async {
      // Arrange
      Widget builder(BuildContext context, Widget? child) =>
          child ?? const SizedBox();
      String onGenerateTitle(BuildContext context) => 'Tasks';
      final router = _router();
      final identity = FiberAppIdentity(
        title: 'Title',
        onGenerateTitle: onGenerateTitle,
        color: const Color(0xFF000000),
      );
      const localization = FiberLocalization(
        locale: Locale('fr'),
        supportedLocales: [Locale('en'), Locale('fr')],
        delegates: GlobalMaterialLocalizations.delegates,
      );
      const debug = FiberDebugOptions(showCheckedModeBanner: false);
      final app = FiberApp(
        services: _noServices,
        router: () => router,
        identity: identity,
        localization: localization,
        builder: builder,
        debug: debug,
        restorationScopeId: 'app',
        platform: FiberPlatform.linux,
      );

      // Act
      await tester.pumpWidget(app);

      // Assert
      final root = tester.widget<FiberWidgetsApp>(find.byType(FiberWidgetsApp));
      expect(root.routerConfig, same(router));
      expect(root.identity, same(identity));
      expect(root.localization, same(localization));
      expect(root.builder, same(builder));
      expect(root.debug, same(debug));
      expect(root.restorationScopeId, 'app');
      expect(root.platform, FiberPlatform.linux);
    });

    testWidgets('gives its options of the analytics to AnalytikaRoot', (
      tester,
    ) async {
      // Arrange
      const rageTaps = RageTapOptions(taps: 6);
      const sections = SectionOptions(seenAfter: Duration(seconds: 2));
      const userId = ScreenParameterName('userId');
      const app = FiberApp(
        services: _noServices,
        router: _router,
        capture: AnalytikaCaptureOptions(
          rageTaps: rageTaps,
          sections: sections,
          ignoreParameters: [userId],
        ),
      );

      // Act
      await tester.pumpWidget(app);

      // Assert
      final root = tester.widget<AnalytikaRoot>(find.byType(AnalytikaRoot));
      expect(root.rageTaps, same(rageTaps));
      expect(root.sections, same(sections));
      expect(root.ignoreParameters, {userId});
      expect(find.byType(FiberWidgetsApp), findsOneWidget);
    });

    testWidgets('creates its router once, and disposes it with the app', (
      tester,
    ) async {
      // Arrange
      final routers = <AppRouter>[];
      AppRouter router() {
        final created = _router();
        routers.add(created);
        return created;
      }

      await tester.pumpWidget(_app(router: router));
      await tester.pumpWidget(_app(router: router));

      // Act
      await tester.pumpWidget(const SizedBox());

      // Assert
      expect(routers, hasLength(1));
      expect(
        () => routers.single.go(location: '/home'),
        throwsA(isA<DisposedAppRouterError>()),
      );
    });
  });
}
