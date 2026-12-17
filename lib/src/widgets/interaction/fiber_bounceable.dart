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

import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:fiber_app/src/widgets/interaction/fiber_pressable.dart';
import 'package:fiber_app/src/widgets/interaction/styled_surface.dart';
import 'package:fiber_app/src/widgets/style/effect/feedback/fiber_feedback_effect.dart';
import 'package:fiber_app/src/widgets/style/values/motion/fiber_motion_spec.dart';
import 'package:fiber_app/src/widgets/surface/fiber_surface_style.dart';
import 'package:flutter/widgets.dart';

/// A child that shrinks while it is pressed and springs back when it is
/// released, which gives a card or a button the feel of a physical key
/// without moving the layout around it.
///
/// The child is scaled around its center down to [scale] of its size, in
/// [duration] each way, along [curve] as it goes down and along the same
/// curve flipped as it comes back, so that it starts fast and settles
/// softly both ways. A tap too short for the press to show still bounces
/// once.
///
/// It has no pace of its own: the app builds its `Bounceable` on it,
/// generated into `lib/gen/widgets/interaction/bounceable.g.dart` by
/// `dart run fiber_app:build`, which moves at the `fastest` duration and
/// the `enter` easing of its theme and fades in its `disabled` opacity, so
/// that a screen writes:
///
/// ```dart
/// Bounceable(onTap: () => provider.open(store), child: StoreCard(store: store));
/// ```
///
/// and reaches `FiberBounceable` only for a pace the theme has no name for:
///
/// ```dart
/// FiberBounceable(onTap: play, duration: Theme.durations.normal, curve: Theme.easings.emphasized, scale: 0.9, child: cover);
/// ```
///
/// It answers like a `FiberPressable` with no color: a phone vibrates
/// briefly, the mouse of a computer or a browser shows [cursor] over it, a
/// hand by default, and [disabledCursor] over a disabled one, the keyboard
/// runs [onTap] with Enter or Space and a screen reader reads a button. The press only shows when
/// [onTap], [onTapDown], [onTapUp] or [onTapCancel] is set; with
/// [onLongPress] alone, the child bounces once the press is long enough.
/// Inside a list, a drag that starts on the child cancels the press, so a
/// scroll never runs it. When the system asks for less motion, the child
/// keeps its size and the actions still run. With [isEnabled] false, it
/// is drawn at [disabledOpacity] and does not react.
///
/// A [style] gives the same values from the theme: the first scale of its
/// feedback gives the [scale], and its timing or spring the [duration] and
/// the [curve], and the rest of the style is drawn as a `FiberPressable`
/// draws it. The generated `Bounceable` passes the surfaces of the theme
/// this way:
///
/// ```dart
/// FiberBounceable(style: Theme.surfaces.bounceable, onTap: provider.open, child: cover);
/// ```
final class FiberBounceable extends StatefulWidget {
  /// The widget that shrinks and springs back.
  final Widget child;

  /// Called on a tap, and when the keyboard activates the child.
  final VoidCallback? onTap;

  /// Called on a long press, before the child bounces.
  final VoidCallback? onLongPress;

  /// Called when a press that may become a tap starts, before the child
  /// shrinks.
  final VoidCallback? onTapDown;

  /// Called when the pointer that pressed the child is lifted on it,
  /// before the child springs back and before [onTap].
  final VoidCallback? onTapUp;

  /// Called when a press ends without a tap, before the child springs
  /// back: the pointer left the child, a scroll took over, or the press
  /// became a long press.
  final VoidCallback? onTapCancel;

  /// How long the child takes to shrink, and as long to spring back.
  final Duration duration;

  /// How the child shrinks; it springs back along the same curve flipped.
  final Curve curve;

  /// The size of the child at the bottom of a press, as a factor of its
  /// size: 0.96 shrinks it by 4 %.
  final double scale;

  /// Whether the child answers; a disabled one is drawn at
  /// [disabledOpacity].
  final bool isEnabled;

  /// The opacity of a disabled child, from 0, invisible, to 1, opaque.
  final double disabledOpacity;

  /// Whether a tap or a long press makes a phone vibrate briefly.
  final bool isHapticFeedbackOn;

  /// The cursor the mouse shows over the child on a computer and in a
  /// browser; a phone shows none.
  final MouseCursor cursor;

  /// The cursor the mouse shows over a disabled child on a computer and in
  /// a browser, such as [SystemMouseCursors.forbidden]; a phone shows none.
  final MouseCursor disabledCursor;

  /// The look and the bounce of the child, whose facets win over the
  /// parameters above when they set a value; none when null.
  final FiberSurfaceStyle? style;

  /// A [child] that bounces when it is pressed.
  const FiberBounceable({
    required this.child,
    super.key,
    this.onTap,
    this.onLongPress,
    this.onTapDown,
    this.onTapUp,
    this.onTapCancel,
    this.duration = const Duration(milliseconds: 100),
    this.curve = Curves.decelerate,
    this.scale = 0.96,
    this.isEnabled = true,
    this.disabledOpacity = 0.5,
    this.isHapticFeedbackOn = true,
    this.cursor = SystemMouseCursors.click,
    this.disabledCursor = SystemMouseCursors.basic,
    this.style,
  });

  /// Whether a tap callback is set, which turns the press on.
  bool get _hasTapCallback => onTap != null || onTapDown != null || onTapUp != null || onTapCancel != null;

  @override
  State<FiberBounceable> createState() => _FiberBounceableState();
}

/// The press of a [FiberBounceable], and the actions that drive it.
///
/// Each action calls the callback of the widget first, then moves the
/// child, so that a callback that reads the state of the screen sees it
/// before the child starts to move.
final class _FiberBounceableState extends State<FiberBounceable> with SingleTickerProviderStateMixin {
  /// How far the child is pressed, from 0 at rest to 1 fully pressed.
  late final AnimationController _press = AnimationController(vsync: this, duration: _duration);

  /// [_press] along the curve of the widget, flipped on the way back.
  late final CurvedAnimation _curvedPress = CurvedAnimation(
    parent: _press,
    curve: _curve,
    reverseCurve: _curve.flipped,
  );

  /// The bounce the style gives, null without one.
  FiberScaleFeedback? get _feedback => switch (widget.style) {
    final style? => StyledSurface(style).scale,
    null => null,
  };

  /// The motion of the bounce, a spring of the theme read from it.
  FiberMotionSpec? get _motion => switch (_feedback?.motion) {
    final FiberThemedMotion themed => ShownTheme.current.springs.of(themed.token),
    final motion => motion,
  };

  Duration get _duration => switch (_motion) {
    FiberTimingMotion(:final duration?) => duration,
    FiberSpringMotion(:final duration?) => duration,
    _ => widget.duration,
  };

  Curve get _curve => switch (_motion) {
    FiberTimingMotion(:final curve?) => curve,
    _ => widget.curve,
  };

  double get _scale => _feedback?.scale ?? widget.scale;

  @override
  void didUpdateWidget(FiberBounceable oldWidget) {
    super.didUpdateWidget(oldWidget);
    _press.duration = _duration;
    final curve = _curve;
    if (curve != _curvedPress.curve) {
      _curvedPress
        ..curve = curve
        ..reverseCurve = curve.flipped;
    }
  }

  @override
  void dispose() {
    _curvedPress.dispose();
    _press.dispose();
    super.dispose();
  }

  /// Shrinks the child and springs it back, for a gesture that ends with
  /// no held press to release.
  ///
  /// The spring back waits for the shrink to end; when another press
  /// moves the child first, it never runs and leaves that press in charge.
  void _bounce() {
    _press.forward().then((_) => _press.reverse());
  }

  void _onTapDown() {
    widget.onTapDown?.call();
    _press.forward();
  }

  void _onTapUp() {
    widget.onTapUp?.call();
    _press.reverse();
  }

  void _onTapCancel() {
    widget.onTapCancel?.call();
    _press.reverse();
  }

  void _onTap() {
    widget.onTap?.call();
    _bounce();
  }

  void _onLongPress() {
    widget.onLongPress?.call();
    _bounce();
  }

  @override
  Widget build(BuildContext context) {
    final hasTapCallback = widget._hasTapCallback;
    final isMotionReduced = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return FiberPressable(
      onTap: hasTapCallback ? _onTap : null,
      onTapDown: hasTapCallback ? _onTapDown : null,
      onTapUp: hasTapCallback ? _onTapUp : null,
      onTapCancel: hasTapCallback ? _onTapCancel : null,
      onLongPress: widget.onLongPress == null ? null : _onLongPress,
      isEnabled: widget.isEnabled,
      disabledOpacity: widget.disabledOpacity,
      isHapticFeedbackOn: widget.isHapticFeedbackOn,
      cursor: widget.cursor,
      disabledCursor: widget.disabledCursor,
      style: widget.style,
      child: ScaleTransition(
        scale: isMotionReduced
            ? const AlwaysStoppedAnimation<double>(1)
            : Tween<double>(begin: 1, end: _scale).animate(_curvedPress),
        child: widget.child,
      ),
    );
  }
}
