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

import 'package:fiber_analytika/recording.dart';
import 'package:fiber_analytika_d/analytika_d.dart';
import 'package:fiber_app/src/analytics/capture/capture_part.dart';
import 'package:fiber_app/src/analytics/capture/pointer_capture.dart';
import 'package:fiber_app/src/analytics/capture_state.dart';
import 'package:fiber_app/src/analytics/options/rage_tap_options.dart';
import 'package:meta/meta.dart';

/// Starts and stops the parts of the capture, and keeps the
/// [PointerCapture] that listens to the pointers and the focus while a
/// part needs it.
@internal
// The app has one capture, so its members are static.
// ignore: avoid_classes_with_only_static_members
abstract final class CaptureRunner {
  static PointerCapture? _capture;

  /// Starts [parts] of the capture, the rage taps found as [rageTaps] says
  /// unless a part that reads the pointers already runs.
  static void start({
    required Set<CapturePart> parts,
    required RageTapOptions rageTaps,
  }) {
    final running = CaptureState.parts.value;
    if (running.containsAll(parts)) return;
    _run(parts: {...running, ...parts}, rageTaps: rageTaps);
  }

  /// Stops [parts] of the capture, writing the text field that has the
  /// focus when the fields stop.
  static void stop(Set<CapturePart> parts) {
    final running = CaptureState.parts.value;
    if (!running.any(parts.contains)) return;
    _run(parts: running.difference(parts), rageTaps: CaptureState.rageTaps);
  }

  /// How the last gesture the capture saw closed an overlay.
  static OverlayDismissal dismissal() =>
      _capture?.dismissal() ?? OverlayDismissal.other;

  static void _run({
    required Set<CapturePart> parts,
    required RageTapOptions rageTaps,
  }) {
    CaptureState.parts.value = parts;
    final listens = parts.any(
      (part) => part.readsPointers || part == CapturePart.fields,
    );
    if (listens) {
      (_capture ??= PointerCapture(rageTaps)).run(parts);
    } else {
      _capture?.stop();
      _capture = null;
    }
    AnalytikaRecording.recordsScreens = parts.contains(CapturePart.screens);
    AnalytikaRecording.recordsFrames = parts.contains(CapturePart.frames);
  }
}
