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

part of '../feedback_effect.dart';

/// A ripple that grows from the touch, drawn by Fiber.
final class RippleFeedback extends FeedbackEffect {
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
  final MotionSpec? motion;

  /// How the ripple fades.
  final MotionSpec? fadeMotion;

  /// The values given, the others left unset.
  const RippleFeedback({
    this.color,
    this.highlightColor,
    this.radius,
    this.isBounded,
    this.isCentered,
    this.motion,
    this.fadeMotion,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  RippleFeedback copyWith({
    Color? Function()? color,
    Color? Function()? highlightColor,
    double? Function()? radius,
    bool? Function()? isBounded,
    bool? Function()? isCentered,
    MotionSpec? Function()? motion,
    MotionSpec? Function()? fadeMotion,
  }) => RippleFeedback(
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
    ..value(name: 'color', value: color)
    ..value(name: 'highlightColor', value: highlightColor)
    ..value(name: 'radius', value: radius)
    ..value(name: 'isBounded', value: isBounded)
    ..value(name: 'isCentered', value: isCentered)
    ..value(name: 'motion', value: motion)
    ..value(name: 'fadeMotion', value: fadeMotion);
}
