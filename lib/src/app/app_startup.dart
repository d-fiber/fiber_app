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

import 'package:fiber_app/src/analytics/analytika_capture.dart';
import 'package:fiber_app/src/analytics/screen/navigation/analytika_navigator_observer.dart';
import 'package:fiber_app/src/navigation/router/app_router.dart';
import 'package:fiber_app/src/ui/network_image/cache/network_image_cache.dart';
import 'package:fiber_app/src/values/format/format.dart';
import 'package:fiber_app/src/values/money/currency/currency.g.dart';
import 'package:fiber_logan/logan.dart' show LoganNavigatorObserver;
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The start of the app side, which `runApp` runs, and its undoing, which
/// `tester.pumpFiberApp` runs at the end of a test.
///
/// It stands apart from the widget so that `runApp` and the test kit
/// share one state without importing each other.
@internal
// The app starts once, from main, so its members are static.
// ignore: avoid_classes_with_only_static_members
abstract final class AppStartup {
  static Future<void>? _starting;
  static bool _isStarted = false;

  /// Makes the app ready for its first frame.
  ///
  /// - Makes `Format` write in the language of the device, and
  ///   `Currency.current` give the currency of its region, until the
  ///   `S.delegate` of strings gives both the language of the app. The
  ///   delegate loads with the first frame of a `FiberApp`, which is always
  ///   built after this start, so the language of the app always comes last.
  /// - Makes every `AppRouter` report its screens to the logs and the
  ///   analytics, the ones created before included, since a router reads
  ///   its observers when it first shows.
  /// - Starts the capture as `AnalytikaCapture.configure` set it, every
  ///   part by default.
  /// - Starts `NetworkImageCache` with the options of
  ///   `NetworkImageCache.configure`, the defaults otherwise.
  ///
  /// Calling it again returns the future of the first call. When it
  /// throws, a later call starts over.
  static Future<void> start() =>
      _starting ??= _start().catchError((Object error, StackTrace stackTrace) {
        _starting = null;
        Error.throwWithStackTrace(error, stackTrace);
      });

  /// Undoes [start]: stops the capture, removes the observers of the logs
  /// and the analytics from `AppRouter.defaultObservers`, disposes
  /// `NetworkImageCache`, and gives the capture and the cache their
  /// default options again, so that a test that configured them leaves
  /// nothing to the next one. The language of `Format` and the locale of
  /// `Currency` stay. Does nothing before [start].
  static Future<void> dispose() async {
    final starting = _starting;
    if (starting == null) return;
    _starting = null;
    if (!_isStarted) {
      try {
        await starting;
      } on Object {
        return;
      }
    }
    _isStarted = false;
    AnalytikaCapture.stop();
    AnalytikaCapture.configure();
    AppRouter.defaultObservers
      ..remove(LoganNavigatorObserver.new)
      ..remove(AnalytikaNavigatorObserver.new);
    await NetworkImageCache.dispose();
    NetworkImageCache.configure();
  }

  static Future<void> _start() async {
    NetworkImageCache.initialize();
    _followDeviceLocale(WidgetsFlutterBinding.ensureInitialized());
    AppRouter.defaultObservers
      ..add(LoganNavigatorObserver.new)
      ..add(AnalytikaNavigatorObserver.new);
    AnalytikaCapture.start();
    _isStarted = true;
  }

  /// Points `Format` and `Currency` to the locale of the device.
  ///
  /// It needs no check of what came before: [start] runs once until
  /// [dispose], before the first frame, and the strings delegate gives the
  /// language of the app again each time a `FiberApp` builds its first
  /// frame, so it always replaces this one.
  static void _followDeviceLocale(WidgetsBinding binding) {
    String deviceLanguage() =>
        binding.platformDispatcher.locale.toLanguageTag();
    Format.set(deviceLanguage);
    Currency.useLocale(
      region: () => binding.platformDispatcher.locale.countryCode,
      language: deviceLanguage,
    );
  }
}
