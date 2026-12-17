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

import 'package:fiber_app/src/widgets/style/state/fiber_state_values.dart';
import 'package:fiber_app/src/widgets/style/values/motion/fiber_motion_spec.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// A feedback a widget draws while it is touched: a layer of color, a ripple, a bounce and others, combined.
///
/// ```dart
/// FiberFeedbackFacet(effects: <FiberFeedbackEffect>[
///   FiberOverlayFeedback(color: FiberStateValues<Color>(normal: transparent, pressed: Theme.interaction.pressed)),
///   FiberScaleFeedback(scale: 0.96),
/// ]);
/// ```
///
/// The list of effects is closed: an app switches on them.
sealed class FiberFeedbackEffect with Parity {
  /// A feedbackeffect of its own kind.
  const FiberFeedbackEffect();
}

/// A layer of color laid over the widget, per state: pressed, hovered, focused or dragged.
final class FiberOverlayFeedback extends FiberFeedbackEffect {
  /// The color of the layer, per state.
  final FiberStateValues<Color>? color;

  /// The values given, the others left unset.
  const FiberOverlayFeedback({this.color});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberOverlayFeedback copyWith({FiberStateValues<Color>? Function()? color}) =>
      FiberOverlayFeedback(color: color == null ? this.color : color());

  @override
  void props(ParityProps props) => props..value('color', color);
}

/// A ripple that grows from the touch, drawn by Fiber.
final class FiberRippleFeedback extends FiberFeedbackEffect {
  /// The color of the ripple.
  final Color? color;

  /// The color laid over the widget while it is held.
  final Color? highlightColor;

  /// How far the ripple grows, to the far edge when null.
  final double? radius;

  /// Whether the ripple stays within the outline of the widget.
  final bool? isBounded;

  /// Whether the ripple grows from the middle, rather than from the touch.
  final bool? isCentered;

  /// How the ripple grows.
  final FiberMotionSpec? motion;

  /// How the ripple fades.
  final FiberMotionSpec? fadeMotion;

  /// The values given, the others left unset.
  const FiberRippleFeedback({
    this.color,
    this.highlightColor,
    this.radius,
    this.isBounded,
    this.isCentered,
    this.motion,
    this.fadeMotion,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  FiberRippleFeedback copyWith({
    Color? Function()? color,
    Color? Function()? highlightColor,
    double? Function()? radius,
    bool? Function()? isBounded,
    bool? Function()? isCentered,
    FiberMotionSpec? Function()? motion,
    FiberMotionSpec? Function()? fadeMotion,
  }) => FiberRippleFeedback(
    color: color == null ? this.color : color(),
    highlightColor: highlightColor == null ? this.highlightColor : highlightColor(),
    radius: radius == null ? this.radius : radius(),
    isBounded: isBounded == null ? this.isBounded : isBounded(),
    isCentered: isCentered == null ? this.isCentered : isCentered(),
    motion: motion == null ? this.motion : motion(),
    fadeMotion: fadeMotion == null ? this.fadeMotion : fadeMotion(),
  );

  @override
  void props(ParityProps props) => props
    ..value('color', color)
    ..value('highlightColor', highlightColor)
    ..value('radius', radius)
    ..value('isBounded', isBounded)
    ..value('isCentered', isCentered)
    ..value('motion', motion)
    ..value('fadeMotion', fadeMotion);
}

/// A color that fades in while the widget is held, shown even for a short tap.
final class FiberHighlightFeedback extends FiberFeedbackEffect {
  /// The color laid over the widget.
  final Color? color;

  /// How the color fades in and out.
  final FiberMotionSpec? motion;

  /// How long the color shows at least, so that a short tap shows it.
  final Duration? minDuration;

  /// The values given, the others left unset.
  const FiberHighlightFeedback({this.color, this.motion, this.minDuration});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberHighlightFeedback copyWith({
    Color? Function()? color,
    FiberMotionSpec? Function()? motion,
    Duration? Function()? minDuration,
  }) => FiberHighlightFeedback(
    color: color == null ? this.color : color(),
    motion: motion == null ? this.motion : motion(),
    minDuration: minDuration == null ? this.minDuration : minDuration(),
  );

  @override
  void props(ParityProps props) => props
    ..value('color', color)
    ..value('motion', motion)
    ..value('minDuration', minDuration);
}

/// A bounce: the widget shrinks while it is held and springs back, played whole even for a short tap.
final class FiberScaleFeedback extends FiberFeedbackEffect {
  /// The size the widget shrinks to, 1 being its own size.
  final double? scale;

  /// How the widget shrinks and springs back.
  final FiberMotionSpec? motion;

  /// The values given, the others left unset.
  const FiberScaleFeedback({this.scale, this.motion});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberScaleFeedback copyWith({double? Function()? scale, FiberMotionSpec? Function()? motion}) =>
      FiberScaleFeedback(scale: scale == null ? this.scale : scale(), motion: motion == null ? this.motion : motion());

  @override
  void props(ParityProps props) => props
    ..value('scale', scale)
    ..value('motion', motion);
}

/// A fade: the widget turns see-through while it is held, as on iOS.
final class FiberOpacityFeedback extends FiberFeedbackEffect {
  /// The opacity of the widget while it is held, from 0 to 1.
  final double? opacity;

  /// How the widget fades and comes back.
  final FiberMotionSpec? motion;

  /// The values given, the others left unset.
  const FiberOpacityFeedback({this.opacity, this.motion});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberOpacityFeedback copyWith({double? Function()? opacity, FiberMotionSpec? Function()? motion}) =>
      FiberOpacityFeedback(
        opacity: opacity == null ? this.opacity : opacity(),
        motion: motion == null ? this.motion : motion(),
      );

  @override
  void props(ParityProps props) => props
    ..value('opacity', opacity)
    ..value('motion', motion);
}

/// A ripple that sparkles as it grows, as on Android.
///
/// Until Fiber draws the sparkle, the widget shows a plain ripple of the same color.
final class FiberSparkleFeedback extends FiberFeedbackEffect {
  /// The color of the ripple.
  final Color? color;

  /// How the ripple grows.
  final FiberMotionSpec? motion;

  /// The values given, the others left unset.
  const FiberSparkleFeedback({this.color, this.motion});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberSparkleFeedback copyWith({Color? Function()? color, FiberMotionSpec? Function()? motion}) =>
      FiberSparkleFeedback(
        color: color == null ? this.color : color(),
        motion: motion == null ? this.motion : motion(),
      );

  @override
  void props(ParityProps props) => props
    ..value('color', color)
    ..value('motion', motion);
}

/// A light that follows the finger or the mouse over the widget.
final class FiberPointerGlowFeedback extends FiberFeedbackEffect {
  /// The color of the light.
  final Color? color;

  /// How far the light reaches.
  final double? radius;

  /// The values given, the others left unset.
  const FiberPointerGlowFeedback({this.color, this.radius});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberPointerGlowFeedback copyWith({Color? Function()? color, double? Function()? radius}) => FiberPointerGlowFeedback(
    color: color == null ? this.color : color(),
    radius: radius == null ? this.radius : radius(),
  );

  @override
  void props(ParityProps props) => props
    ..value('color', color)
    ..value('radius', radius);
}

/// The widget tilts toward the point it is pressed at, as a card on a television.
final class FiberTiltFeedback extends FiberFeedbackEffect {
  /// The largest tilt, in turns: 0.02 is about seven degrees.
  final double? maxAngleTurns;

  /// How the widget tilts and comes back.
  final FiberMotionSpec? motion;

  /// The values given, the others left unset.
  const FiberTiltFeedback({this.maxAngleTurns, this.motion});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberTiltFeedback copyWith({double? Function()? maxAngleTurns, FiberMotionSpec? Function()? motion}) =>
      FiberTiltFeedback(
        maxAngleTurns: maxAngleTurns == null ? this.maxAngleTurns : maxAngleTurns(),
        motion: motion == null ? this.motion : motion(),
      );

  @override
  void props(ParityProps props) => props
    ..value('maxAngleTurns', maxAngleTurns)
    ..value('motion', motion);
}

/// The widget stretches along the drag of the finger, as soft glass does.
final class FiberSquishFeedback extends FiberFeedbackEffect {
  /// How far the widget stretches, from 0 to 1.
  final double? amount;

  /// How the widget stretches and comes back.
  final FiberMotionSpec? motion;

  /// The values given, the others left unset.
  const FiberSquishFeedback({this.amount, this.motion});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberSquishFeedback copyWith({double? Function()? amount, FiberMotionSpec? Function()? motion}) =>
      FiberSquishFeedback(
        amount: amount == null ? this.amount : amount(),
        motion: motion == null ? this.motion : motion(),
      );

  @override
  void props(ParityProps props) => props
    ..value('amount', amount)
    ..value('motion', motion);
}
