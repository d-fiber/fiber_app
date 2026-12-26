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

import 'package:fiber_app/src/navigation/router/app_router.dart';
import 'package:fiber_app/src/navigation/router/platform/navigator_observer_factory.dart';
import 'package:fiber_app/src/values/design/icon/icon_fonts.dart';
import 'package:fiber_app/src/values/format/format.dart';
import 'package:fiber_app/src/values/money/currency/currency.g.dart';
import 'package:fiber_app_analytika/fiber_app_analytika.dart';
import 'package:fiber_app_network_media/fiber_app_network_media.dart';
import 'package:fiber_log/fiber_log.dart' show LogNavigatorObserver;
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// One step of [AppStartup.start], with what undoes it.
///
/// A start that fails stops the steps that already ran, the last one
/// first, so a step only has to undo itself:
///
/// ```dart
/// const AppStartupStep(
///   name: 'the image cache',
///   start: NetworkImageCache.initialize,
///   stop: NetworkImageCache.dispose,
/// );
/// ```
@internal
final class AppStartupStep {
  /// Creates a step called [name], run by [start] and undone by [stop].
  const AppStartupStep({required this.name, required this.start, required this.stop});

  /// What the step starts, as a report of an error of [stop] names it.
  final String name;

  /// Starts the step. Throws when it cannot.
  final void Function() start;

  /// Undoes [start].
  final Future<void> Function() stop;
}

/// The start of the app side, which `runApp` runs, and its undoing, which
/// `tester.pumpApp` runs at the end of a test.
///
/// It stands apart from the widget so that `runApp` and the test kit
/// share one state without importing each other.
@internal
// The app starts once, from main, so its members are static.
// ignore: avoid_classes_with_only_static_members
abstract final class AppStartup {
  /// The observers that report every screen to the logs and the
  /// analytics, added by [start] and removed by [dispose].
  static final List<NavigatorObserverFactory> _screenObservers = <NavigatorObserverFactory>[
    LogNavigatorObserver.new,
    AnalytikaNavigatorObserver.new,
  ];

  /// The steps of [start], in their order.
  ///
  /// A test inserts a step that throws to check what a failed start
  /// undoes, and removes it at its end.
  @visibleForTesting
  static final List<AppStartupStep> steps = <AppStartupStep>[
    const AppStartupStep(name: 'the image cache', start: NetworkImageCache.initialize, stop: NetworkImageCache.dispose),
    const AppStartupStep(name: 'the locale of the device', start: _followDeviceLocale, stop: _keepLocale),
    const AppStartupStep(
      name: 'the observers of the screens',
      start: _addScreenObservers,
      stop: _removeScreenObservers,
    ),
    const AppStartupStep(name: 'AnalytikaApp', start: AnalytikaApp.start, stop: _stopAnalytika),
    const AppStartupStep(
      name: 'the licences of the icon fonts',
      start: IconFonts.registerLicenses,
      stop: _keepLicenses,
    ),
  ];

  static Future<void>? _starting;

  /// The steps the last start ran, empty until it ended well.
  static List<AppStartupStep> _started = const <AppStartupStep>[];

  /// Makes the app ready for its first frame.
  ///
  /// - Starts `NetworkImageCache` with the options of
  ///   `NetworkImageCache.configure`, the defaults otherwise.
  /// - Makes `Format` write in the language of the device, and
  ///   `Currency.current` give the currency of its region, until the
  ///   `S.delegate` of strings gives both the language of the app. The
  ///   delegate loads with the first frame of the root of the app, which is always
  ///   built after this start, so the language of the app always comes last.
  /// - Makes every `AppRouter` report its screens to the logs and the
  ///   analytics, the ones created before included, since a router reads
  ///   its observers when it first shows.
  /// - Starts `AnalytikaApp`, which records everything it can on every
  ///   screen, and writes nothing until the services started the
  ///   analytics.
  /// - Adds the licences of the Yaru and Lucide icon fonts to the licence
  ///   page of the app.
  ///
  /// Calling it again returns the future of the first call.
  ///
  /// When a step throws, the steps that ran before it are undone, the last
  /// one first: `AnalytikaApp` stops, the observers leave
  /// `AppRouter.defaultObservers`, and `NetworkImageCache` is disposed,
  /// keeping the options of `configure` for the next start. The language
  /// of `Format` and the locale of `Currency` stay. The future then fails
  /// with the error of the step, and a later call starts over from a clean
  /// state. An error while undoing goes to `FlutterError.reportError`, so
  /// that it does not hide the first one, and the steps before it are
  /// undone all the same.
  static Future<void> start() => _starting ??= _start().catchError((Object error, StackTrace stackTrace) {
    _starting = null;
    Error.throwWithStackTrace(error, stackTrace);
  });

  /// Undoes [start]: stops `AnalytikaApp`, removes the observers of the
  /// logs and the analytics from `AppRouter.defaultObservers`, disposes
  /// `NetworkImageCache`, and gives the cache its default options again,
  /// so that a test that configured it leaves nothing to the next one.
  /// The language of `Format` and the locale of `Currency` stay. Does
  /// nothing before [start], nor after a start that failed, which undid
  /// itself.
  static Future<void> dispose() async {
    final starting = _starting;
    if (starting == null) return;
    _starting = null;
    if (_started.isEmpty) {
      try {
        await starting;
      } on Object {
        return;
      }
    }
    final started = _started;
    _started = const <AppStartupStep>[];
    for (final step in started.reversed) {
      await step.stop();
    }
    NetworkImageCache.configure();
  }

  static Future<void> _start() async {
    WidgetsFlutterBinding.ensureInitialized();
    final started = <AppStartupStep>[];
    try {
      for (final step in List<AppStartupStep>.of(steps)) {
        step.start();
        started.add(step);
      }
    } on Object catch (error, stackTrace) {
      await _undo(started);
      Error.throwWithStackTrace(error, stackTrace);
    }
    _started = started;
  }

  /// Stops [started], the last step first, after a step of [start] threw.
  ///
  /// The error of the start is the one the caller must see, so an error
  /// of a stop is reported instead of thrown, and the steps before it are
  /// stopped all the same.
  static Future<void> _undo(List<AppStartupStep> started) async {
    for (final step in started.reversed) {
      try {
        await step.stop();
      } on Object catch (error, stackTrace) {
        FlutterError.reportError(
          FlutterErrorDetails(
            exception: error,
            stack: stackTrace,
            library: 'fiber_app',
            context: ErrorDescription('while stopping ${step.name} after the app failed to start'),
          ),
        );
      }
    }
  }

  /// Keeps the licences of the icon fonts: the licence page offers no way
  /// to take one away, and [IconFonts.registerLicenses] adds them once
  /// whatever the number of starts.
  static Future<void> _keepLicenses() async {}

  /// Points `Format` and `Currency` to the locale of the device.
  ///
  /// It needs no check of what came before: [start] runs once until
  /// [dispose], before the first frame, and the strings delegate gives the
  /// language of the app again each time the root of the app builds its first
  /// frame, so it always replaces this one.
  static void _followDeviceLocale() {
    final binding = WidgetsBinding.instance;
    String deviceLanguage() => binding.platformDispatcher.locale.toLanguageTag();
    Format.set(deviceLanguage);
    Currency.useLocale(region: () => binding.platformDispatcher.locale.countryCode, language: deviceLanguage);
  }

  /// Leaves the language of `Format` and the locale of `Currency` as they
  /// are: there is none to go back to, and the strings delegate replaces
  /// them with the first frame of the root of the app.
  static Future<void> _keepLocale() async {}

  static void _addScreenObservers() => _screenObservers.forEach(AppRouter.defaultObservers.add);

  static Future<void> _removeScreenObservers() async => _screenObservers.forEach(AppRouter.defaultObservers.remove);

  static Future<void> _stopAnalytika() async => AnalytikaApp.stop();
}
