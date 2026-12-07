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

import 'package:fiber_analytika/analytika.dart' show SectionOptions;
import 'package:fiber_analytika_d/analytika_d.dart' show ScreenParameterName;
import 'package:fiber_app/src/analytika/capture/capture_part.dart';
import 'package:fiber_app/src/analytika/capture/capture_part_control.dart';
import 'package:fiber_app/src/analytika/capture/capture_runner.dart';
import 'package:fiber_app/src/analytika/capture_state.dart';
import 'package:fiber_app/src/analytika/errors/analytika_capture_exception.dart';
import 'package:fiber_app/src/analytika/options/rage_tap_options.dart';
import 'package:fiber_app/src/analytika/screen/navigation/screen_describer.dart';
import 'package:fiber_observable/observable.dart';
import 'package:flutter/foundation.dart';

/// The capture of the interactions of the whole app: what the user does
/// on the screens, turned into the rows `Analytika` keeps.
///
/// `Analytika.initialize()` opens the analytics but captures nothing on
/// its own, since a services package never sees the screens. The capture
/// lives here, on the app side: [start] begins it, [stop] ends it, and
/// each part, such as [taps] or [screens], starts and stops on its own.
/// The `runApp` of fiber_app starts it, and the `tester.pumpFiberApp` of a
/// test stops it at the end of the test, so a Fiber app only uses it to
/// change what it records with [configure], in `main`, to pause the
/// capture for a while, as on a screen it deems sensitive, or to read what
/// runs. An app without `FiberApp` starts it itself:
///
/// ```dart
/// Future<void> main() async {
///   await Analytika.initialize(device: myDevice);
///   AnalytikaCapture.configure(rageTaps: const RageTapOptions(taps: 4));
///   AnalytikaCapture.start();
///   runApp(const AnalytikaRoot(child: App()));
/// }
///
/// @override
/// void initState() {
///   super.initState();
///   AnalytikaCapture.stop();
/// }
///
/// AnalytikaCapture.scrolls.stop();
/// AnalytikaCapture.taps.isRunning.stream.listen(print);
/// ```
///
/// What the capture records: taps, long presses, double taps, rage taps,
/// dead taps, the time spent in text fields, how far each screen
/// scrolled, the visits of screens and the frames drawn during each. It
/// only observes the pointers, so the app behaves the same.
///
/// A tap is named after the nearest `Tracked` above the widget hit, else
/// the value of a `ValueKey`, else a `Semantics` label, else the type of
/// the widget. Its position is kept relative to its view, from 0 to 1 on
/// each axis, never in pixels. A tap counts as dead when nothing above the
/// widget hit reacts to a tap: no `GestureDetector`, `InkWell`, button,
/// text field or slider. What is typed in a text field is never read: only
/// the time it kept the focus. The scroll is the one of the vertical list
/// the user last touched or scrolled with a wheel.
///
/// A short tap on a widget that only reacts to a long press is a dead tap.
/// A press that stops a list still scrolling is not a tap, since the row
/// under it never sees it, and a tap where the app draws nothing, as before
/// its first frame, is not recorded.
///
/// Stopping a part never deletes what it recorded. Whatever runs, nothing
/// is recorded while the consent is not granted.
// The app has one capture, so its members are static.
// ignore: avoid_classes_with_only_static_members
abstract final class AnalytikaCapture {
  static final Observable<bool> _isRunning = ComputedObservable(
    read: () => CaptureState.parts.isNotEmpty,
    changes: () => CaptureState.parts.stream,
  );
  static final Observable<Set<CapturePart>> _running = ComputedObservable(
    read: () => CaptureState.parts.value,
    changes: () => CaptureState.parts.stream,
    same: setEquals,
  );

  /// The taps, long presses, double taps and dead taps.
  static CapturePartControl get taps => part(CapturePart.taps);

  /// The bursts of rage taps, found from the pointers even while [taps] is
  /// stopped.
  static CapturePartControl get rageTaps => part(CapturePart.rageTaps);

  /// The time each text field kept the focus.
  static CapturePartControl get fields => part(CapturePart.fields);

  /// How far each screen scrolled.
  static CapturePartControl get scrolls => part(CapturePart.scrolls);

  /// The visits of screens, and the dialogs and sheets over them.
  static CapturePartControl get screens => part(CapturePart.screens);

  /// The frames drawn during each visit.
  static CapturePartControl get frames => part(CapturePart.frames);

  /// The part [part] of the capture.
  static CapturePartControl part(CapturePart part) =>
      CapturePartControl.internal(part);

  /// Whether at least one part of the capture runs.
  ///
  /// It can be read before `Analytika.initialize()`, and its stream keeps
  /// going after `Analytika.dispose()`.
  static Observable<bool> get isRunning => _isRunning;

  /// The parts of the capture that run, readable at any time as [isRunning]
  /// is.
  static Observable<Set<CapturePart>> get running => _running;

  /// What tells the capture the screen each route shows, `null` to name
  /// the screens by `RouteSettings.name`.
  ///
  /// Without one, a route of an `AppRouter` is named by its location, such
  /// as `/store/12`, so that `/store/12` and `/store/40` count as two
  /// screens. A describer that reads the pattern of the route counts them
  /// as one, `/store/:storeId`, with the store as a parameter. The screens
  /// shown from then on use it.
  static ScreenDescriber? get describer => CaptureState.describer;

  static set describer(ScreenDescriber? describer) =>
      CaptureState.describer = describer;

  /// Sets what the capture records, before it starts.
  ///
  /// Call it in `main`, before the `runApp` of fiber_app, or before
  /// [start] without Fiber. Each value left out takes its default, so a
  /// capture never configured records everything:
  ///
  /// - [parts], the parts [start] starts: every part by default;
  /// - [rageTaps], when a burst of taps counts as rage taps;
  /// - [ignoreParameters], the parameters of screens never recorded, such
  ///   as the id of a person: none by default, a value that holds an `@`
  ///   being left out anyway;
  /// - [sections], when a section of a screen counts as seen, and how
  ///   often the `AnalytikaRoot` measures the screen.
  ///
  /// ```dart
  /// Future<void> main() async {
  ///   await FiberServices.initialize();
  ///   AnalytikaCapture.configure(
  ///     parts: [CapturePart.screens, CapturePart.taps],
  ///     rageTaps: const RageTapOptions(taps: 5),
  ///     ignoreParameters: [const ScreenParameterName('userId')],
  ///   );
  ///   await runApp(app());
  /// }
  /// ```
  ///
  /// The values apply to every later start, until the next call.
  ///
  /// Throws an `AnalytikaCaptureException` of code `alreadyRunning` while
  /// a part of the capture runs: values given then would reach some parts
  /// and not others, so the mistake shows at once. After [stop], the
  /// values apply to the next start.
  static void configure({
    List<CapturePart> parts = CapturePart.values,
    RageTapOptions rageTaps = const RageTapOptions(),
    List<ScreenParameterName> ignoreParameters = const [],
    SectionOptions sections = const SectionOptions(),
  }) {
    if (CaptureState.parts.isNotEmpty) {
      throw const AnalytikaCaptureException.alreadyRunning();
    }
    CaptureState.configuredParts = Set.unmodifiable(parts);
    CaptureState.rageTaps = rageTaps;
    CaptureState.ignoredParameters = Set.unmodifiable(ignoreParameters);
    CaptureState.sectionOptions = sections;
  }

  /// Starts [parts] of the capture, the stopped ones included: the parts
  /// of [configure] when it is left out, every part by default. The rage
  /// taps are found as [configure] says.
  ///
  /// It can start before `Analytika.initialize()`: what it captures before
  /// the database is open is kept in memory, up to `Analytika.pendingLimit`
  /// interactions, and written once it is, when the consent is granted.
  ///
  /// ```dart
  /// AnalytikaCapture.start(parts: {CapturePart.screens, CapturePart.frames});
  /// ```
  static void start({Set<CapturePart>? parts}) => CaptureRunner.start(
    parts: parts ?? CaptureState.configuredParts,
    rageTaps: CaptureState.rageTaps,
  );

  /// Stops every part of the capture, writing the text field that has the
  /// focus, until [start] or the start of a part. Does nothing when no
  /// part runs.
  ///
  /// The `tester.pumpFiberApp` of fiber_app calls it at the end of a test;
  /// an app without `FiberApp` calls it before `Analytika.dispose()`, so
  /// that a tap made in between is not kept for the next
  /// `Analytika.initialize()`.
  static void stop() => CaptureRunner.stop(CapturePart.every);
}
