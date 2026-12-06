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
///     onGenerateTitle: (_) => S.app.title,
///   ),
/// );
/// ```
///
/// [router] is a function, called once when the app first builds: by then
/// the services run and every router reports its screens, so a router
/// whose redirect reads a service can be created there.
///
/// `FiberWidgetsApp` brings no design. Material widgets, such as `AppBar`
/// or `TextField`, need the texts of Material: give them with
/// [localizationsDelegates], and a theme with [builder].
///
/// ```dart
/// FiberApp(
///   services: FiberServices.initialize,
///   router: router,
///   localizationsDelegates: GlobalMaterialLocalizations.delegates,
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

  /// The name of the app in the task switcher of the system, and of the tab
  /// in a browser; [onGenerateTitle] takes over when it is given.
  final String title;

  /// Builds the [title] in the language of the user.
  final GenerateAppTitle? onGenerateTitle;

  /// The color of the app in the task switcher of Android.
  final Color color;

  /// The language of the app; the language of the device among
  /// [supportedLocales] when null.
  final Locale? locale;

  /// The languages the app is written in, the first one when the device
  /// speaks none of them.
  final List<Locale> supportedLocales;

  /// The texts of the app and of its widgets in each language, such as
  /// `S.delegate` and `GlobalMaterialLocalizations.delegates`.
  final List<LocalizationsDelegate<Object?>> localizationsDelegates;

  /// Wraps every page, below the localizations: a theme, a banner that
  /// shows the network is down.
  final TransitionBuilder? builder;

  /// Whether the "debug" banner shows in a debug build.
  final bool debugShowCheckedModeBanner;

  /// The name under which the system saves the state of the app when it
  /// stops it; no saving when null.
  final String? restorationScopeId;

  /// The system the app behaves like, for tests and previews; the one it
  /// runs on when null.
  final FiberPlatform? platform;

  /// Whether `runApp` enables `ProviderDebug`, in a debug build only.
  final bool enableProviderDebug;

  /// How long the images of URLs are kept, and how many, for
  /// `NetworkImageView` and `CachedImageProvider`.
  final NetworkImageCacheOptions imageCache;

  /// The parts of the capture of the analytics `runApp` starts, every part
  /// by default. `AnalytikaCapture` stops and starts them again later.
  final List<CapturePart> capture;

  /// When a burst of taps counts as rage taps.
  final RageTapOptions rageTaps;

  /// The parameters of screens never recorded, such as the id of a person.
  final List<ScreenParameterName> ignoreParameters;

  /// When a section of a screen counts as seen, and how often the screen is
  /// measured.
  final SectionOptions sections;

  /// The app whose services start with [services] and whose pages come
  /// from [router].
  const FiberApp({
    super.key,
    required this.services,
    required this.router,
    this.title = '',
    this.onGenerateTitle,
    this.color = FiberWidgetsApp.defaultColor,
    this.locale,
    this.supportedLocales = const <Locale>[Locale('en', 'US')],
    this.localizationsDelegates = const <LocalizationsDelegate<Object?>>[],
    this.builder,
    this.debugShowCheckedModeBanner = true,
    this.restorationScopeId,
    this.platform,
    this.enableProviderDebug = true,
    this.imageCache = const NetworkImageCacheOptions(),
    this.capture = CapturePart.values,
    this.rageTaps = const RageTapOptions(),
    this.ignoreParameters = const <ScreenParameterName>[],
    this.sections = const SectionOptions(),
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
    ignoreParameters: widget.ignoreParameters.toSet(),
    sections: widget.sections,
    rageTaps: widget.rageTaps,
    child: FiberWidgetsApp(
      routerConfig: _router,
      title: widget.title,
      onGenerateTitle: widget.onGenerateTitle,
      color: widget.color,
      locale: widget.locale,
      supportedLocales: widget.supportedLocales,
      localizationsDelegates: widget.localizationsDelegates,
      builder: widget.builder,
      debugShowCheckedModeBanner: widget.debugShowCheckedModeBanner,
      restorationScopeId: widget.restorationScopeId,
      platform: widget.platform,
    ),
  );
}
