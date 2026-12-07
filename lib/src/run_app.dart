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

import 'package:fiber_app/src/app_startup.dart';
import 'package:fiber_app/src/fiber_app.dart';
import 'package:flutter/widgets.dart' as flutter show runApp;
import 'package:flutter/widgets.dart' show WidgetsFlutterBinding;
import 'package:meta/meta.dart' show internal;

/// Starts the app side of [app], then shows it.
///
/// The services start first, in `main`: `FiberServices.initialize`, which
/// the build of the services package generates, makes sure the binding of
/// Flutter exists, since the plugins of the services need it, then opens
/// the database, the logs and the analytics. `main` awaits it, then hands
/// [app] to `runApp`:
///
/// ```dart
/// Future<void> main() async {
///   await FiberServices.initialize();
///   await runApp(app());
/// }
/// ```
///
/// `runApp` then points `Format` and `Currency` to the locale of the
/// device, starts the capture of the analytics with the options of [app],
/// makes every router report its screens to the logs and the analytics,
/// starts the cache of the images, and enables `ProviderDebug` in a debug
/// build. Only then does it show [app], whose router is created on its
/// first build.
///
/// Keep the services first: the first screen reads them, and the getters
/// of `Services` throw until they are started. Started late, nothing is
/// lost on the app side: what the capture records and the logs write waits
/// in memory until they open, and an image asked first opens the database
/// itself, the same file the services open later.
///
/// `main` returns the future, so that an error of the start reaches the
/// error handlers of the platform, and the console in a debug build: the
/// app is not shown, and the parts of the app side already started are
/// stopped again.
///
/// A test does not call it: `tester.pumpFiberApp` of `testing.dart` starts
/// the app side on services the test started itself.
Future<void> runApp(FiberApp app) async {
  WidgetsFlutterBinding.ensureInitialized();
  await startFiberApp(app);
  flutter.runApp(app);
}

/// Starts the app side of [app], as [runApp] does.
@internal
Future<void> startFiberApp(FiberApp app) => AppStartup.start(
  enableProviderDebug: app.debug.enableProviderDebug,
  imageCache: app.imageCache,
  capture: app.capture,
);
