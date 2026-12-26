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
import 'package:fiber_app/src/widgets/facets/effect/motion/animated_property.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/property_motion.dart';
import 'package:fiber_app/src/widgets/motion/surface_motion.dart';
import 'package:fiber_app/src/widgets/style/state/active_states.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/foundation.dart';

/// The looks of a surface that move on their own time, each with the [PropertyMotion] of its style, apart from the
/// two channels of `MotionFacet`.
///
/// On each change of state, [move] starts the looks whose motion applies to that change; the others follow their
/// channel until the next change:
///
/// ```dart
/// motions.move(motions: style.motion.properties, from: before, to: now, isMotionReduced: false, isFaded: false);
/// SurfaceLook.lerp(from, to, spatial: s, effects: e, properties: motions.progress);
/// ```
@internal
final class PropertyMotions {
  /// The looks that move with the `spatial` channel when no motion of their own applies.
  static const List<AnimatedProperty> spatialProperties = <AnimatedProperty>[
    AnimatedProperty.shape,
    AnimatedProperty.transform,
  ];

  final TickerProvider _vsync;
  final Map<AnimatedProperty, AnimationController> _controllers = <AnimatedProperty, AnimationController>{};
  final Map<AnimatedProperty, SurfaceMotion> _moving = <AnimatedProperty, SurfaceMotion>{};

  /// The motions of a surface whose tickers come from [_vsync].
  PropertyMotions(this._vsync);

  /// What notifies as the looks move, to listen to next to the channels.
  List<Listenable> get listenables => <Listenable>[..._controllers.values];

  /// How far each look that moves on its own time has gone, from 0 to 1, for the change of state under way.
  Map<AnimatedProperty, double> get progress => <AnimatedProperty, double>{
    for (final MapEntry(key: property, value: motion) in _moving.entries)
      property: motion.progressOf(_controllers[property]!),
  };

  /// Starts the looks of [motions] that apply to the change of state from [from] to [to].
  ///
  /// A motion with states applies when the change enters or leaves one of them, and takes the reverse fields of a
  /// `TimingMotion` when it only leaves them. When the system asks for less motion, a look jumps, or fades when
  /// [isFaded] and it is not one of [spatialProperties].
  void move({
    required List<PropertyMotion> motions,
    required ActiveStates from,
    required ActiveStates to,
    required bool isMotionReduced,
    required bool isFaded,
  }) {
    _moving.clear();
    for (final motion in motions) {
      final states = motion.states;
      var isLeaving = false;
      if (states != null) {
        final isEntered = states.any((state) => !from.isActive(state) && to.isActive(state));
        final isLeft = states.any((state) => from.isActive(state) && !to.isActive(state));
        if (!isEntered && !isLeft) continue;
        isLeaving = isLeft && !isEntered;
      }
      final move = SurfaceMotion.of(isLeaving ? reversed(motion.motion) : motion.motion);
      final shown = isMotionReduced
          ? move.reduced(isFaded: isFaded && !spatialProperties.contains(motion.property))
          : move;
      final controller = _controllers.putIfAbsent(
        motion.property,
        () => AnimationController(vsync: _vsync, value: 1, duration: Duration.zero),
      );
      _moving[motion.property] = shown;
      shown.run(controller);
    }
  }

  /// [spec] on the way back: the reverse duration and curve of a `TimingMotion`, each its forward one when unset; any
  /// other motion as it is.
  static MotionSpec reversed(MotionSpec spec) => switch (spec) {
    TimingMotion(:final duration, :final reverseDuration, :final curve, :final reverseCurve, :final delay) =>
      TimingMotion(duration: reverseDuration ?? duration, curve: reverseCurve ?? curve, delay: delay),
    _ => spec,
  };

  /// Stops every look and frees its ticker.
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    _controllers.clear();
    _moving.clear();
  }
}
