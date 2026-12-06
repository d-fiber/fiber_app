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

import 'package:fiber_analytika_capture/analytika_capture.dart';
import 'package:fiber_app/src/app_startup.dart';
import 'package:fiber_app/src/fiber_debug_options.dart';
import 'package:fiber_app/src/widgets_app/fiber_app_identity.dart';
import 'package:fiber_app/src/widgets_app/fiber_localization.dart';
import 'package:fiber_app/src/widgets_app/fiber_platform.dart';
import 'package:fiber_app/src/widgets_app/fiber_widgets_app.dart';
import 'package:fiber_navigator/navigator.dart';
import 'package:fiber_network_image/network_image.dart';
import 'package:flutter/widgets.dart';

/// A Fiber app: what it starts before its first frame, and the root that
/// shows it.
///
/// A Fiber app starts in an order that matters: its services first, which
/// open the database, the logs and the analytics, then the app side, which
/// makes every router report its screens, then the first frame, whose
/// screens read the services. Written by hand in each `main`, a swap goes
/// unnoticed until a log loses its screen. `FiberApp` holds everything the
/// app starts with, and Fiber's `runApp` starts it in that order.
///
/// It builds a [FiberWidgetsApp], the root that behaves like each system,
/// inside an `AnalytikaRoot` that follows the sections, the scroll and the
/// errors of each screen, so `main` holds nothing else:
///
/// ```dart
/// Future<void> main() => runApp(
///   FiberApp(
///     services: FiberServices.initialize,
///     router: router,
///     identity: FiberAppIdentity(onGenerateTitle: (_) => S.app.title),
///   ),
/// );
/// ```
///
/// The parameters that work together come in one value each: the
/// languages in [localization], the name in the task switcher in
/// [identity], the helps of a debug build in [debug], and the capture of
/// the analytics in [capture].
///
/// [router] is a function, called once when the app first builds: by then
/// the services run and every router reports its screens, so a router
/// whose redirect reads a service can be created there.
///
/// `FiberWidgetsApp` brings no design. Material widgets, such as `AppBar`
/// or `TextField`, need the texts of Material: give them with
/// the delegates of [localization], and a theme with [builder].
///
/// ```dart
/// FiberApp(
///   services: FiberServices.initialize,
///   router: router,
///   localization: FiberLocalization(
///     delegates: GlobalMaterialLocalizations.delegates,
///   ),
///   builder: (_, child) {
///     return Theme(data: theme, child: child ?? const SizedBox());
///   },
/// );
/// ```
final class FiberApp extends StatefulWidget {
  /// Whether `runApp` started the app side and [dispose] was not called
  /// since, now and as it changes. A start that failed leaves it `false`.
  ///
  /// ```dart
  /// FiberApp.isInitialized.value;               // false
  /// await runApp(app);
  /// FiberApp.isInitialized.value;               // true
  /// FiberApp.isInitialized.stream.listen(show); // true, then false
  /// ```
  static final Observable<bool> isInitialized = AppStartup.isStarted;

  /// Starts the services, before anything of the app: the generated
  /// `FiberServices.initialize`.
  ///
  /// `runApp` awaits it first, and the app side reads what it opens.
  final Future<void> Function() services;

  /// Creates the router of the app, the generated `router` function or a
  /// function that calls it with a redirect.
  ///
  /// It is called once, when the app first builds, and the router is
  /// disposed with the app.
  final AppRouter Function() router;

  /// The name and the color of the app in the task switcher of the system,
  /// and in the tab of a browser.
  final FiberAppIdentity identity;

  /// The languages of the app and their texts, such as `S.delegate` and
  /// `GlobalMaterialLocalizations.delegates`.
  final FiberLocalization localization;

  /// Wraps every page, below the localizations: a theme, a banner that
  /// shows the network is down.
  final TransitionBuilder? builder;

  /// What a debug build shows and turns on: the "debug" banner, and
  /// `ProviderDebug`, which `runApp` enables.
  final FiberDebugOptions debug;

  /// The name under which the system saves the state of the app when it
  /// stops it; no saving when null.
  final String? restorationScopeId;

  /// The system the app behaves like, for tests and previews; the one it
  /// runs on when null.
  final FiberPlatform? platform;

  /// How long the images of URLs are kept, and how many, for
  /// `NetworkImageView` and `CachedImageProvider`.
  final NetworkImageCacheOptions imageCache;

  /// What the capture of the analytics records, which `runApp` starts and
  /// the `AnalytikaRoot` above the pages follows: every part by default.
  final AnalytikaCaptureOptions capture;

  /// The app whose services start with [services] and whose pages come
  /// from [router].
  const FiberApp({
    super.key,
    required this.services,
    required this.router,
    this.identity = const FiberAppIdentity(),
    this.localization = const FiberLocalization(),
    this.builder,
    this.debug = const FiberDebugOptions(),
    this.restorationScopeId,
    this.platform,
    this.imageCache = const NetworkImageCacheOptions(),
    this.capture = const AnalytikaCaptureOptions(),
  });

  /// Undoes what `runApp` started, before `FiberServices.dispose()` at the
  /// end of a test or of the app.
  ///
  /// It stops the capture of the analytics, stops giving the observers of
  /// the logs and the analytics to new routers, disables `ProviderDebug`
  /// when `runApp` enabled it, and releases the cache of the images, which
  /// lets `FiberServices.dispose()` close the database. The language of
  /// `Format` stays. Does nothing before `runApp`.
  ///
  /// ```dart
  /// addTearDown(FiberApp.dispose);
  /// ```
  static Future<void> dispose() => AppStartup.dispose();

  @override
  State<FiberApp> createState() => _FiberAppState();
}

final class _FiberAppState extends State<FiberApp> {
  late final AppRouter _router;

  @override
  void initState() {
    super.initState();
    _router = widget.router();
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnalytikaRoot(
    ignoreParameters: widget.capture.ignoreParameters.toSet(),
    sections: widget.capture.sections,
    rageTaps: widget.capture.rageTaps,
    child: FiberWidgetsApp(
      routerConfig: _router,
      identity: widget.identity,
      localization: widget.localization,
      builder: widget.builder,
      debug: widget.debug,
      restorationScopeId: widget.restorationScopeId,
      platform: widget.platform,
    ),
  );
}
