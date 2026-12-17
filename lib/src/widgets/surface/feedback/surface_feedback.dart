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

import 'dart:async';
import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:fiber_app/src/values/motion/fiber_motion_spec.dart';
import 'package:fiber_app/src/widgets/effect/feedback/fiber_feedback_effect.dart';
import 'package:fiber_app/src/widgets/surface/motion/surface_motion.dart';
import 'package:fiber_app/src/widgets/surface/painting/surface_painters.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart' show Matrix4;

/// The feedback of a surface as it is pressed and hovered: its bounce, its fade, its squish and its tilt, its
/// highlight, its ripples and the glow under the pointer, each moving along its own motion.
///
/// A bounce plays in full even on a tap too short for the press to show. When the system asks for less motion, the
/// bounce, the fade, the squish and the tilt do not play and a ripple shows as a plain color while the surface is
/// held.
///
/// ```dart
/// late final SurfaceFeedback _feedback = SurfaceFeedback(vsync: this);
/// _feedback.update(effects: style.feedback?.effects ?? const [], isMotionReduced: false);
/// ```
@internal
final class SurfaceFeedback extends ChangeNotifier {
  /// The ticker the moves run on.
  final TickerProvider vsync;

  /// The time a ripple grows in when its effect names no motion: the one of the ripples of Android.
  static const Duration rippleGrowth = Duration(milliseconds: 225);

  /// The time a ripple fades in when its effect names no motion: the one of the ripples of Android.
  static const Duration rippleFade = Duration(milliseconds: 150);

  late final AnimationController _scale = _controller();
  late final CurvedAnimation _scaleCurve = CurvedAnimation(parent: _scale, curve: Curves.linear);
  late final AnimationController _opacity = _controller();
  late final AnimationController _squish = _controller();
  late final AnimationController _tilt = _controller();
  late final AnimationController _highlight = _controller();
  final List<_Ripple> _ripples = <_Ripple>[];
  List<FiberFeedbackEffect> _effects = const <FiberFeedbackEffect>[];
  bool _isMotionReduced = false;
  bool _isPressed = false;
  DateTime? _pressedAt;
  Timer? _highlightRelease;
  Offset _tiltToward = Offset.zero;
  Offset? _glowAt;
  Curve _opacityCurve = Curves.linear;
  Curve _squishCurve = Curves.linear;
  Curve _tiltCurve = Curves.linear;
  Curve _highlightCurve = Curves.linear;
  Animation<double>? _scaleAnimation;
  double? _scaleTarget;

  /// The feedback of a surface, none until [update] gives its effects.
  SurfaceFeedback({required this.vsync});

  /// Reads [effects], the feedback of the style, and whether the system asks for less motion.
  void update({required List<FiberFeedbackEffect> effects, required bool isMotionReduced}) {
    _effects = effects;
    _isMotionReduced = isMotionReduced;
    final scale = _first<FiberScaleFeedback>();
    final scaleMotion = _motionOf(scale?.motion);
    _scale.duration = scaleMotion.duration;
    final curve = scaleMotion.curve;
    if (curve != _scaleCurve.curve) {
      _scaleCurve
        ..curve = curve
        ..reverseCurve = curve.flipped;
    }
    final target = scale?.scale;
    if (target != _scaleTarget || _scaleAnimation == null) {
      _scaleTarget = target;
      _scaleAnimation = target == null
          ? const AlwaysStoppedAnimation<double>(1)
          : Tween<double>(begin: 1, end: target).animate(_scaleCurve);
    }
    _opacityCurve = _configure(_opacity, _first<FiberOpacityFeedback>()?.motion);
    _squishCurve = _configure(_squish, _first<FiberSquishFeedback>()?.motion);
    _tiltCurve = _configure(_tilt, _first<FiberTiltFeedback>()?.motion);
    _highlightCurve = _configure(_highlight, _first<FiberHighlightFeedback>()?.motion);
  }

  /// The scale of the surface, its bounce; 1 at rest and when the system asks for less motion.
  Animation<double> get scale => _isMotionReduced
      ? const AlwaysStoppedAnimation<double>(1)
      : _scaleAnimation ?? const AlwaysStoppedAnimation<double>(1);

  /// The opacity of the surface, from its fade while it is pressed.
  double get opacity {
    final effect = _first<FiberOpacityFeedback>();
    final target = effect?.opacity;
    if (target == null || _isMotionReduced) return 1;
    return 1 + (target - 1) * _opacityCurve.transform(_opacity.value);
  }

  /// The squish and the tilt of the surface around its center, null when neither moves it.
  Matrix4? get transform {
    if (_isMotionReduced) return null;
    final squish = _first<FiberSquishFeedback>()?.amount;
    final tilt = _first<FiberTiltFeedback>()?.maxAngleTurns;
    final squished = squish == null ? 0.0 : squish * _squishCurve.transform(_squish.value);
    final tilted = tilt == null ? 0.0 : tilt * _tiltCurve.transform(_tilt.value);
    if (squished == 0 && tilted == 0) return null;
    final matrix = Matrix4.identity();
    if (tilted != 0) {
      matrix
        ..setEntry(3, 2, 0.001)
        ..rotateX(-_tiltToward.dy * tilted * 2 * math.pi)
        ..rotateY(_tiltToward.dx * tilted * 2 * math.pi);
    }
    if (squished != 0) matrix.scaleByDouble(1 + squished / 2, 1 - squished, 1, 1);
    return matrix;
  }

  /// The color laid over the content by the highlight, or by a ripple while the system asks for less motion.
  Color? get highlight {
    if (_isMotionReduced && _isPressed) {
      for (final effect in _effects) {
        switch (effect) {
          case FiberRippleFeedback(:final highlightColor, :final color):
            return highlightColor ?? color;
          case FiberSparkleFeedback(:final color):
            return color;
          case _:
        }
      }
    }
    final effect = _first<FiberHighlightFeedback>();
    final color = effect?.color;
    if (color == null) return null;
    final shown = _highlightCurve.transform(_highlight.value);
    return shown <= 0 ? null : color.withValues(alpha: color.a * shown);
  }

  /// The ripples and the glow.
  List<SurfaceSpot> get spots {
    final glow = _first<FiberPointerGlowFeedback>();
    final glowAt = _glowAt;
    return <SurfaceSpot>[
      for (final ripple in _ripples)
        if (ripple.color.a > 0)
          SurfaceSpot(
            center: ripple.center,
            radius: ripple.radius * ripple.growCurve.transform(ripple.grow.value),
            color: ripple.color.withValues(alpha: ripple.color.a * (1 - ripple.fade.value)),
            isClipped: ripple.isBounded,
          ),
      if (glow != null && glowAt != null && (glow.color?.a ?? 0) > 0)
        SurfaceSpot(center: glowAt, radius: glow.radius, color: glow.color!, isSoft: true),
    ];
  }

  /// Starts the press at [position] on a surface of [size].
  void pressDown(Offset position, Size size) {
    _isPressed = true;
    _pressedAt = clock.now();
    _highlightRelease?.cancel();
    if (_isMotionReduced) {
      notifyListeners();
      return;
    }
    _scale.forward();
    _opacity.forward();
    _squish.forward();
    if (size.width > 0 && size.height > 0) {
      _tiltToward = Offset(position.dx / size.width * 2 - 1, position.dy / size.height * 2 - 1);
    }
    _tilt.forward();
    _highlight.forward();
    for (final effect in _effects) {
      switch (effect) {
        case FiberRippleFeedback():
          _addRipple(
            position: (effect.isCentered ?? false) ? size.center(Offset.zero) : position,
            size: size,
            color: effect.color,
            radius: effect.radius,
            isBounded: effect.isBounded ?? true,
            growth: effect.motion,
            fade: effect.fadeMotion,
          );
        case FiberSparkleFeedback():
          _addRipple(
            position: position,
            size: size,
            color: effect.color,
            radius: null,
            isBounded: true,
            growth: effect.motion,
            fade: null,
          );
        case _:
      }
    }
  }

  /// Ends the press: the surface springs back and its ripples fade.
  void release() {
    _isPressed = false;
    _scale.reverse();
    _opacity.reverse();
    _squish.reverse();
    _tilt.reverse();
    final minDuration = _first<FiberHighlightFeedback>()?.minDuration;
    final pressedAt = _pressedAt;
    final held = pressedAt == null ? Duration.zero : clock.now().difference(pressedAt);
    if (minDuration != null && held < minDuration) {
      _highlightRelease = Timer(minDuration - held, _highlight.reverse);
    } else {
      _highlight.reverse();
    }
    for (final ripple in List<_Ripple>.of(_ripples)) {
      if (!ripple.isFading) _fade(ripple);
    }
    notifyListeners();
  }

  /// Shrinks the surface and springs it back in full, for a gesture that ends with no held press to release.
  ///
  /// The spring back waits for the shrink to end; when another press moves the surface first, it never runs and
  /// leaves that press in charge.
  void bounce() {
    if (_isMotionReduced) return;
    _scale.forward().then((_) => _scale.reverse());
    _opacity.forward().then((_) => _opacity.reverse());
    _squish.forward().then((_) => _squish.reverse());
  }

  /// Moves the glow to [position], or hides it when null.
  void hover(Offset? position) {
    if (_first<FiberPointerGlowFeedback>() == null || position == _glowAt) return;
    _glowAt = position;
    notifyListeners();
  }

  @override
  void dispose() {
    _highlightRelease?.cancel();
    for (final ripple in _ripples) {
      ripple.dispose();
    }
    _ripples.clear();
    _scaleCurve.dispose();
    _scale.dispose();
    _opacity.dispose();
    _squish.dispose();
    _tilt.dispose();
    _highlight.dispose();
    super.dispose();
  }

  AnimationController _controller() =>
      AnimationController(vsync: vsync, duration: Duration.zero)..addListener(notifyListeners);

  SurfaceMotion _motionOf(FiberMotionSpec? spec) {
    final motion = SurfaceMotion.of(spec);
    return motion.spring == null ? motion : SurfaceMotion(duration: motion.duration, curve: Curves.easeOut);
  }

  Curve _configure(AnimationController controller, FiberMotionSpec? spec) {
    final motion = _motionOf(spec);
    controller.duration = motion.duration;
    return motion.curve;
  }

  void _addRipple({
    required Offset position,
    required Size size,
    required Color? color,
    required double? radius,
    required bool isBounded,
    required FiberMotionSpec? growth,
    required FiberMotionSpec? fade,
  }) {
    if (color == null || color.a <= 0) return;
    final grow = growth == null
        ? const SurfaceMotion(duration: rippleGrowth, curve: Curves.easeOut)
        : _motionOf(growth);
    final fading = fade == null ? const SurfaceMotion(duration: rippleFade, curve: Curves.linear) : _motionOf(fade);
    final corners = <Offset>[
      Offset.zero,
      Offset(size.width, 0),
      Offset(0, size.height),
      Offset(size.width, size.height),
    ];
    final reach = corners.map((corner) => (corner - position).distance).fold<double>(0, math.max);
    final ripple = _Ripple(
      center: position,
      radius: radius ?? reach,
      color: color,
      isBounded: isBounded,
      growCurve: grow.curve,
      grow: AnimationController(vsync: vsync, duration: grow.duration)..addListener(notifyListeners),
      fade: AnimationController(vsync: vsync, duration: fading.duration)..addListener(notifyListeners),
    );
    _ripples.add(ripple);
    ripple.grow.forward();
  }

  void _fade(_Ripple ripple) {
    ripple.isFading = true;
    ripple.fade.forward().whenCompleteOrCancel(() {
      if (_ripples.remove(ripple)) {
        ripple.dispose();
        notifyListeners();
      }
    });
  }

  T? _first<T extends FiberFeedbackEffect>() {
    for (final effect in _effects) {
      if (effect is T) return effect;
    }
    return null;
  }
}

final class _Ripple {
  final Offset center;
  final double radius;
  final Color color;
  final bool isBounded;
  final Curve growCurve;
  final AnimationController grow;
  final AnimationController fade;
  bool isFading = false;

  _Ripple({
    required this.center,
    required this.radius,
    required this.color,
    required this.isBounded,
    required this.growCurve,
    required this.grow,
    required this.fade,
  });

  void dispose() {
    grow.dispose();
    fade.dispose();
  }
}
