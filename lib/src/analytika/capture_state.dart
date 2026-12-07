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
import 'package:fiber_analytika/recording.dart';
import 'package:fiber_app/src/analytika/capture/capture_part.dart';
import 'package:fiber_app/src/analytika/options/rage_tap_options.dart';
import 'package:fiber_app/src/analytika/screen/navigation/screen_describer.dart';
import 'package:fiber_app/src/analytika/screen/section/scan_requests.dart';
import 'package:fiber_observable/observable.dart';
import 'package:meta/meta.dart';

/// What the capture holds while the app runs: the parts that run, the
/// rule of the rage taps and of the sections, how the screens are named,
/// and what asks the `AnalytikaRoot` for a new measure.
///
/// `AnalytikaCapture` changes it; the observer, the widgets and the
/// capture read it, so that none of them imports `AnalytikaCapture` back.
/// What they see goes to `AnalytikaRecording`, which writes it.
@internal
// The app has one capture, so its members are static.
// ignore: avoid_classes_with_only_static_members
abstract final class CaptureState {
  /// The parts of the capture that run, which `AnalytikaCapture` hands
  /// out.
  static final ObservableSet<CapturePart> parts = ObservableSet();

  /// The parts `AnalytikaCapture.start()` starts when told none, as
  /// `AnalytikaCapture.configure` set them.
  static Set<CapturePart> configuredParts = CapturePart.every;

  /// The rule of the rage taps, as `AnalytikaCapture.configure` set it.
  static RageTapOptions rageTaps = const RageTapOptions();

  /// What tells the screen of a route from its settings, as
  /// `AnalytikaCapture.describer` set it.
  static ScreenDescriber? describer;

  /// The parameters of screens never recorded, as
  /// `AnalytikaCapture.configure` set them.
  static Set<ScreenParameterName> ignoredParameters = const {};

  /// The rule of the sections, as `AnalytikaCapture.configure` set it.
  static SectionOptions sectionOptions = const SectionOptions();

  /// What asks the `AnalytikaRoot` in the tree for a new measure.
  static final ScanRequests scans = ScanRequests();

  /// Whether [part] of the capture runs.
  static bool captures(CapturePart part) => parts.value.contains(part);

  /// Ends the visit on top as [exit] and starts the visit of [screen], as
  /// an `AnalytikaNavigatorObserver` saw it, and asks for a measure of the
  /// new screen.
  static void showScreen({
    required ShownScreen? screen,
    required ScreenExit exit,
    required ScreenArrival arrival,
  }) {
    AnalytikaRecording.showScreen(screen: screen, exit: exit, arrival: arrival);
    scans.request();
  }

  /// Tells the visit on top that a dialog, a sheet or a menu over it
  /// closed, and asks for a measure of the screen it uncovers.
  static void overlayClosed() {
    AnalytikaRecording.overlayClosed();
    scans.request();
  }

  /// Tells the visit on top that the user tapped or scrolled, and asks for
  /// a measure of the screen that may have changed.
  static void interacted() {
    AnalytikaRecording.interacted();
    scans.request();
  }

  /// Tells the visit on top that a text field got the focus, and asks for
  /// a measure of the screen the keyboard may cover.
  static void fieldFocused() {
    AnalytikaRecording.fieldFocused();
    scans.request();
  }

  /// Takes [visible] as the sections of the visit on top that show enough
  /// now, and returns how long until the next one can become seen.
  static Duration? measureSections(Set<SectionName> visible) =>
      AnalytikaRecording.measureSections(
        visible: visible,
        options: sectionOptions,
      );
}
