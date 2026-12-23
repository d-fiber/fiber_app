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

import 'package:fiber_app/src/app/localization/base_strings_delegate.dart';
import 'package:fiber_app/src/app/localization/localization.dart';
import 'package:fiber_app/src/app/platform/platform_family.dart';
import 'package:fiber_app/src/app/platform/screen_orientation.dart';
import 'package:fiber_app/src/app/theme/core/app_theme.dart';
import 'package:fiber_app/src/app/theme/host/theme_host.dart';
import 'package:fiber_app/src/app/theme/standard/standard_theme.dart';
import 'package:fiber_app/src/app/widgets_app/root_widgets_app.dart';
import 'package:fiber_app/src/navigation/router/app_router.dart';
import 'package:fiber_app_analytika/fiber_app_analytika.dart';
import 'package:fiber_observable/fiber_observable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;

/// What `App`, `Desktop` and `Web` share: the root of a Fiber app, which
/// Fiber's `runApp` starts, then shows.
///
/// Each family gives the type of its theme and what only it needs, and this
/// root does the rest the same way for the three.
@internal
abstract base class FamilyRoot extends StatefulWidget {
  /// The router of the app, which gives the pages, such as the one the
  /// generated `router()` creates.
  ///
  /// The app owns it, and creates it once: in the function that builds
  /// the root, which `main` calls once, or in a top-level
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
  final BaseStringsDelegate<Object?>? strings;

  /// The language the user chose in the app, or none to follow the
  /// language of the device.
  ///
  /// It is read from a service, and the app shows the new language as soon
  /// as the value changes; `null` follows the device again:
  ///
  /// ```dart
  /// locale: Services.languages.language.language.map(
  ///   (language) => language.locale,
  /// ),
  /// ```
  final Observable<Locale?>? locale;

  /// Wraps every page, below the localizations and the theme: a banner
  /// that shows the network is down.
  ///
  /// It is built again when the mode or the language changes, so it reads
  /// the theme and the strings: `Theme.colors.feedback.error`.
  final TransitionBuilder? builder;

  /// The root whose pages come from [router], named by [title].
  const FamilyRoot({super.key, required this.router, required this.title, this.strings, this.locale, this.builder});

  /// The look of the app, or none for the standard theme of [family].
  AppTheme? get theme;

  /// The family of devices the app is made for.
  @internal
  PlatformFamily get family;

  /// The ways the screens turn on a phone, or none to leave them to the
  /// system.
  @internal
  ScreenOrientation? get phoneOrientation => null;

  @override
  State<FamilyRoot> createState() => _FamilyRootState();
}

final class _FamilyRootState extends State<FamilyRoot> {
  Locale? _locale;
  StreamSubscription<Locale?>? _localeSubscription;

  @override
  void initState() {
    super.initState();
    _turn();
    _listenToLocale();
  }

  @override
  void didUpdateWidget(FamilyRoot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.phoneOrientation != oldWidget.phoneOrientation) _turn();
    if (!identical(widget.locale, oldWidget.locale)) _listenToLocale();
  }

  @override
  void dispose() {
    unawaited(_localeSubscription?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnalytikaRoot(
    child: RootWidgetsApp(
      routerConfig: widget.router,
      title: widget.title,
      localization: _localization(),
      builder: _themed,
    ),
  );

  /// The languages of [FamilyRoot.strings], with the texts of the widgets
  /// of Flutter in each of them.
  Localization _localization() {
    final strings = widget.strings;
    if (strings == null) return Localization(locale: _locale, delegates: GlobalMaterialLocalizations.delegates);
    return Localization(
      locale: _locale,
      supportedLocales: strings.supportedLocales,
      delegates: <LocalizationsDelegate<Object?>>[strings, ...GlobalMaterialLocalizations.delegates],
    );
  }

  void _listenToLocale() {
    unawaited(_localeSubscription?.cancel());
    final locale = widget.locale;
    _locale = locale?.value;
    _localeSubscription = locale?.stream.listen(_showLocale);
  }

  void _showLocale(Locale? locale) {
    if (locale == _locale) return;
    setState(() => _locale = locale);
  }

  /// Asks a phone for the [FamilyRoot.phoneOrientation] of the app.
  void _turn() {
    final orientation = widget.phoneOrientation;
    if (orientation == null || PlatformFamily.current != PlatformFamily.mobile) return;
    unawaited(SystemChrome.setPreferredOrientations(orientation.deviceOrientations));
  }

  /// The pages in [FamilyRoot.theme], wrapped by [FamilyRoot.builder].
  Widget _themed(BuildContext context, Widget? child) => ThemeHost(
    theme: widget.theme ?? standardThemeOf(widget.family),
    child: Builder(builder: (context) => widget.builder?.call(context, child) ?? child ?? const SizedBox.shrink()),
  );
}
