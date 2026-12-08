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

import 'package:fiber_app/src/analytics/capture/capture_part.dart';
import 'package:fiber_app/src/analytics/capture/capture_runner.dart';
import 'package:fiber_app/src/analytics/capture_state.dart';
import 'package:fiber_observable/observable.dart';
import 'package:meta/meta.dart';

/// One part of the capture, such as `AnalytikaCapture.taps`, which starts
/// and stops on its own, the other parts left as they are.
///
/// ```dart
/// AnalytikaCapture.taps.stop();
/// final scrolling = AnalytikaCapture.scrolls.isRunning.value;
/// ```
final class CapturePartControl {
  /// The part this control starts and stops.
  final CapturePart part;

  /// The control of [part].
  @internal
  const CapturePartControl.internal(this.part);

  /// Whether [part] runs. It can be read before `Analytika.initialize()`,
  /// and its stream keeps going after `Analytika.dispose()`.
  Observable<bool> get isRunning => ComputedObservable(
    read: () => CaptureState.parts.contains(part),
    changes: () => CaptureState.parts.stream,
  );

  /// Starts [part], with the rage taps of `AnalytikaCapture.configure`
  /// when it is the first part that reads the pointers. Does nothing while
  /// it runs.
  void start() =>
      CaptureRunner.start(parts: {part}, rageTaps: CaptureState.rageTaps);

  /// Stops [part], which keeps what it recorded. Does nothing while it is
  /// stopped.
  void stop() => CaptureRunner.stop({part});
}
