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

import 'package:fiber_analytika_app/analytika_app.dart';
import 'package:fiber_app/src/app/platform/fiber_platform_family.dart';
import 'package:fiber_app/src/app/theme/fiber_app_theme.dart';
import 'package:fiber_app/src/app/theme/standard_theme.dart';
import 'package:fiber_app/src/app/theme/widgets/fiber_theme_host.dart';
import 'package:fiber_app/src/app/widgets_app/fiber_localization.dart';
import 'package:fiber_app/src/app/widgets_app/fiber_widgets_app.dart';
import 'package:fiber_app/src/navigation/router/app_router.dart';
import 'package:flutter/widgets.dart';

/// The root of a Fiber app, which Fiber's `runApp` starts, then shows.
///
/// A Fiber app starts in an order that matters: its services first, in
/// `main`, which open the database, the logs and the analytics, then the
/// app side, which `runApp` starts: `AnalytikaApp`, the observers that report every screen, the cache of the images. Then the
/// first frame, whose screens read the services.
///
/// It builds a [FiberWidgetsApp], the root that behaves like the system it
/// runs on, inside an `AnalytikaRoot` that follows the sections, the
/// scroll and the errors of each screen, so `main` holds nothing else:
///
/// ```dart
/// Future<void> main() async {
///   await FiberServices.initialize();
///   await runApp(app());
/// }
///
/// FiberApp app() {
///   return FiberApp(
///     router: router(),
///     title: () => S.common.tasks,
///     theme: const AppTheme(),
///     localization: const FiberLocalization(
///       delegates: GlobalMaterialLocalizations.delegates,
///     ),
///     builder: (_, child) {
///       return Theme(
///         data: ThemeData(
///           colorSchemeSeed: AppTheme.colors.action.primary,
///           brightness: AppTheme.colors.brightness,
///         ),
///         child: child ?? const SizedBox(),
///       );
///     },
///   );
/// }
/// ```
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
/// It shows [theme] behind every page: its background, and its body style
/// and main text color for every text. It follows the light or dark mode
/// of the system by itself, with an animation when the system switches,
/// and gives the fonts and the sizes of the system the app runs on, within
/// the family of the theme. A widget reads it with no `BuildContext`
/// through the `AppTheme` of the app, such as `AppTheme.colors.accent`:
/// when the mode or the system changes, `FiberApp` builds every widget
/// below it again, each keeping its state, so that each reads the new
/// values.
///
/// `FiberWidgetsApp` brings no design of Material. Material widgets, such
/// as `AppBar` or `TextField`, need the texts of Material: give them with
/// the delegates of [localization], and a theme of Material made from
/// [theme] with [builder].
final class FiberApp extends StatelessWidget {
  /// The router of the app, which gives the pages, such as the one the
  /// generated `router()` creates.
  ///
  /// The app owns it, and creates it once: in the function that builds
  /// the `FiberApp`, which `main` calls once, or in a top-level
  /// `final appRouter = router();`. Either way it lives as long as the
  /// app, and nothing disposes it. It reads the observers of the logs and
  /// the analytics when it first shows, so it can be created before
  /// `runApp`, and its redirect can read a service, since `main` starts
  /// the services first:
  ///
  /// ```dart
  /// router: router(
  ///   refresh: Services.session.isConnected,
  ///   redirect: (state) => Services.session.isConnected.value
  ///       ? null
  ///       : AppLocations.auth.welcome(),
  /// ),
  /// ```
  final AppRouter router;

  /// The name of the app in the task switcher of the system, and in the
  /// tab of a browser.
  ///
  /// It is called again each time the language of the app changes, so it
  /// reads the strings: `title: () => S.common.tasks`.
  final String Function() title;

  /// The languages of the app and their texts, such as `S.delegate` and
  /// `GlobalMaterialLocalizations.delegates`.
  final FiberLocalization localization;

  /// Wraps every page, below the localizations and the [theme]: a theme of
  /// Material, a banner that shows the network is down.
  ///
  /// It is built again when the mode changes, so a theme of Material made
  /// here follows the theme: `AppTheme.colors.action.primary`.
  final TransitionBuilder? builder;

  /// The look of the app, such as the `AppTheme` of
  /// `lib/src/common/theme/theme.dart`, or the standard theme of the family
  /// the app runs in when none is given.
  final FiberAppTheme? theme;

  /// The app whose pages come from [router], named by [title].
  const FiberApp({
    super.key,
    required this.router,
    required this.title,
    this.localization = const FiberLocalization(),
    this.builder,
    this.theme,
  });

  @override
  Widget build(BuildContext context) => AnalytikaRoot(
    child: FiberWidgetsApp(routerConfig: router, title: title, localization: localization, builder: _themed),
  );

  /// The pages in [theme], wrapped by [builder].
  Widget _themed(BuildContext context, Widget? child) => FiberThemeHost(
    theme: theme ?? standardThemeOf(FiberPlatformFamily.current),
    child: Builder(builder: (context) => builder?.call(context, child) ?? child ?? const SizedBox.shrink()),
  );
}
