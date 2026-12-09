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

import 'package:fiber_app/src/app/platform/fiber_platform_family.dart';
import 'package:fiber_app/src/app/platform/fiber_platform_scope.dart';
import 'package:fiber_app/src/app/theme/fiber_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Hands the theme `FiberApp` shows to the widgets below it.
@internal
final class FiberThemeScope extends InheritedWidget {
  /// The theme, in the mode and on the system on screen.
  final FiberTheme theme;

  /// Makes [theme] the one of [child] and the widgets below it.
  const FiberThemeScope({super.key, required this.theme, required super.child});

  /// The theme above [context], or the standard theme of the family the app
  /// runs in, in the light mode, outside a `FiberApp`.
  static FiberTheme of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<FiberThemeScope>()?.theme ??
      FiberTheme.standardOf(FiberPlatformFamily.current).resolve(darkness: 0, platform: FiberPlatformScope.of(context));

  @override
  bool updateShouldNotify(FiberThemeScope oldWidget) => !identical(theme, oldWidget.theme);
}

/// The theme of the app, read from any widget below `FiberApp`.
extension FiberThemeContextExtension on BuildContext {
  /// The theme `FiberApp` shows, in the mode on screen and for the system
  /// the app runs on: its colors are the light or the dark ones, its fonts
  /// and its sizes the ones of the system, such as iOS or Windows, within
  /// the family of the theme.
  ///
  /// The widget that reads it is built again when the mode changes, frame
  /// by frame while the colors move from one mode to the other.
  ///
  /// ```dart
  /// Text(S.home.title, style: context.theme.fonts.title1);
  /// ColoredBox(color: context.theme.colors.surface.section, child: card);
  /// SizedBox(height: context.theme.spacing.medium);
  /// ```
  FiberTheme get theme => FiberThemeScope.of(this);

  /// [theme] in a mobile app, with the styles of text of its family, such
  /// as `body2`:
  ///
  /// ```dart
  /// Text(task.note, style: context.mobileTheme.fonts.body2);
  /// ```
  ///
  /// It throws in an app whose theme is not a `MobileTheme`.
  MobileTheme get mobileTheme => switch (theme) {
    final MobileTheme theme => theme,
    final FiberTheme other => throw _otherFamily(theme: other, asked: FiberPlatformFamily.mobile),
  };

  /// [theme] in a desktop app, with the styles of text of its family, such
  /// as `subtitle1` and `title1Strong`:
  ///
  /// ```dart
  /// Text(S.settings.title, style: context.desktopTheme.fonts.title1Strong);
  /// ```
  ///
  /// It throws in an app whose theme is not a `DesktopTheme`.
  DesktopTheme get desktopTheme => switch (theme) {
    final DesktopTheme theme => theme,
    final FiberTheme other => throw _otherFamily(theme: other, asked: FiberPlatformFamily.desktop),
  };

  /// [theme] in a web app, with the styles of text of its family, such as
  /// `subtitle1` and `body1Stronger`:
  ///
  /// ```dart
  /// Text(S.home.title, style: context.webTheme.fonts.subtitle1);
  /// ```
  ///
  /// It throws in an app whose theme is not a `WebTheme`.
  WebTheme get webTheme => switch (theme) {
    final WebTheme theme => theme,
    final FiberTheme other => throw _otherFamily(theme: other, asked: FiberPlatformFamily.web),
  };

  static FlutterError _otherFamily({required FiberTheme theme, required FiberPlatformFamily asked}) => FlutterError(
    'The theme of this app is made for ${theme.family.name}, not ${asked.name}: '
    'read context.${theme.family.name}Theme.',
  );
}
