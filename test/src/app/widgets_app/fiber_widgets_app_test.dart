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
import 'package:fiber_app/src/app/shortcuts/intents/exit_app_intent.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show MaterialRectArcTween;

import '../../../support/stack_router.dart';

const Key _homeKey = ValueKey<String>('home');
const Key _detailKey = ValueKey<String>('detail');

String _title() => 'Tasks';

Widget _app(StackRouter router) => FiberWidgetsApp(routerConfig: router, title: _title);

/// The variant that runs a test on [platform], which sets
/// `debugDefaultTargetPlatformOverride` and resets it at the end.
TargetPlatformVariant _on(FiberPlatform platform) => TargetPlatformVariant.only(platform.target);

/// Makes the app behave like [platform] from its next build, within a
/// test run on a variant of [_on], which resets it.
void _switchTo(FiberPlatform platform) => debugDefaultTargetPlatformOverride = platform.target;

StackRouter _router() => StackRouter(const Focus(autofocus: true, child: SizedBox(key: _homeKey)));

final class _GreetingDelegate extends LocalizationsDelegate<String> {
  const _GreetingDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<String> load(Locale locale) => SynchronousFuture<String>('greeting ${locale.languageCode}');

  @override
  bool shouldReload(_GreetingDelegate old) => false;
}

void main() {
  group('FiberWidgetsApp', () {
    testWidgets('builds a WidgetsApp of the router, not a Material one', (tester) async {
      // Arrange
      final router = _router();

      // Act
      await tester.pumpWidget(_app(router));

      // Assert
      final app = tester.widget<WidgetsApp>(find.byType(WidgetsApp));
      expect(app.routerConfig, same(router));
      expect(app.color, const Color(0xFF2196F3));
      expect(find.byKey(_homeKey), findsOneWidget);
    });

    testWidgets('names the app with its title, and shows no banner nor '
        'saves its state', (tester) async {
      // Arrange
      final router = _router();

      // Act
      await tester.pumpWidget(_app(router));

      // Assert
      final app = tester.widget<WidgetsApp>(find.byType(WidgetsApp));
      expect(app.debugShowCheckedModeBanner, isFalse);
      expect(app.restorationScopeId, isNull);
      expect(tester.widget<Title>(find.byType(Title)).title, 'Tasks');
    });

    testWidgets('asks the title again when the language changes', (tester) async {
      // Arrange
      final router = _router();
      var language = 'en';
      Widget app(Locale locale) => FiberWidgetsApp(
        routerConfig: router,
        title: () => language == 'fr' ? 'Tâches' : 'Tasks',
        localization: FiberLocalization(locale: locale, supportedLocales: const <Locale>[Locale('en'), Locale('fr')]),
      );
      await tester.pumpWidget(app(const Locale('en')));

      // Act
      language = 'fr';
      await tester.pumpWidget(app(const Locale('fr')));

      // Assert
      expect(tester.widget<Title>(find.byType(Title)).title, 'Tâches');
    });

    testWidgets('uses the locale and the delegates it is given', (tester) async {
      // Arrange
      final router = _router();

      // Act
      await tester.pumpWidget(
        FiberWidgetsApp(
          routerConfig: router,
          title: _title,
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

    testWidgets('follows the language of the device when it changes, and when the app comes back', (tester) async {
      // Arrange
      tester.platformDispatcher.localesTestValue = const <Locale>[Locale('en')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      await tester.pumpWidget(
        FiberWidgetsApp(
          routerConfig: _router(),
          title: _title,
          localization: const FiberLocalization(supportedLocales: <Locale>[Locale('en'), Locale('fr')]),
        ),
      );

      // Act
      tester.platformDispatcher.localesTestValue = const <Locale>[Locale('fr', 'FR')];
      await tester.pump();
      final changed = Localizations.localeOf(tester.element(find.byKey(_homeKey)));
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();

      // Assert
      expect(changed, const Locale('fr'));
      expect(Localizations.localeOf(tester.element(find.byKey(_homeKey))), const Locale('fr'));
    });

    testWidgets('reads Arabic from right to left', (tester) async {
      // Arrange
      final router = _router();

      // Act
      await tester.pumpWidget(
        FiberWidgetsApp(
          routerConfig: router,
          title: _title,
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
          title: _title,
          builder: (context, child) => KeyedSubtree(key: wrapperKey, child: child ?? const SizedBox()),
        ),
      );

      // Assert
      expect(find.descendant(of: find.byKey(wrapperKey), matching: find.byKey(_homeKey)), findsOneWidget);
    });

    testWidgets('follows the device it runs on', (tester) async {
      // Arrange
      final router = _router();

      // Act
      await tester.pumpWidget(_app(router));

      // Assert
      final context = tester.element(find.byKey(_homeKey));
      expect(FiberPlatformScope.of(context), FiberPlatform.windows);
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

    for (final platform in FiberPlatform.values) {
      testWidgets('scrolls like ${platform.name} when a test sets it', (tester) async {
        // Arrange
        final router = _router();

        // Act
        await tester.pumpWidget(_app(router));

        // Assert
        final context = tester.element(find.byKey(_homeKey));
        final behavior = ScrollConfiguration.of(context);
        expect(FiberPlatformScope.of(context), platform);
        expect(behavior, isA<FiberScrollBehavior>());
        expect(behavior.getPlatform(context), platform.target);
      }, variant: _on(platform));
    }

    testWidgets('flies heroes on an arc on Android only', (tester) async {
      // Arrange
      final router = _router();
      const begin = Rect.fromLTWH(0, 0, 10, 10);
      const end = Rect.fromLTWH(100, 100, 10, 10);

      // Act
      await tester.pumpWidget(_app(router));
      final android = HeroControllerScope.of(tester.element(find.byType(WidgetsApp)));
      _switchTo(FiberPlatform.ios);
      await tester.pumpWidget(_app(router));
      final ios = HeroControllerScope.of(tester.element(find.byType(WidgetsApp)));

      // Assert
      expect(android.createRectTween?.call(begin, end), isA<MaterialRectArcTween>());
      expect(ios.createRectTween, isNull);
    }, variant: _on(FiberPlatform.android));

    for (final platform in <FiberPlatform>[FiberPlatform.windows, FiberPlatform.linux]) {
      testWidgets(
        'goes back on Alt+Left on ${platform.name}',
        (tester) async {
          // Arrange
          final router = _router();
          await tester.pumpWidget(_app(router));
          router.push(const Focus(autofocus: true, child: SizedBox(key: _detailKey)));
          await tester.pumpAndSettle();

          // Act
          await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
          await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
          await tester.pumpAndSettle();

          // Assert
          expect(router.depth, 1);
          expect(find.byKey(_detailKey), findsNothing);
        },
        variant: _on(platform),
        skip: kIsWeb,
      );
    }

    testWidgets(
      'goes back on Command+[ on macOS',
      (tester) async {
        // Arrange
        final router = _router();
        await tester.pumpWidget(_app(router));
        router.push(const Focus(autofocus: true, child: SizedBox(key: _detailKey)));
        await tester.pumpAndSettle();

        // Act
        await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.bracketLeft);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
        await tester.pumpAndSettle();

        // Assert
        expect(router.depth, 1);
      },
      variant: _on(FiberPlatform.macos),
      skip: kIsWeb,
    );

    testWidgets('stays on the first page when there is nothing to go back to', (tester) async {
      // Arrange
      final router = _router();
      await tester.pumpWidget(_app(router));

      // Act
      await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
      await tester.pumpAndSettle();

      // Assert
      expect(router.depth, 1);
      expect(find.byKey(_homeKey), findsOneWidget);
    }, variant: _on(FiberPlatform.linux));

    for (final platform in <FiberPlatform>[FiberPlatform.linux, FiberPlatform.windows]) {
      testWidgets(
        'asks to close the app on Ctrl+W on ${platform.name}',
        (tester) async {
          // Arrange
          var exits = 0;
          final router = StackRouter(
            Actions(
              actions: <Type, Action<Intent>>{ExitAppIntent: CallbackAction<ExitAppIntent>(onInvoke: (_) => exits++)},
              child: const Focus(autofocus: true, child: SizedBox()),
            ),
          );
          await tester.pumpWidget(_app(router));

          // Act
          await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
          await tester.sendKeyEvent(LogicalKeyboardKey.keyW);
          await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
          await tester.pump();

          // Assert
          expect(exits, 1);
        },
        variant: _on(platform),
        skip: kIsWeb,
      );
    }

    testWidgets(
      'leaves Command+Q to the menu of the Mac',
      (tester) async {
        // Arrange
        var exits = 0;
        final router = StackRouter(
          Actions(
            actions: <Type, Action<Intent>>{ExitAppIntent: CallbackAction<ExitAppIntent>(onInvoke: (_) => exits++)},
            child: const Focus(autofocus: true, child: SizedBox()),
          ),
        );
        await tester.pumpWidget(_app(router));

        // Act
        await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyQ);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyW);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
        await tester.pump();

        // Assert
        expect(exits, 1, reason: 'only Command+W belongs to the app');
      },
      variant: _on(FiberPlatform.macos),
      skip: kIsWeb,
    );

    testWidgets(
      'leaves the back and close keys to the browser',
      (tester) async {
        // Arrange
        final router = _router();
        await tester.pumpWidget(_app(router));
        router.push(const Focus(autofocus: true, child: SizedBox(key: _detailKey)));
        await tester.pumpAndSettle();

        // Act
        await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
        await tester.pumpAndSettle();

        // Assert
        expect(router.depth, 2);
      },
      variant: _on(FiberPlatform.linux),
      skip: !kIsWeb,
    );

    testWidgets('changes its behavior when the platform changes', (tester) async {
      // Arrange
      final router = _router();
      await tester.pumpWidget(_app(router));

      // Act
      _switchTo(FiberPlatform.android);
      await tester.pumpWidget(_app(router));

      // Assert
      final context = tester.element(find.byKey(_homeKey));
      expect(FiberPlatformScope.of(context), FiberPlatform.android);
      expect(ScrollConfiguration.of(context).getPlatform(context), TargetPlatform.android);
    }, variant: _on(FiberPlatform.ios));
  });
}
