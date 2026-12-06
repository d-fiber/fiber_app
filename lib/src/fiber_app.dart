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

import 'package:fiber_analytika/analytika.dart';
import 'package:fiber_analytika_capture/analytika_capture.dart';
import 'package:fiber_app/src/describe_navigator_screen.dart';
import 'package:fiber_app/src/fiber_setup_error.dart';
import 'package:fiber_format/format.dart';
import 'package:fiber_logan/logan.dart' show Logan, LoganNavigatorObserver;
import 'package:fiber_navigator/navigator.dart';
import 'package:fiber_network_image/network_image.dart';
import 'package:fiber_observable/observable.dart';
import 'package:fiber_provider/provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The start of the app side of a Fiber app, awaited in `main` after its
/// services and before `runApp`.
///
/// It points `Format` and `Currency` to the locale of the device until the
/// `S.delegate` of strings gives them the language of the app, starts the
/// capture of the analytics, and makes every `AppRouter` tell the logs and
/// the analytics which screen is shown. Without it, each app would wire
/// its router and the capture by hand, and forgetting it would lose the
/// screen of every log entry and every tap.
///
/// Place one `AnalytikaRoot` at the top of the app, so that the sections,
/// the scroll and the errors of each screen are followed too:
///
/// ```dart
/// Future<void> main() async {
///   await FiberServices.initialize();
///   await FiberApp.initialize();
///   runApp(const AnalytikaRoot(child: App()));
/// }
/// ```
///
/// A `MaterialApp` built without an `AppRouter` gives the observers itself:
///
/// ```dart
/// MaterialApp(
///   navigatorObservers: [LoganNavigatorObserver(), AnalytikaNavigatorObserver()],
/// );
/// ```
// The app starts once, from main, so its members are static.
// ignore: avoid_classes_with_only_static_members
abstract final class FiberApp {
  static Future<void>? _initializing;
  static final ObservableBoolean _isInitialized = ObservableBoolean();
  static bool _enabledProviderDebug = false;

  /// Whether a test tells [initialize] that the services are started,
  /// `null` for the real check.
  ///
  /// A test that runs the app on fakes registered with `Services.register`,
  /// without starting the services, sets it to `true` and gives the real
  /// check back with `null`:
  ///
  /// ```dart
  /// FiberApp.debugServicesInitialized = true;
  /// addTearDown(() => FiberApp.debugServicesInitialized = null);
  /// await FiberApp.initialize();
  /// ```
  @visibleForTesting
  static bool? debugServicesInitialized;

  /// Whether [initialize] completed and [dispose] was not called since, now
  /// and as it changes; a failed [initialize] leaves it `false`.
  ///
  /// ```dart
  /// FiberApp.isInitialized.value;               // false
  /// await FiberApp.initialize();
  /// FiberApp.isInitialized.value;               // true
  /// FiberApp.isInitialized.stream.listen(show); // true, then false
  /// ```
  static final Observable<bool> isInitialized = _isInitialized.asObservable();

  static bool get _servicesInitialized =>
      debugServicesInitialized ??
      (Logan.isInitialized.value && Analytika.isInitialized.value);

  /// Makes the app ready for its first frame.
  ///
  /// - Throws a [FiberServicesNotInitializedError] when
  ///   `FiberServices.initialize()` did not run first.
  /// - Makes `Format` write in the language of the device, and
  ///   `Currency.current` give the currency of the region of the device,
  ///   else of the country of that language, until the `S.delegate` of
  ///   strings gives both the language the app resolves. When the delegate
  ///   loaded first, as in a test that pumps the app before, or when the app
  ///   called `Format.useLanguage` itself, both stay as they are.
  /// - Starts the capture of the analytics with `AnalytikaCapture.start`:
  ///   the parts in [capture], every part by default, finding the rage
  ///   taps as [rageTaps] says. `AnalytikaCapture` stops and starts them
  ///   again later, all at once or one by one.
  /// - Makes every `AppRouter` created afterwards report its screens to the
  ///   logs and the analytics, named by [describeNavigatorScreen].
  /// - starts `NetworkImageCache` with [imageCache], whose entries join the
  ///   table of media in the database `FiberServices.initialize()` opened
  ///   the first time an image is asked, so that `NetworkImageView` and
  ///   `CachedImageProvider` work with nothing more to start;
  /// - Enables `ProviderDebug` in a debug build when [enableProviderDebug] is
  ///   `true`.
  ///
  /// Calling it again returns the future of the first call and ignores the
  /// new arguments. When it throws, a later call starts over.
  ///
  /// Throws the `NetworkImageException` of code `invalidOptions` of
  /// `NetworkImageCache.initialize` when an option of [imageCache] cannot
  /// be used.
  ///
  /// ```dart
  /// await FiberApp.initialize(
  ///   imageCache: const NetworkImageCacheOptions(ttl: Duration(days: 7)),
  ///   rageTaps: const RageTapOptions(taps: 4),
  /// );
  /// ```
  static Future<void> initialize({
    bool enableProviderDebug = true,
    NetworkImageCacheOptions imageCache = const NetworkImageCacheOptions(),
    Set<CapturePart> capture = CapturePart.every,
    RageTapOptions rageTaps = const RageTapOptions(),
  }) => _initializing ??=
      _initialize(
        enableProviderDebug: enableProviderDebug,
        imageCache: imageCache,
        capture: capture,
        rageTaps: rageTaps,
      ).catchError((Object error, StackTrace stackTrace) {
        _initializing = null;
        Error.throwWithStackTrace(error, stackTrace);
      });

  /// Undoes [initialize], before `FiberServices.dispose()` at the end of a
  /// test or of the app.
  ///
  /// It stops the capture of the analytics, removes the two observers from
  /// `AppRouter.defaultObservers` and the describer of the screens,
  /// disables `ProviderDebug` when [initialize]
  /// enabled it, and disposes `NetworkImageCache`, which releases its lease
  /// of the database before `FiberServices.dispose()` closes it. The
  /// language of `Format` and the locale of `Currency` stay. Does nothing
  /// before [initialize].
  ///
  /// ```dart
  /// addTearDown(FiberApp.dispose);
  /// ```
  static Future<void> dispose() async {
    final initializing = _initializing;
    if (initializing == null) return;
    _initializing = null;
    if (!_isInitialized.value) {
      try {
        await initializing;
      } on Object {
        return;
      }
    }
    _isInitialized.setFalse();
    AnalytikaCapture.stop();
    AppRouter.defaultObservers
      ..remove(LoganNavigatorObserver.new)
      ..remove(AnalytikaNavigatorObserver.new);
    if (AnalytikaCapture.describer == describeNavigatorScreen) {
      AnalytikaCapture.describer = null;
    }
    _disableProviderDebug();
    await NetworkImageCache.dispose();
  }

  static Future<void> _initialize({
    required bool enableProviderDebug,
    required NetworkImageCacheOptions imageCache,
    required Set<CapturePart> capture,
    required RageTapOptions rageTaps,
  }) async {
    if (!_servicesInitialized) {
      throw FiberServicesNotInitializedError();
    }
    NetworkImageCache.initialize(imageCache);
    _followDeviceLocale(WidgetsFlutterBinding.ensureInitialized());
    AppRouter.defaultObservers
      ..add(LoganNavigatorObserver.new)
      ..add(AnalytikaNavigatorObserver.new);
    AnalytikaCapture.describer = describeNavigatorScreen;
    AnalytikaCapture.start(parts: capture, rageTaps: rageTaps);
    if (kDebugMode && enableProviderDebug) {
      ProviderDebug.enable();
      _enabledProviderDebug = true;
    }
    _isInitialized.setTrue();
  }

  /// Points `Format` and `Currency` to the locale of the device, unless the
  /// strings delegate or the app already gave `Format` its language.
  static void _followDeviceLocale(WidgetsBinding binding) {
    if (Format.isLanguageSet) return;
    String deviceLanguage() =>
        binding.platformDispatcher.locale.toLanguageTag();
    Format.useLanguage(deviceLanguage);
    Currency.useLocale(
      region: () => binding.platformDispatcher.locale.countryCode,
      language: deviceLanguage,
    );
  }

  static void _disableProviderDebug() {
    if (!_enabledProviderDebug) return;
    _enabledProviderDebug = false;
    ProviderDebug.disable();
  }
}
