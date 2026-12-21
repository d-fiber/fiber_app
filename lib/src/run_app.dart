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

import 'package:fiber_app/src/app/app_startup.dart';
import 'package:fiber_app/src/app/root/family_root.dart';
import 'package:flutter/widgets.dart' as flutter show runApp;
import 'package:flutter/widgets.dart' show WidgetsFlutterBinding;

/// Starts the app side, then shows [app], the `App`, `Desktop` or `Web`
/// root of the family the app is made for.
///
/// The services start first, in `main`: `FiberServices.initialize`, which
/// the build of the services package generates, makes sure the binding of
/// Flutter exists, since the plugins of the services need it, then opens
/// the database and the logs, and creates the services, one of which
/// starts the analytics. `main` awaits it, sets what it changes of the app
/// side, then hands [app] to `runApp`:
///
/// ```dart
/// Future<void> main() async {
///   await FiberServices.initialize();
///   NetworkImageCache.configure(ttl: const Duration(days: 7));
///   await runApp(App(router: router(), title: () => S.common.name, theme: const Theme(), strings: S.delegate));
/// }
/// ```
///
/// `runApp` then points `Format` and `Currency` to the locale of the
/// device, makes every router report its screens to the logs and the
/// analytics, the router of [app] included, starts `AnalytikaApp`, which
/// records everything it can on every screen once the services started
/// the analytics, and the cache of the images as `configure` set it, every
/// default otherwise. Only then does it show [app].
///
/// It turns no debug tool on: an app that wants the provider tab of the
/// DevTools to follow its providers calls `ProviderDebug.enable()` in
/// `main`, which does nothing in a release build.
///
/// Keep the services first: the first screen reads them, and the getters
/// of `Services` throw until they are started. Started late, nothing is
/// lost on the app side: what `AnalytikaApp` records and the logs write waits
/// in memory until they open, and an image asked first opens the database
/// itself, the same file the services open later.
///
/// `main` returns the future, so that an error of the start reaches the
/// error handlers of the platform, and the console in a debug build. The
/// app is then not shown, and what the start had done is undone, the last
/// part first: `AnalytikaApp` stops, the observers leave
/// `AppRouter.defaultObservers`, and the cache of the images is disposed,
/// keeping the options of `configure`. The language of `Format` and the
/// locale of `Currency` stay. The future fails with the error of the
/// start itself; an error while undoing goes to `FlutterError.reportError`
/// instead, and does not hide it. A later `runApp` starts over from a clean
/// state.
///
/// A test does not call it: `tester.pumpApp` of `testing.dart` starts
/// the app side on services the test started itself.
Future<void> runApp(FamilyRoot app) async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppStartup.start();
  flutter.runApp(app);
}
