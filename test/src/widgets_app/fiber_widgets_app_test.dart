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
import 'package:fiber_app/src/widgets_app/keys/exit_app_intent.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show MaterialRectArcTween;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/stack_router.dart';

const Key _homeKey = ValueKey<String>('home');
const Key _detailKey = ValueKey<String>('detail');

Widget _app(StackRouter router, {FiberPlatform? platform}) => FiberWidgetsApp(
  routerConfig: router,
  identity: const FiberAppIdentity(title: 'Tasks'),
  platform: platform,
);

StackRouter _router() =>
    StackRouter(const Focus(autofocus: true, child: SizedBox(key: _homeKey)));

final class _GreetingDelegate extends LocalizationsDelegate<String> {
  const _GreetingDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<String> load(Locale locale) =>
      SynchronousFuture<String>('greeting ${locale.languageCode}');

  @override
  bool shouldReload(_GreetingDelegate old) => false;
}

void main() {
  group('FiberWidgetsApp', () {
    testWidgets('builds a WidgetsApp of the router, not a Material one', (
      tester,
    ) async {
      // Arrange
      final router = _router();

      // Act
      await tester.pumpWidget(_app(router));

      // Assert
      final app = tester.widget<WidgetsApp>(find.byType(WidgetsApp));
      expect(app.routerConfig, same(router));
      expect(app.title, 'Tasks');
      expect(app.color, FiberAppIdentity.defaultColor);
      expect(find.byKey(_homeKey), findsOneWidget);
    });

    testWidgets('passes the title, the banner and the restoration on', (
      tester,
    ) async {
      // Arrange
      final router = _router();

      // Act
      await tester.pumpWidget(
        FiberWidgetsApp(
          routerConfig: router,
          identity: FiberAppIdentity(onGenerateTitle: (context) => 'Generated'),
          debug: const FiberDebugOptions(showCheckedModeBanner: false),
          restorationScopeId: 'app',
        ),
      );

      // Assert
      final app = tester.widget<WidgetsApp>(find.byType(WidgetsApp));
      expect(app.debugShowCheckedModeBanner, isFalse);
      expect(app.restorationScopeId, 'app');
      expect(tester.widget<Title>(find.byType(Title)).title, 'Generated');
    });

    testWidgets('uses the locale and the delegates it is given', (
      tester,
    ) async {
      // Arrange
      final router = _router();

      // Act
      await tester.pumpWidget(
        FiberWidgetsApp(
          routerConfig: router,
          localization: const FiberLocalization(
            locale: Locale('fr'),
            supportedLocales: <Locale>[Locale('en'), Locale('fr')],
            delegates: <LocalizationsDelegate<Object?>>[_GreetingDelegate()],
          ),
        ),
      );

      // Assert
      final context = tester.element(find.byKey(_homeKey));
      expect(Localizations.localeOf(context), const Locale('fr'));
      expect(Localizations.of<String>(context, String), 'greeting fr');
    });

    testWidgets('reads Arabic from right to left', (tester) async {
      // Arrange
      final router = _router();

      // Act
      await tester.pumpWidget(
        FiberWidgetsApp(
          routerConfig: router,
          localization: const FiberLocalization(
            locale: Locale('ar'),
            supportedLocales: <Locale>[Locale('en'), Locale('ar')],
          ),
        ),
      );

      // Assert
      final context = tester.element(find.byKey(_homeKey));
      expect(Directionality.of(context), TextDirection.rtl);
    });

    testWidgets('wraps the pages in the builder', (tester) async {
      // Arrange
      final router = _router();
      const wrapperKey = ValueKey<String>('wrapper');

      // Act
      await tester.pumpWidget(
        FiberWidgetsApp(
          routerConfig: router,
          builder: (context, child) =>
              KeyedSubtree(key: wrapperKey, child: child ?? const SizedBox()),
        ),
      );

      // Assert
      expect(
        find.descendant(
          of: find.byKey(wrapperKey),
          matching: find.byKey(_homeKey),
        ),
        findsOneWidget,
      );
    });

    testWidgets('follows the device when no platform is given', (tester) async {
      // Arrange
      final router = _router();

      // Act
      await tester.pumpWidget(_app(router));

      // Assert
      final context = tester.element(find.byKey(_homeKey));
      expect(FiberPlatformScope.of(context), FiberPlatform.windows);
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

    for (final platform in FiberPlatform.values) {
      testWidgets('scrolls like ${platform.name} when told to be it', (
        tester,
      ) async {
        // Arrange
        final router = _router();

        // Act
        await tester.pumpWidget(_app(router, platform: platform));

        // Assert
        final context = tester.element(find.byKey(_homeKey));
        final behavior = ScrollConfiguration.of(context);
        expect(FiberPlatformScope.of(context), platform);
        expect(behavior, isA<FiberScrollBehavior>());
        expect(behavior.getPlatform(context), platform.target);
      });
    }

    testWidgets('flies heroes on an arc on Android only', (tester) async {
      // Arrange
      final router = _router();
      const begin = Rect.fromLTWH(0, 0, 10, 10);
      const end = Rect.fromLTWH(100, 100, 10, 10);

      // Act
      await tester.pumpWidget(_app(router, platform: FiberPlatform.android));
      final android = HeroControllerScope.of(
        tester.element(find.byType(WidgetsApp)),
      );
      await tester.pumpWidget(_app(router, platform: FiberPlatform.ios));
      final ios = HeroControllerScope.of(
        tester.element(find.byType(WidgetsApp)),
      );

      // Assert
      expect(
        android.createRectTween?.call(begin, end),
        isA<MaterialRectArcTween>(),
      );
      expect(ios.createRectTween, isNull);
    });

    for (final platform in <FiberPlatform>[
      FiberPlatform.windows,
      FiberPlatform.linux,
    ]) {
      testWidgets('goes back on Alt+Left on ${platform.name}', (tester) async {
        // Arrange
        final router = _router();
        await tester.pumpWidget(_app(router, platform: platform));
        router.push(
          const Focus(autofocus: true, child: SizedBox(key: _detailKey)),
        );
        await tester.pumpAndSettle();

        // Act
        await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
        await tester.pumpAndSettle();

        // Assert
        expect(router.depth, 1);
        expect(find.byKey(_detailKey), findsNothing);
      }, skip: kIsWeb);
    }

    testWidgets('goes back on Command+[ on macOS', (tester) async {
      // Arrange
      final router = _router();
      await tester.pumpWidget(_app(router, platform: FiberPlatform.macos));
      router.push(
        const Focus(autofocus: true, child: SizedBox(key: _detailKey)),
      );
      await tester.pumpAndSettle();

      // Act
      await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.bracketLeft);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
      await tester.pumpAndSettle();

      // Assert
      expect(router.depth, 1);
    }, skip: kIsWeb);

    testWidgets('stays on the first page when there is nothing to go back to', (
      tester,
    ) async {
      // Arrange
      final router = _router();
      await tester.pumpWidget(_app(router, platform: FiberPlatform.linux));

      // Act
      await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
      await tester.pumpAndSettle();

      // Assert
      expect(router.depth, 1);
      expect(find.byKey(_homeKey), findsOneWidget);
    });

    for (final platform in <FiberPlatform>[
      FiberPlatform.linux,
      FiberPlatform.windows,
    ]) {
      testWidgets('asks to close the app on Ctrl+W on ${platform.name}', (
        tester,
      ) async {
        // Arrange
        var exits = 0;
        final router = StackRouter(
          Actions(
            actions: <Type, Action<Intent>>{
              ExitAppIntent: CallbackAction<ExitAppIntent>(
                onInvoke: (_) => exits++,
              ),
            },
            child: const Focus(autofocus: true, child: SizedBox()),
          ),
        );
        await tester.pumpWidget(_app(router, platform: platform));

        // Act
        await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyW);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        await tester.pump();

        // Assert
        expect(exits, 1);
      }, skip: kIsWeb);
    }

    testWidgets('leaves Command+Q to the menu of the Mac', (tester) async {
      // Arrange
      var exits = 0;
      final router = StackRouter(
        Actions(
          actions: <Type, Action<Intent>>{
            ExitAppIntent: CallbackAction<ExitAppIntent>(
              onInvoke: (_) => exits++,
            ),
          },
          child: const Focus(autofocus: true, child: SizedBox()),
        ),
      );
      await tester.pumpWidget(_app(router, platform: FiberPlatform.macos));

      // Act
      await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyQ);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyW);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
      await tester.pump();

      // Assert
      expect(exits, 1, reason: 'only Command+W belongs to the app');
    }, skip: kIsWeb);

    testWidgets('leaves the back and close keys to the browser', (
      tester,
    ) async {
      // Arrange
      final router = _router();
      await tester.pumpWidget(_app(router, platform: FiberPlatform.linux));
      router.push(
        const Focus(autofocus: true, child: SizedBox(key: _detailKey)),
      );
      await tester.pumpAndSettle();

      // Act
      await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
      await tester.pumpAndSettle();

      // Assert
      expect(router.depth, 2);
    }, skip: !kIsWeb);

    testWidgets('changes its behavior when the platform changes', (
      tester,
    ) async {
      // Arrange
      final router = _router();
      await tester.pumpWidget(_app(router, platform: FiberPlatform.ios));

      // Act
      await tester.pumpWidget(_app(router, platform: FiberPlatform.android));

      // Assert
      final context = tester.element(find.byKey(_homeKey));
      expect(FiberPlatformScope.of(context), FiberPlatform.android);
      expect(
        ScrollConfiguration.of(context).getPlatform(context),
        TargetPlatform.android,
      );
    });
  });
}
