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
import 'package:fiber_app/src/app/theme/change/theme_change_overlay.dart';
import 'package:fiber_app/src/app/theme/mobile/standard_fonts.dart';
import 'package:fiber_app/src/app/theme/scales/standard_durations.dart';
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:fiber_app/testing.dart';
import 'package:fiber_app/theme/mobile.dart';
import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter/widgets.dart'
    show
        AppLifecycleState,
        Brightness,
        ClipPath,
        ColoredBox,
        Curves,
        DefaultTextStyle,
        Opacity,
        RawImage,
        State,
        StatefulWidget;
import 'package:material_ui/material_ui.dart' show Text, Theme;

import '../../../../support/theme_values.dart';

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));
const ThemeColor _page = ThemeColor(light: Color(0xFFF8FAFC), dark: Color(0xFF0B1120));
const ThemeColor _ink = ThemeColor(light: Color(0xFF0F172A), dark: Color(0xFFF1F5F9));
const ThemeColor _accent = ThemeColor(light: Color(0xFF7C3AED), dark: Color(0xFFA78BFA));

final class _Colors extends TestColors {
  const _Colors();

  @override
  FiberActionColors get action => const _ActionColors();

  @override
  FiberBackgroundColors get background => const _BackgroundColors();

  @override
  FiberTextColors get text => const _TextColors();

  Color get accent => _accent.color;
}

final class _ActionColors extends TestActionColors {
  const _ActionColors();

  @override
  Color get primary => _brand.color;
}

final class _BackgroundColors extends TestBackgroundColors {
  const _BackgroundColors();

  @override
  Color get primary => _page.color;
}

final class _TextColors extends TestTextColors {
  const _TextColors();

  @override
  Color get primary => _ink.color;
}

final class _Fonts extends StandardFonts {
  const _Fonts();

  @override
  ThemeFontFamily get family => const GenAssetFont('Inter');
}

final class _Interaction extends FiberInteraction {
  const _Interaction();

  @override
  double get scrollbarThickness => 4;

  @override
  Color get pressed => brandAt(0.16);

  @override
  Color get hovered => brandAt(0.08);

  @override
  Color get focused => brandAt(0.12);
}

final class _Theme extends FiberTheme {
  static const _Colors colors = _Colors();
  static const _Fonts fonts = _Fonts();
  static const _Interaction interaction = _Interaction();

  const _Theme()
    : super(
        colors: colors,
        fonts: fonts,
        interaction: interaction,
        spacing: const TestSpacing(),
        radii: const TestRadii(),
        borders: const TestBorders(),
        shadows: const TestShadows(),
        opacities: const TestOpacities(),
        sizes: const TestSizes(),
        durations: const StandardDurations(),
        easings: const TestEasings(),
        layout: const TestLayout(),
        transitions: const TestTransitions(),
      );
}

final class _FadingTheme extends FiberTheme {
  const _FadingTheme()
    : super(
        colors: _Theme.colors,
        fonts: _Theme.fonts,
        interaction: _Theme.interaction,
        spacing: const TestSpacing(),
        radii: const TestRadii(),
        borders: const TestBorders(),
        shadows: const TestShadows(),
        opacities: const TestOpacities(),
        sizes: const TestSizes(),
        durations: const StandardDurations(),
        easings: const TestEasings(),
        layout: const TestLayout(),
        transitions: const TestTransitions(
          themeChange: ThemeChangeAnimation.fade(duration: Duration(milliseconds: 300)),
        ),
      );
}

final class _CustomTheme extends FiberTheme {
  const _CustomTheme()
    : super(
        colors: _Theme.colors,
        fonts: _Theme.fonts,
        interaction: _Theme.interaction,
        spacing: const TestSpacing(),
        radii: const TestRadii(),
        borders: const TestBorders(),
        shadows: const TestShadows(),
        opacities: const TestOpacities(),
        sizes: const TestSizes(),
        durations: const StandardDurations(),
        easings: const TestEasings(),
        layout: const TestLayout(),
        transitions: const TestTransitions(
          themeChange: ThemeChangeAnimation.custom(
            builder: _recordFrame,
            curve: Curves.linear,
            duration: Duration(milliseconds: 300),
          ),
        ),
      );
}

/// The frames the custom animation of [_CustomTheme] drew.
final List<ThemeChangeFrame> _frames = <ThemeChangeFrame>[];

Widget _recordFrame(ThemeChangeFrame frame) {
  _frames.add(frame);
  return Opacity(opacity: 1 - frame.progress, child: frame.previousScreen);
}

final class _SlowTheme extends FiberTheme {
  const _SlowTheme()
    : super(
        colors: _Theme.colors,
        fonts: _Theme.fonts,
        interaction: _Theme.interaction,
        spacing: const TestSpacing(),
        radii: const TestRadii(),
        borders: const TestBorders(),
        shadows: const TestShadows(),
        opacities: const TestOpacities(),
        sizes: const TestSizes(),
        durations: const StandardDurations(),
        easings: const TestEasings(),
        layout: const TestLayout(),
        transitions: const TestTransitions(themeChange: ThemeChangeAnimation.fade(duration: Duration(seconds: 1))),
      );
}

final class _InstantTheme extends FiberTheme {
  const _InstantTheme()
    : super(
        colors: _Theme.colors,
        fonts: _Theme.fonts,
        interaction: _Theme.interaction,
        spacing: const TestSpacing(),
        radii: const TestRadii(),
        borders: const TestBorders(),
        shadows: const TestShadows(),
        opacities: const TestOpacities(),
        sizes: const TestSizes(),
        durations: const StandardDurations(),
        easings: const TestEasings(),
        layout: const TestLayout(),
        transitions: const TestTransitions(themeChange: ThemeChangeAnimation.circle(duration: Duration.zero)),
      );
}

/// The accent the page last read, on each of its builds.
final List<Color> _accents = <Color>[];

/// The states of the page created so far.
final List<State<_Page>> _states = <State<_Page>>[];

/// A page that reads the theme with no context, and is built from a
/// constant, which nothing but `FiberApp` builds again.
final class _Page extends StatefulWidget {
  const _Page();

  @override
  State<_Page> createState() => _PageState();
}

final class _PageState extends State<_Page> {
  @override
  void initState() {
    super.initState();
    _states.add(this);
  }

  @override
  Widget build(BuildContext context) {
    _accents.add(_Theme.colors.accent);
    return Text('home', style: TextStyle(color: _Theme.colors.accent));
  }
}

AppRouter _router() {
  final router = AppRouter(
    initialLocation: '/home',
    routes: [ViewRoute(path: '/home', view: _Page, build: (_) => const _Page())],
  );
  addTearDown(router.dispose);
  return router;
}

Future<void> _pump(WidgetTester tester, {FiberTheme theme = const _Theme()}) async {
  _accents.clear();
  _frames.clear();
  _states.clear();
  await tester.pumpFiberApp(FiberApp(router: _router(), title: () => 'Home', theme: theme));
  await tester.pumpAndSettle();
}

void _darkSystem(WidgetTester tester) {
  tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
  addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
}

/// The picture of the screen in the old mode, while it leaves.
final Finder _oldScreen = find.byType(ThemeChangeOverlay);

Color? _shownAccent(WidgetTester tester) => tester.widget<Text>(find.text('home')).style?.color;

void main() {
  testWidgets('shows the theme of FiberApp in the light mode of the system', (tester) async {
    // Act
    await _pump(tester);

    // Assert
    expect(_shownAccent(tester), _accent.light);
    expect(_Theme.colors.isDark, isFalse);
    expect(const _Theme().textStyle.fontFamily, 'Inter');
  });

  testWidgets('shows the high contrast while the system asks for more contrast, and follows it back', (tester) async {
    // Arrange
    tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(highContrast: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

    // Act
    await _pump(tester);
    final high = ShownTheme.current.contrast;
    tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures();
    await tester.pumpAndSettle();

    // Assert
    expect(high, FiberContrast.high);
    expect(ShownTheme.current.contrast, FiberContrast.standard);
  });

  testWidgets('starts in the dark colors on a dark system', (tester) async {
    // Arrange
    _darkSystem(tester);

    // Act
    await _pump(tester);

    // Assert
    expect(_shownAccent(tester), _accent.dark);
    expect(_Theme.colors.brightness, Brightness.dark);
  });

  testWidgets('paints the background and writes the texts in the body style and the text color', (tester) async {
    // Act
    await _pump(tester);

    // Assert
    final background = tester.widget<ColoredBox>(find.byType(ColoredBox).first);
    final style = DefaultTextStyle.of(tester.element(find.text('home'))).style;
    expect(background.color, _page.light);
    expect(style.color, _ink.light);
    expect(style.fontSize, 14);
    expect(style.fontFamily, 'Inter');
  });

  testWidgets('builds a constant widget again in the new mode once, under the old screen, and keeps its state', (
    tester,
  ) async {
    // Arrange
    await _pump(tester);
    final state = _states.single;
    final builds = _accents.length;

    // Act
    _darkSystem(tester);
    await tester.pump();
    await tester.pump();
    final duringChange = _shownAccent(tester);
    final isOldScreenShown = _oldScreen.evaluate().isNotEmpty;
    final isCircle = find.descendant(of: _oldScreen, matching: find.byType(ClipPath)).evaluate().isNotEmpty;
    await tester.pumpAndSettle();

    // Assert
    expect(duringChange, _accent.dark);
    expect(isOldScreenShown, isTrue);
    expect(isCircle, isTrue);
    expect(_oldScreen, findsNothing);
    expect(_accents.sublist(builds), <Color>[_accent.dark]);
    expect(_states, <State<_Page>>[state]);
    expect(state.mounted, isTrue);
    final background = tester.widget<ColoredBox>(find.byType(ColoredBox).first);
    expect(background.color, _page.dark);
  });

  testWidgets('fades the old screen out when the theme asks for it', (tester) async {
    // Arrange
    await _pump(tester, theme: const _FadingTheme());

    // Act
    _darkSystem(tester);
    await tester.pump();
    await tester.pump();
    final isOldScreenShown = _oldScreen.evaluate().isNotEmpty;
    await tester.pump(const Duration(milliseconds: 150));
    final opacity = tester.widget<Opacity>(find.descendant(of: _oldScreen, matching: find.byType(Opacity))).opacity;
    await tester.pumpAndSettle();

    // Assert
    expect(isOldScreenShown, isTrue);
    expect(opacity, inExclusiveRange(0, 1));
    expect(_shownAccent(tester), _accent.dark);
    expect(_oldScreen, findsNothing);
  });

  testWidgets('plays the change in the duration of the animation of the theme', (tester) async {
    // Arrange
    await _pump(tester, theme: const _SlowTheme());

    // Act
    _darkSystem(tester);
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    final isLeavingLate = _oldScreen.evaluate().isNotEmpty;
    await tester.pump(const Duration(milliseconds: 500));

    // Assert
    expect(isLeavingLate, isTrue);
    expect(_oldScreen, findsNothing);
  });

  testWidgets('draws the old screen with the custom animation of the theme, as the change goes on', (tester) async {
    // Arrange
    await _pump(tester, theme: const _CustomTheme());

    // Act
    _darkSystem(tester);
    await tester.pump();
    await tester.pump();
    final size = tester.getSize(_oldScreen);
    await tester.pumpAndSettle();

    // Assert
    final progresses = _frames.map((frame) => frame.progress).toList();
    expect(progresses.first, 0);
    expect(progresses.length, greaterThan(2));
    for (var i = 1; i < progresses.length; i++) {
      expect(progresses[i], greaterThanOrEqualTo(progresses[i - 1]));
    }
    expect(_frames.every((frame) => frame.size == size), isTrue);
    expect(_frames.every((frame) => frame.origin == size.center(Offset.zero)), isTrue);
    expect(_frames.every((frame) => frame.previousScreen is RawImage), isTrue);
    expect((_frames.first.previousScreen as RawImage).image, isNotNull);
    expect(_oldScreen, findsNothing);
    expect(_shownAccent(tester), _accent.dark);
  });

  testWidgets('starts the custom animation from the last touch', (tester) async {
    // Arrange
    await _pump(tester, theme: const _CustomTheme());
    await tester.tapAt(const Offset(40, 60));

    // Act
    _darkSystem(tester);
    await tester.pump();
    await tester.pump();

    // Assert
    expect(_frames.first.origin, const Offset(40, 60));
    await tester.pumpAndSettle();
  });

  testWidgets('skips the custom animation when the system asks for less motion', (tester) async {
    // Arrange
    tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await _pump(tester, theme: const _CustomTheme());

    // Act
    _darkSystem(tester);
    await tester.pumpAndSettle();

    // Assert
    expect(_frames, isEmpty);
    expect(_shownAccent(tester), _accent.dark);
  });

  testWidgets('goes back to the light mode when the system does', (tester) async {
    // Arrange
    _darkSystem(tester);
    await _pump(tester);

    // Act
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
    await tester.pumpAndSettle();

    // Assert
    expect(_shownAccent(tester), _accent.light);
    expect(_Theme.colors.isDark, isFalse);
  });

  testWidgets('checks the mode of the system again when the app comes back', (tester) async {
    // Arrange
    await _pump(tester);
    ShownTheme.current.isDark = true;

    // Act
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    // Assert
    expect(_Theme.colors.isDark, isFalse);
  });

  testWidgets('gives the widgets of Material a theme from the colors, in the mode shown', (tester) async {
    // Arrange
    await _pump(tester, theme: const _InstantTheme());
    final light = Theme.of(tester.element(find.text('home')));

    // Act
    _darkSystem(tester);
    await tester.pump();
    final dark = Theme.of(tester.element(find.text('home')));

    // Assert
    expect(light.brightness, Brightness.light);
    expect(light.scaffoldBackgroundColor, _page.light);
    expect(dark.brightness, Brightness.dark);
    expect(dark.scaffoldBackgroundColor, _page.dark);
  });

  testWidgets('switches at once when the change of mode takes no time', (tester) async {
    // Arrange
    await _pump(tester, theme: const _InstantTheme());

    // Act
    _darkSystem(tester);
    await tester.pump();

    // Assert
    expect(_shownAccent(tester), _accent.dark);
    expect(_Theme.colors.isDark, isTrue);
  });

  testWidgets('switches at once when the system asks for less motion', (tester) async {
    // Arrange
    tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await _pump(tester);

    // Act
    _darkSystem(tester);
    await tester.pump();

    // Assert
    expect(_shownAccent(tester), _accent.dark);
    expect(_oldScreen, findsNothing);
  });

  testWidgets('gives the sizes of the system the app runs on', (tester) async {
    // Act
    await _pump(tester);

    // Assert
    expect(const _Theme().textStyle.fontSize, 17);
    expect(_Theme.interaction.minTarget, 44);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('the builder of FiberApp reads the theme and follows the mode', (tester) async {
    // Arrange
    final seen = <Color>[];
    await tester.pumpFiberApp(
      FiberApp(
        router: _router(),
        title: () => 'Home',
        theme: const _InstantTheme(),
        builder: (context, child) {
          seen.add(_Theme.colors.action.primary);
          return child ?? const SizedBox();
        },
      ),
    );
    await tester.pumpAndSettle();

    // Act
    _darkSystem(tester);
    await tester.pump();

    // Assert
    expect(seen.first, _brand.light);
    expect(seen.last, _brand.dark);
  });

  testWidgets('shows the theme in the light mode again once FiberApp is gone', (tester) async {
    // Arrange
    _darkSystem(tester);
    await _pump(tester);

    // Act
    await tester.pumpWidget(const SizedBox());

    // Assert
    expect(_Theme.colors.isDark, isFalse);
    expect(_Theme.colors.accent, _accent.light);
  });
}
