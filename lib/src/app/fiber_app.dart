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

import 'package:fiber_analytika_app/analytika_app.dart';
import 'package:fiber_app/src/app/localization/fiber_localization.dart';
import 'package:fiber_app/src/app/localization/fiber_strings_delegate.dart';
import 'package:fiber_app/src/app/platform/fiber_orientation.dart';
import 'package:fiber_app/src/app/platform/fiber_platform_family.dart';
import 'package:fiber_app/src/app/theme/fiber_app_theme.dart';
import 'package:fiber_app/src/app/theme/host/fiber_theme_host.dart';
import 'package:fiber_app/src/app/theme/standard_theme.dart';
import 'package:fiber_app/src/app/widgets_app/fiber_widgets_app.dart';
import 'package:fiber_app/src/navigation/router/app_router.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

/// The root of a Fiber app, which Fiber's `runApp` starts, then shows.
///
/// A Fiber app starts in an order that matters: its services first, in
/// `main`, which open the database, the logs and the analytics, then the
/// app side, which `runApp` starts: `AnalytikaApp`, the observers that
/// report every screen, the cache of the images. Then the first frame,
/// whose screens read the services.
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
///   return FiberApp(router: router(), title: () => S.common.tasks, theme: const Theme(), strings: S.delegate);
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
/// It follows the device by itself, with nothing to wire in `main`:
///
/// - the light or dark mode of the system, in [theme]: the screen in the
///   old mode leaves as the theme says, a circle that grows from the last
///   touch by default, in the `themeChange` of its durations, or at once
///   when the system asks for less motion;
/// - the language of the device, among the languages of [strings], or
///   the first of them when the device speaks none;
/// - on a phone, the [orientation] of the screens.
///
/// It shows [theme] behind every page: its background, and its body style
/// and main text color for every text, and its scroll bars on a computer,
/// and gives the fonts and the sizes of the system the app runs on, within
/// the family of the theme. A widget
/// reads the theme and the strings with no `BuildContext`, such as
/// `Theme.colors.accent` and `S.common.tasks`: when the mode, the system
/// or the language changes, `FiberApp` builds every widget below it again,
/// each keeping its state, so that each reads the new values.
///
/// `FiberWidgetsApp` brings no design of Material, but the widgets of
/// Material and Cupertino work below it: `FiberApp` gives them their texts
/// in every language Flutter knows, and a theme of Material made from the
/// colors and the interaction of [theme], which follows the mode.
final class FiberApp extends StatefulWidget {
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

  /// The texts of the app, the `S.delegate` of `lib/gen/app/strings.g.dart`,
  /// or none for an app in American English only.
  ///
  /// Its languages are the ones the app shows: the language of the device
  /// when the strings have it, else their first one.
  final FiberStringsDelegate<Object?>? strings;

  /// The look of the app, such as the `Theme` of
  /// `lib/src/common/theme/theme.dart`, or the standard theme of the family
  /// the app runs in when none is given.
  final FiberAppTheme? theme;

  /// The ways the screens turn on a phone, upright only unless given.
  final FiberOrientation orientation;

  /// Wraps every page, below the localizations and the [theme]: a banner
  /// that shows the network is down.
  ///
  /// It is built again when the mode or the language changes, so it reads
  /// the theme and the strings: `Theme.colors.feedback.error`.
  final TransitionBuilder? builder;

  /// The app whose pages come from [router], named by [title].
  const FiberApp({
    super.key,
    required this.router,
    required this.title,
    this.strings,
    this.theme,
    this.orientation = FiberOrientation.portrait,
    this.builder,
  });

  @override
  State<FiberApp> createState() => _FiberAppState();
}

final class _FiberAppState extends State<FiberApp> {
  @override
  void initState() {
    super.initState();
    _turn();
  }

  @override
  void didUpdateWidget(FiberApp oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.orientation != oldWidget.orientation) _turn();
  }

  @override
  Widget build(BuildContext context) => AnalytikaRoot(
    child: FiberWidgetsApp(
      routerConfig: widget.router,
      title: widget.title,
      localization: _localization(),
      builder: _themed,
    ),
  );

  /// The languages of [FiberApp.strings], with the texts of the widgets of
  /// Flutter in each of them.
  FiberLocalization _localization() {
    final strings = widget.strings;
    if (strings == null) return const FiberLocalization(delegates: GlobalMaterialLocalizations.delegates);
    return FiberLocalization(
      supportedLocales: strings.supportedLocales,
      delegates: <LocalizationsDelegate<Object?>>[strings, ...GlobalMaterialLocalizations.delegates],
    );
  }

  /// Asks a phone for the [FiberApp.orientation] of the app.
  void _turn() {
    if (FiberPlatformFamily.current != FiberPlatformFamily.mobile) return;
    unawaited(SystemChrome.setPreferredOrientations(widget.orientation.deviceOrientations));
  }

  /// The pages in [FiberApp.theme], wrapped by [FiberApp.builder].
  Widget _themed(BuildContext context, Widget? child) => FiberThemeHost(
    theme: widget.theme ?? standardThemeOf(FiberPlatformFamily.current),
    child: Builder(builder: (context) => widget.builder?.call(context, child) ?? child ?? const SizedBox.shrink()),
  );
}
