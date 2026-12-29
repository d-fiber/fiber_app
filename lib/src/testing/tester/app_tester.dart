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
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// Starts the root of an app, its `App`, `Desktop` or `Web`, in a widget
/// test, as `runApp` starts it in `main`.
extension AppTesterExtension on WidgetTester {
  /// The longest [_loadFonts] waits: a font the app ships loads in a few
  /// milliseconds.
  static const Duration _fontsTimeout = Duration(seconds: 2);

  /// Starts the app side of [app] as `runApp` does, then shows [app], and
  /// undoes the start at the end of the test.
  ///
  /// It is the only way a test starts and stops the app side. At the end
  /// of the test it stops `AnalytikaApp`, removes the observers of the
  /// routers, releases the cache of the images, and gives the cache its
  /// default options again, so that the next test starts from nothing. A
  /// test that sets them calls `NetworkImageCache.configure` before it.
  ///
  /// It waits for the fonts of Google Fonts the first frame asks for, such
  /// as the files of `FontFamily.inter` an app ships in
  /// `assets/google_fonts/`, so that no font lands after the end of the
  /// test. A test needs no import of `google_fonts` for it.
  ///
  /// It does not start the services: a test starts them itself, in memory
  /// with `FiberServicesTestBed`, or puts fakes in their place with
  /// `Services.register`. Start them before, so that the tear down of the
  /// app side runs before theirs, the reverse of the start.
  ///
  /// ```dart
  /// final bed = await tester.runAsync(
  ///   () => FiberServicesTestBed.start(
  ///     initialize: FiberServices.initialize,
  ///     dispose: () async => tester.runAsync(FiberServices.dispose),
  ///   ),
  /// );
  /// await tester.pumpApp(App(router: router(), title: () => S.common.name, strings: S.delegate));
  /// await tester.pumpAndSettle();
  /// ```
  Future<void> pumpApp(FamilyRoot app) async {
    await runAsync(AppStartup.start);
    addTearDown(() => runAsync(AppStartup.dispose));
    await pumpWidget(app);
    await runAsync(_loadFonts);
    await pump();
  }

  /// Waits for the fonts of Google Fonts the first frame asked for.
  ///
  /// A font the app ships in `assets/google_fonts/` loads on the real event
  /// loop, and the engine then tells the app the fonts changed, which lays
  /// the text out again: after the end of the test if nothing waits for it.
  /// A font that fails to load, such as one the test would fetch from the
  /// network, is no failure of the test: the app shows the font of the
  /// system in its place, as on a device with no network.
  ///
  /// The wait ends after [_fontsTimeout] at the latest: a font an earlier
  /// widget test asked for, outside `pumpApp`, stays pending for good once
  /// that test has ended, and Google Fonts keeps it in the fonts it waits
  /// for.
  static Future<void> _loadFonts() =>
      GoogleFonts.pendingFonts().then<void>((_) {}, onError: (Object _) {}).timeout(_fontsTimeout, onTimeout: () {});
}
