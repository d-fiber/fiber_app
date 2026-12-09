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
import 'package:fiber_app/testing.dart';
import 'package:fiber_app/theme/mobile.dart';
import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter/widgets.dart' show Brightness, Builder, ColoredBox, DefaultTextStyle;

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));
const ThemeColor _page = ThemeColor(light: Color(0xFFF8FAFC), dark: Color(0xFF0B1120));
const ThemeColor _ink = ThemeColor(light: Color(0xFF0F172A), dark: Color(0xFFF1F5F9));
const ThemeColor _accent = ThemeColor(light: Color(0xFF7C3AED), dark: Color(0xFFA78BFA));

final class _Colors extends ThemeColors {
  const _Colors(super.screen)
    : super(
        action: const ActionColors(primary: _brand),
        background: const BackgroundColors(primary: _page),
        text: const TextColors(primary: _ink),
      );

  Color get accent => resolve(_accent);
}

typedef _Shown = FiberTheme<_Colors, ThemeInteraction, ThemeSpacing, ThemeRadii, ThemeDurations>;

final class _Theme extends FiberTheme<_Colors, ThemeInteraction, ThemeSpacing, ThemeRadii, ThemeDurations> {
  const _Theme({super.durations = const ThemeDurations()})
    : super(
        colors: _Colors.new,
        fonts: const ThemeFonts(family: GenAssetFont('Inter')),
        interaction: ThemeInteraction.new,
        spacing: const ThemeSpacing(),
        radii: const ThemeRadii(),
      );
}

/// The theme the page last read.
_Shown? _seen;

AppRouter _router() {
  final router = AppRouter(
    initialLocation: '/home',
    routes: [
      ViewRoute(
        path: '/home',
        view: Text,
        build: (_) => Builder(
          builder: (context) {
            _seen = FiberTheme.of(context);
            return const Text('home');
          },
        ),
      ),
    ],
  );
  addTearDown(router.dispose);
  return router;
}

Future<void> _pump(WidgetTester tester, {_Theme theme = const _Theme()}) async {
  _seen = null;
  await tester.pumpFiberApp(FiberApp(router: _router(), title: () => 'Home', theme: theme));
  await tester.pumpAndSettle();
}

void _darkSystem(WidgetTester tester) {
  tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
  addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
}

void main() {
  testWidgets('gives the theme of FiberApp to the pages, in the light mode of the system', (tester) async {
    // Act
    await _pump(tester);

    // Assert
    expect(_seen?.colors.action.primary, _brand.light);
    expect(_seen?.isDark, isFalse);
    expect(_seen?.fonts.body1.fontFamily, 'Inter');
  });

  testWidgets('starts in the dark colors on a dark system', (tester) async {
    // Arrange
    _darkSystem(tester);

    // Act
    await _pump(tester);

    // Assert
    expect(_seen?.colors.background.primary, _page.dark);
    expect(_seen?.brightness, Brightness.dark);
  });

  testWidgets('paints the background and writes the texts in the body style and the text color', (tester) async {
    // Act
    await _pump(tester);

    // Assert
    final background = tester.widget<ColoredBox>(find.byType(ColoredBox).first);
    final style = DefaultTextStyle.of(tester.element(find.text('home'))).style;
    expect(background.color, _page.light);
    expect(style.color, _ink.light);
    expect(style.fontSize, 17);
  });

  testWidgets('follows the system to the dark mode, through the colors between', (tester) async {
    // Arrange
    await _pump(tester);

    // Act
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    final middle = _seen?.colors.action.primary;
    await tester.pumpAndSettle();

    // Assert
    expect(middle, isNot(_brand.light));
    expect(middle, isNot(_brand.dark));
    expect(_seen?.colors.action.primary, _brand.dark);
    expect(_seen?.isDark, isTrue);
  });

  testWidgets('switches at once when the change of mode takes no time', (tester) async {
    // Arrange
    await _pump(
      tester,
      theme: const _Theme(durations: ThemeDurations(themeChange: Duration.zero)),
    );

    // Act
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await tester.pump();

    // Assert
    expect(_seen?.colors.action.primary, _brand.dark);
  });

  testWidgets('gives the cupertino fonts on an Apple device', (tester) async {
    // Act
    await _pump(tester);

    // Assert
    expect(_seen?.fonts.body1.fontSize, 17);
    expect(_seen?.interaction.minTarget, 44);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('moves a color the app adds with the others', (tester) async {
    // Arrange
    await _pump(tester);

    // Act
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    final middle = _seen?.colors.accent;
    await tester.pumpAndSettle();

    // Assert
    expect(middle, isNot(_accent.light));
    expect(middle, isNot(_accent.dark));
    expect(_seen?.colors.accent, _accent.dark);
  });

  testWidgets('the builder of FiberApp reads the theme', (tester) async {
    // Arrange
    Color? seenByBuilder;

    // Act
    await tester.pumpFiberApp(
      FiberApp(
        router: _router(),
        title: () => 'Home',
        theme: const _Theme(),
        builder: (context, child) {
          seenByBuilder = FiberTheme.of<_Colors, ThemeInteraction, ThemeSpacing, ThemeRadii, ThemeDurations>(context)
              .colors
              .accent;
          return child ?? const SizedBox();
        },
      ),
    );
    await tester.pumpAndSettle();

    // Assert
    expect(seenByBuilder, _accent.light);
  });
}
