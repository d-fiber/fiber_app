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

import 'package:fiber_app/src/values/design/motion/motion_spec.dart';
import 'package:fiber_app/src/widgets/motion/surface_motion.dart';
import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart';

/// A value of a control that glides to its next place, such as the thumb of a switch from off, 0, to on, 1, as a
/// [MotionSpec] says.
///
/// ```dart
/// final position = ControlMotion(vsync: this, value: widget.isOn ? 1 : 0);
/// position.moveTo(1, spec: style.motion?.spatial, isReduced: false);
/// ```
@internal
final class ControlMotion {
  final AnimationController _controller;
  double _from;
  double _to;
  SurfaceMotion _motion = SurfaceMotion.instant;

  /// A value that starts at [value].
  ControlMotion({required TickerProvider vsync, required double value})
    : _controller = AnimationController(vsync: vsync, value: 1),
      _from = value,
      _to = value;

  /// Notifies on each frame of a move.
  Listenable get listenable => _controller;

  /// The value now, on its way to [target].
  double get value => _from + (_to - _from) * _motion.progressOf(_controller);

  /// The value the move ends at.
  double get target => _to;

  /// Moves from the value now to [target] along [spec], at once when [isReduced] or when [spec] is null.
  void moveTo({required double target, required MotionSpec? spec, required bool isReduced}) {
    _from = value;
    _to = target;
    _motion = isReduced ? SurfaceMotion.instant : SurfaceMotion.of(spec);
    _controller.stop();
    _motion.run(_controller);
  }

  /// Sets the value at once, such as while a finger drags the thumb.
  void jumpTo(double value) {
    _controller.stop();
    _from = value;
    _to = value;
    _motion = SurfaceMotion.instant;
    _controller.value = 1;
  }

  /// Releases the ticker.
  void dispose() => _controller.dispose();
}
