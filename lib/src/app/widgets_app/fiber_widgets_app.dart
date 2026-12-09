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

import 'package:fiber_app/src/app/platform/fiber_platform.dart';
import 'package:fiber_app/src/app/platform/fiber_platform_scope.dart';
import 'package:fiber_app/src/app/shortcuts/actions/exit_app_action.dart';
import 'package:fiber_app/src/app/shortcuts/actions/navigate_back_action.dart';
import 'package:fiber_app/src/app/shortcuts/app_shortcuts.dart';
import 'package:fiber_app/src/app/shortcuts/intents/exit_app_intent.dart';
import 'package:fiber_app/src/app/shortcuts/intents/navigate_back_intent.dart';
import 'package:fiber_app/src/app/widgets_app/fiber_localization.dart';
import 'package:fiber_app/src/app/widgets_app/fiber_scroll_behavior.dart';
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
///   left in Arabic or Hebrew, for every language Flutter knows;
/// - the language follows the one of the device when the app is written in
///   it, as [FiberLocalization.resolve] picks it, again each time the
///   device changes it and when the app comes back to the screen.
///
/// The pages come from [routerConfig], the generated `AppRouter` of a Fiber
/// app or any other `RouterConfig`. The widgets below read the system with
/// [FiberPlatformScope.of].
///
/// ```dart
/// FiberWidgetsApp(
///   routerConfig: router,
///   title: () => S.common.tasks,
///   localization: const FiberLocalization(
///     supportedLocales: <Locale>[Locale('en'), Locale('fr')],
///   ),
/// );
/// ```
///
/// It shows no "debug" banner, and saves no state for the system to bring
/// back. A test or a preview shows another system by setting
/// `debugDefaultTargetPlatformOverride`, which the widgets of Flutter
/// follow too, and resets it at the end:
///
/// ```dart
/// debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
/// addTearDown(() => debugDefaultTargetPlatformOverride = null);
/// await tester.pumpWidget(FiberWidgetsApp(routerConfig: router, title: title));
/// ```
final class FiberWidgetsApp extends StatefulWidget {
  /// The color Android shows behind the app in the list of recent apps:
  /// opaque blue.
  static const Color _color = Color(0xFF2196F3);

  /// The pages of the app and the address that leads to each of them.
  final RouterConfig<Object> routerConfig;

  /// The name of the app in the task switcher of the system, and in the
  /// tab of a browser, called again each time the language changes.
  final String Function() title;

  /// The languages of the app and their texts.
  ///
  /// The direction of the texts for every language Flutter knows is always
  /// added after its delegates.
  final FiberLocalization localization;

  /// Wraps every page, below the localizations and above the router's
  /// pages: a theme, a banner that shows the network is down.
  final TransitionBuilder? builder;

  /// The root of an app whose pages come from [routerConfig], named by
  /// [title].
  const FiberWidgetsApp({
    super.key,
    required this.routerConfig,
    required this.title,
    this.localization = const FiberLocalization(),
    this.builder,
  });

  @override
  State<FiberWidgetsApp> createState() => _FiberWidgetsAppState();
}

final class _FiberWidgetsAppState extends State<FiberWidgetsApp> with WidgetsBindingObserver {
  FiberPlatform _platform = FiberPlatform.current;
  late HeroController _heroController = _heroControllerOf(_platform);

  /// The languages of the device, its favorite first, as last read.
  List<Locale> _deviceLocales = WidgetsBinding.instance.platformDispatcher.locales;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeLocales(List<Locale>? locales) => _followDevice(locales ?? const <Locale>[]);

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _followDevice(WidgetsBinding.instance.platformDispatcher.locales);
  }

  @override
  void didUpdateWidget(FiberWidgetsApp oldWidget) {
    super.didUpdateWidget(oldWidget);
    final platform = FiberPlatform.current;
    if (platform != _platform) {
      _heroController.dispose();
      _platform = platform;
      _heroController = _heroControllerOf(platform);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _heroController.dispose();
    super.dispose();
  }

  /// Shows the language of the device again when it changed: when the
  /// system says so, and when the app comes back, in case the change was
  /// missed while it was hidden.
  void _followDevice(List<Locale> locales) {
    if (listEquals(locales, _deviceLocales)) return;
    setState(() => _deviceLocales = locales);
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
          onGenerateTitle: (_) => widget.title(),
          color: FiberWidgetsApp._color,
          locale: widget.localization.resolve(_deviceLocales),
          supportedLocales: widget.localization.supportedLocales,
          localizationsDelegates: <LocalizationsDelegate<Object?>>[
            ...widget.localization.delegates,
            GlobalWidgetsLocalizations.delegate,
          ],
          builder: widget.builder,
          debugShowCheckedModeBanner: false,
          shortcuts: appShortcutsOf(platform: _platform, isWeb: kIsWeb),
          actions: <Type, Action<Intent>>{
            ...WidgetsApp.defaultActions,
            ScrollIntent: Action<ScrollIntent>.overridable(context: context, defaultAction: ScrollAction()),
            NavigateBackIntent: NavigateBackAction(),
            ExitAppIntent: ExitAppAction(),
          },
        ),
      ),
    ),
  );

  static HeroController _heroControllerOf(FiberPlatform platform) => switch (platform) {
    FiberPlatform.android => HeroController(
      createRectTween: (begin, end) => MaterialRectArcTween(begin: begin, end: end),
    ),
    FiberPlatform.ios || FiberPlatform.macos || FiberPlatform.windows || FiberPlatform.linux => HeroController(),
  };
}
