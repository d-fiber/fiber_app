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

import 'package:fiber_app/src/widgets_app/fiber_platform.dart';
import 'package:fiber_app/src/widgets_app/fiber_platform_scope.dart';
import 'package:fiber_app/src/widgets_app/fiber_scroll_behavior.dart';
import 'package:fiber_app/src/widgets_app/keys/app_shortcuts.dart';
import 'package:fiber_app/src/widgets_app/keys/exit_app_action.dart';
import 'package:fiber_app/src/widgets_app/keys/exit_app_intent.dart';
import 'package:fiber_app/src/widgets_app/keys/navigate_back_action.dart';
import 'package:fiber_app/src/widgets_app/keys/navigate_back_intent.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show MaterialRectArcTween;
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

/// The root of a Fiber app: one widget that behaves like a native app on
/// each system, phone, computer or browser.
///
/// `MaterialApp` and `CupertinoApp` each bring the habits of one design,
/// whatever the device: a Material app scrolls like Android on an iPhone
/// unless told otherwise. This root brings none of their looks and adapts
/// everything else to the system it runs on, read once in
/// [FiberPlatform.current]:
///
/// - the lists scroll like the system's, see [FiberScrollBehavior];
/// - the keys are the system's: ⌘ on Apple, Ctrl elsewhere, and on a
///   computer the keys its apps use to go back and to close, see
///   `appShortcutsOf`;
/// - a hero flies on an arc on Android, as Material asks, and in a straight
///   line elsewhere;
/// - in a browser the page keeps the browser's own keys, its text selection,
///   its right click and its address bar, which the router follows;
/// - the texts are read in the direction of the language, from right to
///   left in Arabic or Hebrew, for every language Flutter knows.
///
/// The pages come from [routerConfig], the generated `AppRouter` of a Fiber
/// app or any other `RouterConfig`. The widgets below read the system with
/// [FiberPlatformScope.of].
///
/// ```dart
/// FiberWidgetsApp(
///   routerConfig: router,
///   title: 'Tasks',
///   supportedLocales: const <Locale>[Locale('en'), Locale('fr')],
/// );
/// ```
///
/// A test or a preview shows another system with [platform]:
///
/// ```dart
/// FiberWidgetsApp(routerConfig: router, platform: FiberPlatform.macos);
/// ```
final class FiberWidgetsApp extends StatefulWidget {
  /// The color Android shows behind the app in the list of recent apps,
  /// opaque blue unless given.
  static const Color defaultColor = Color(0xFF2196F3);

  /// The pages of the app and the address that leads to each of them.
  final RouterConfig<Object> routerConfig;

  /// The name of the app in the task switcher of the system, and of the tab
  /// in a browser.
  ///
  /// [onGenerateTitle] takes over when it is given.
  final String title;

  /// Builds the [title] in the language of the user, from a context that
  /// already reads the localizations.
  final GenerateAppTitle? onGenerateTitle;

  /// The color of the app in the task switcher of Android, see
  /// [defaultColor].
  final Color color;

  /// The language of the app; the language of the device among
  /// [supportedLocales] when null.
  final Locale? locale;

  /// The languages the app is written in, the first one when the device
  /// speaks none of them.
  final List<Locale> supportedLocales;

  /// The texts of the app and of its widgets in each language.
  ///
  /// The direction of the texts for every language Flutter knows is always
  /// added after them.
  final List<LocalizationsDelegate<Object?>> localizationsDelegates;

  /// Wraps every page, below the localizations and above the router's
  /// pages: a theme, a banner that shows the network is down.
  final TransitionBuilder? builder;

  /// Whether the "debug" banner shows in a debug build.
  final bool debugShowCheckedModeBanner;

  /// The name under which the system saves the state of the app when it
  /// stops it, to bring it back where the user left it; no saving when null.
  final String? restorationScopeId;

  /// The system the app behaves like; the one it runs on when null.
  ///
  /// For tests and previews. Widgets of Flutter that read the device on
  /// their own, the text fields for example, still follow the device: a test
  /// sets `debugDefaultTargetPlatformOverride` for them.
  final FiberPlatform? platform;

  /// The root of an app whose pages come from [routerConfig].
  const FiberWidgetsApp({
    super.key,
    required this.routerConfig,
    this.title = '',
    this.onGenerateTitle,
    this.color = defaultColor,
    this.locale,
    this.supportedLocales = const <Locale>[Locale('en', 'US')],
    this.localizationsDelegates = const <LocalizationsDelegate<Object?>>[],
    this.builder,
    this.debugShowCheckedModeBanner = true,
    this.restorationScopeId,
    this.platform,
  });

  @override
  State<FiberWidgetsApp> createState() => _FiberWidgetsAppState();
}

final class _FiberWidgetsAppState extends State<FiberWidgetsApp> {
  late FiberPlatform _platform = widget.platform ?? FiberPlatform.current;
  late HeroController _heroController = _heroControllerOf(_platform);

  @override
  void didUpdateWidget(FiberWidgetsApp oldWidget) {
    super.didUpdateWidget(oldWidget);
    final platform = widget.platform ?? FiberPlatform.current;
    if (platform != _platform) {
      _heroController.dispose();
      _platform = platform;
      _heroController = _heroControllerOf(platform);
    }
  }

  @override
  void dispose() {
    _heroController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FiberPlatformScope(
    platform: _platform,
    child: ScrollConfiguration(
      behavior: FiberScrollBehavior(_platform),
      child: HeroControllerScope(
        controller: _heroController,
        child: WidgetsApp.router(
          key: GlobalObjectKey(this),
          routerConfig: widget.routerConfig,
          title: widget.title,
          onGenerateTitle: widget.onGenerateTitle,
          color: widget.color,
          locale: widget.locale,
          supportedLocales: widget.supportedLocales,
          localizationsDelegates: <LocalizationsDelegate<Object?>>[
            ...widget.localizationsDelegates,
            GlobalWidgetsLocalizations.delegate,
          ],
          builder: widget.builder,
          debugShowCheckedModeBanner: widget.debugShowCheckedModeBanner,
          restorationScopeId: widget.restorationScopeId,
          shortcuts: appShortcutsOf(platform: _platform, isWeb: kIsWeb),
          actions: <Type, Action<Intent>>{
            ...WidgetsApp.defaultActions,
            ScrollIntent: Action<ScrollIntent>.overridable(
              context: context,
              defaultAction: ScrollAction(),
            ),
            NavigateBackIntent: NavigateBackAction(),
            ExitAppIntent: ExitAppAction(),
          },
        ),
      ),
    ),
  );

  static HeroController _heroControllerOf(FiberPlatform platform) =>
      switch (platform) {
        FiberPlatform.android => HeroController(
          createRectTween: (begin, end) =>
              MaterialRectArcTween(begin: begin, end: end),
        ),
        FiberPlatform.ios ||
        FiberPlatform.macos ||
        FiberPlatform.windows ||
        FiberPlatform.linux => HeroController(),
      };
}
