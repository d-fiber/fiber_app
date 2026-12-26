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

import 'dart:math' as math;

import 'package:fiber_app/src/values/design/icon/icon_glyph.dart';
import 'package:fiber_app/src/widgets/raw/icon/icon_animation.dart';
import 'package:fiber_app/src/widgets/raw/icon/icon_motion.dart';
import 'package:fiber_app/src/widgets/raw/icon/icon_particles_painter.dart';
import 'package:flutter/widgets.dart';

/// An icon drawn with a glyph grown by its measured scale, at a size and in
/// a color the app gives.
///
/// It has no look of its own: the app builds its `Icon` on it, one
/// constructor per icon of the catalog of its family, generated into
/// `lib/gen/widgets/icon/icon.g.dart` by fiber forge, from the design of the project. A
/// screen writes `Icon.heartFill()`, and reaches `RawIcon` only for a size
/// or an icon the generated widget does not give:
///
/// ```dart
/// RawIcon(icon: FamilyIcons.heartFill.current, size: 64, color: Theme.colors.action.primary);
/// ```
///
/// On mobile and desktop, each icon of `FamilyIcons` is a `MobileValue` or a
/// `DesktopValue` of the glyph of each system: read its `current` in the
/// `build`, so that the icon follows the system the app shows. An icon of
/// the web is the glyph itself.
///
/// The glyph grows by its scale, so that its ink touches the edges of the
/// [size] square and every icon reads at one size; it may then draw past
/// its box, which stays [size] wide. With [isScaleUsed] off, the glyph is
/// drawn as its font draws it, to line it up with a text of the same size.
///
/// With an [animation], the icon moves each time [animateOn] changes from
/// one build to the next, and never on its first build:
///
/// ```dart
/// RawIcon(
///   icon: FamilyIcons.heartFill.current,
///   size: 24,
///   color: Theme.colors.action.primary,
///   animation: IconAnimation.pop(Theme.durations.normal),
///   animateOn: post.likes,
/// );
/// ```
///
/// The icon owns what plays the animation and lets it go when it leaves the
/// screen, so a screen has nothing to dispose of. The animation keeps the
/// box of the icon: a pop or a burst draws past it and moves nothing
/// around. When the system asks for less motion, the icon shows its final
/// state at once, and a repeating pulse does not play.
final class RawIcon extends StatefulWidget {
  /// The size of an icon that gives none, the size Material and iOS draw
  /// their icons at.
  static const double defaultSize = 24;

  /// The glyph to draw.
  final IconGlyph icon;

  /// The side of the square of the icon, in logical pixels, [defaultSize]
  /// unless given.
  final double size;

  /// The color of the glyph.
  final Color color;

  /// What a screen reader says for the icon, or null for an icon that only
  /// decorates and that it skips.
  final String? semanticLabel;

  /// Whether the glyph grows by its scale, on by default.
  final bool isScaleUsed;

  /// How the icon moves when [animateOn] changes, or null for an icon that
  /// stays still.
  final IconAnimation? animation;

  /// The value that plays [animation] each time it changes, compared with
  /// `==` to the one of the build before, such as `isLiked` or a count.
  final Object? animateOn;

  /// [icon], [size] wide, in [color].
  const RawIcon({
    required this.icon,
    required this.color,
    double? size,
    super.key,
    this.semanticLabel,
    this.isScaleUsed = true,
    this.animation,
    this.animateOn,
  }) : size = size ?? defaultSize;

  @override
  State<RawIcon> createState() => _RawIconState();
}

/// The state of a [RawIcon], which plays its animation.
final class _RawIconState extends State<RawIcon> with SingleTickerProviderStateMixin {
  /// The scale of a pop over its play: up to 125 %, down to 95 %, back to
  /// the size of the icon.
  static final Animatable<double> _pop = TweenSequence<double>(<TweenSequenceItem<double>>[
    TweenSequenceItem<double>(
      tween: Tween<double>(begin: 1, end: 1.25).chain(CurveTween(curve: Curves.easeOut)),
      weight: 35,
    ),
    TweenSequenceItem<double>(
      tween: Tween<double>(begin: 1.25, end: 0.95).chain(CurveTween(curve: Curves.easeInOut)),
      weight: 30,
    ),
    TweenSequenceItem<double>(
      tween: Tween<double>(begin: 0.95, end: 1).chain(CurveTween(curve: Curves.easeOut)),
      weight: 35,
    ),
  ]);

  /// The depth of the turn of a flip, so that the near edge grows as it
  /// comes to the eye.
  static const double _perspective = 0.0015;

  /// What plays the animation, created with the first one.
  AnimationController? _controller;

  /// The icon of the build before the one that started a flip, which turns
  /// away in the first half of the turn.
  RawIcon? _leaving;

  /// Whether an animation plays, so that the icon draws its frames.
  bool _isPlaying = false;

  /// Whether a pulse plays again and again.
  bool _isRepeating = false;

  /// Whether the system asks for less motion.
  bool _isMotionReduced = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _isMotionReduced = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    _follow();
  }

  @override
  void didUpdateWidget(RawIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    final animation = widget.animation;
    final isChanged = widget.animateOn != oldWidget.animateOn;
    if (animation != null && !animation.isRepeating && isChanged && !_isMotionReduced) {
      _play(animation: animation, leaving: oldWidget);
    }
    _follow();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final animation = widget.animation;
    final controller = _controller;
    if (!_isPlaying || animation == null || controller == null) return _glyphOf(widget);
    return AnimatedBuilder(
      animation: controller,
      builder: (_, _) => _frame(animation: animation, progress: controller.value),
    );
  }

  /// Plays [animation] once from its start, [leaving] the icon a flip turns
  /// away from.
  void _play({required IconAnimation animation, required RawIcon leaving}) {
    _leaving = leaving;
    _isRepeating = false;
    _isPlaying = true;
    _controllerFor(animation).forward(from: 0);
  }

  /// Starts a repeating pulse, stops it once the icon has none, and stops
  /// any animation when the icon has none or the system asks for less
  /// motion.
  void _follow() {
    final animation = widget.animation;
    if (animation == null || _isMotionReduced) {
      _rest();
    } else if (animation.isRepeating && !_isRepeating) {
      _leaving = null;
      _isRepeating = true;
      _isPlaying = true;
      _controllerFor(animation).repeat();
    } else if (!animation.isRepeating && _isRepeating) {
      _rest();
    }
  }

  /// Stops the animation, the icon at rest.
  void _rest() {
    _controller?.stop();
    _leaving = null;
    _isRepeating = false;
    _isPlaying = false;
  }

  /// The controller of the icon, created the first time, set to the
  /// duration of [animation].
  AnimationController _controllerFor(IconAnimation animation) {
    final controller = _controller ??= AnimationController(vsync: this)..addStatusListener(_onStatus);
    return controller..duration = animation.duration;
  }

  /// Puts the icon back at rest once a single play has ended.
  void _onStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed || _isRepeating) return;
    setState(() {
      _leaving = null;
      _isPlaying = false;
    });
  }

  /// The icon at [progress] of [animation], from 0 to 1.
  Widget _frame({required IconAnimation animation, required double progress}) {
    switch (animation.motion) {
      case IconMotion.pop:
        return Transform.scale(scale: _pop.transform(progress), child: _glyphOf(widget));
      case IconMotion.pulse:
        final wave = math.sin(math.pi * progress);
        return Opacity(
          opacity: 1 - 0.4 * wave,
          child: Transform.scale(scale: 1 + 0.15 * wave, child: _glyphOf(widget)),
        );
      case IconMotion.flip:
        final turn = Curves.easeInOut.transform(progress);
        final isLeaving = turn < 0.5;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, _perspective)
            ..rotateY(math.pi * (isLeaving ? turn : turn - 1)),
          child: _glyphOf(isLeaving ? _leaving ?? widget : widget),
        );
      case IconMotion.particles:
        return CustomPaint(
          painter: IconParticlesPainter(progress: progress, color: animation.color ?? widget.color),
          child: _glyphOf(widget),
        );
    }
  }

  /// The glyph of [icon], grown by its scale.
  static Widget _glyphOf(RawIcon icon) {
    final glyph = icon.icon;
    return Transform.scale(
      scale: icon.isScaleUsed ? glyph.scale : 1,
      child: Icon(glyph.data, size: icon.size, color: icon.color, semanticLabel: icon.semanticLabel),
    );
  }
}
