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

import 'package:fiber_app/src/app/platform/platform_family.dart';
import 'package:fiber_app/src/app/platform/screen_orientation.dart';
import 'package:fiber_app/src/app/root/family_root.dart';
import 'package:fiber_app/src/app/theme/mobile/base_theme.dart';
import 'package:flutter/foundation.dart';

/// The root of a mobile app, for Android phones and iOS phones and tablets,
/// which Fiber's `runApp` starts, then shows.
///
/// A Fiber app starts in an order that matters: its services first, in
/// `main`, which open the database, the logs and the analytics, then the
/// app side, which `runApp` starts: `AnalytikaApp`, the observers that
/// report every screen, the cache of the images. Then the first frame,
/// whose screens read the services.
///
/// It builds a `RootWidgetsApp`, the root that behaves like the system it
/// runs on, inside an `AnalytikaRoot` that follows the sections, the
/// scroll and the errors of each screen, so `main` holds nothing else:
///
/// ```dart
/// Future<void> main() async {
///   await FiberServices.initialize();
///   await runApp(App(router: router(), title: () => S.common.name, theme: const Theme(), strings: S.delegate));
/// }
/// ```
///
/// A computer app starts a `Desktop` and a web app a `Web` instead, each
/// from the library of its family: a mobile app imports
/// `package:fiber_app/mobile.dart`, which knows neither.
///
/// It takes only what the screens need. What the app side records and
/// keeps is set in `main`, before `runApp`, and every value has a default:
///
/// - `NetworkImageCache.configure` sets how long the images are kept;
/// - `ProviderDebug.enable` follows the providers in the DevTools of a
///   debug build.
///
/// The app follows the system it runs on: a test or a preview shows
/// another one with `debugDefaultTargetPlatformOverride`.
///
/// It follows the device by itself, with nothing to wire in `main`:
///
/// - the light or dark mode of the system, in [theme]: the screen in the
///   old mode leaves as the `themeChange` of the transitions of the theme
///   says, such as a circle that grows from the last touch, in its
///   duration, or at once when the system asks for less motion;
/// - the language of the device, among the languages of `strings`, or
///   the first of them when the device speaks none, unless `locale` gives
///   the language the user chose;
/// - the [orientation] of the screens.
///
/// It shows [theme] behind every page: its background, and its body style
/// and main text color for every text, and gives the fonts and the sizes of
/// Android or iOS, as the app runs on one. A widget reads the theme and the
/// strings with no `BuildContext`, such as `Theme.colors.accent` and
/// `S.common.tasks`: when the mode, the system or the language changes,
/// `App` builds every widget below it again, each keeping its state, so
/// that each reads the new values.
///
/// `RootWidgetsApp` brings no design of Material, but the widgets of
/// Material and Cupertino work below it: `App` gives them their texts in
/// every language Flutter knows, and a theme of Material made from the
/// colors and the interaction of [theme], which follows the mode.
final class App extends FamilyRoot {
  /// The look of the app, such as the `Theme` of `lib/gen/theme/theme.g.dart`,
  /// or the standard mobile theme when none is given.
  ///
  /// It is a mobile theme, written on the `BaseTheme` of
  /// `package:fiber_app/mobile.dart`, so a theme made for computers or
  /// browsers does not fit.
  @override
  final BaseTheme? theme;

  /// The ways the screens turn when the phone turns, upright only unless
  /// given:
  ///
  /// ```dart
  /// App(router: router(), title: () => S.app.title, orientation: ScreenOrientation.any);
  /// ```
  final ScreenOrientation orientation;

  /// The mobile app whose pages come from `router`, named by `title`.
  const App({
    super.key,
    required super.router,
    required super.title,
    super.strings,
    super.locale,
    this.theme,
    this.orientation = ScreenOrientation.portrait,
    super.builder,
  });

  @internal
  @override
  PlatformFamily get family => PlatformFamily.mobile;

  @internal
  @override
  ScreenOrientation get phoneOrientation => orientation;
}
