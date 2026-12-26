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

import 'package:fiber_app/src/app/root/family_root.dart';
import 'package:fiber_app/src/platform/platform_family.dart';
import 'package:fiber_app/src/theme/families/desktop/base_theme.dart';
import 'package:flutter/foundation.dart';

/// The root of a desktop app, for macOS, Windows and Linux computers, which Fiber's `runApp` starts, then shows.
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
///   await runApp(Desktop(router: router(), title: () => S.common.name, theme: const Theme(), strings: S.delegate));
/// }
/// ```
///
/// A phone app starts an `App` and a web app a `Web` instead, each from the library of its family: an app made for computers
/// imports `package:fiber_app/desktop.dart`, which knows neither.
///
/// It follows the device by itself, with nothing to wire in `main`: the
/// light or dark mode of the system, in [theme], and the language of the
/// device, among the languages of `strings`, unless `locale` gives the
/// language the user chose. It shows [theme] behind every page: its
/// background, its body style and main text color for every text, and its scroll bars,
/// and gives the fonts and the sizes of macOS, Windows or Linux. When the mode, the system or
/// the language changes, `Desktop` builds every widget below it again, each
/// keeping its state, so that each reads the new values.
///
/// The widgets of Material and Cupertino work below it: `Desktop` gives them
/// their texts in every language Flutter knows, and a theme of Material
/// made from the colors and the interaction of [theme].
final class Desktop extends FamilyRoot {
  /// The look of the app, such as the `Theme` of `lib/gen/theme/theme.g.dart`,
  /// or the standard desktop theme when none is given.
  ///
  /// It is a desktop theme, written on the `BaseTheme` of
  /// `package:fiber_app/desktop.dart`, so a theme made for phones or browsers does not fit.
  @override
  final BaseTheme? theme;

  /// The desktop app whose pages come from `router`, named by `title`.
  const Desktop({
    super.key,
    required super.router,
    required super.title,
    super.strings,
    super.locale,
    this.theme,
    super.builder,
  });

  @internal
  @override
  PlatformFamily get family => PlatformFamily.desktop;
}
