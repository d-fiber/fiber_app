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
import 'package:fiber_app/src/values/feedback/haptic/haptic_kind.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/effects_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/feedback/feedback_effect.dart';
import 'package:fiber_app/src/widgets/facets/effect/feedback/feedback_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/haptics/haptic_rule.dart';
import 'package:fiber_app/src/widgets/facets/interaction/haptics/haptic_trigger.dart';
import 'package:fiber_app/src/widgets/facets/interaction/haptics/haptics_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/pointer/pointer_facet.dart';
import 'package:fiber_app/src/widgets/motion/surface_motion.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/states.dart';
import 'package:fiber_app/src/widgets/surface/raw_surface.dart';
import 'package:fiber_app/src/widgets/surface/surface_style.dart';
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
/// fiber forge, from the design of the project, which moves at the `fastest` duration and
/// the `enter` easing of its theme and fades in its `disabled` opacity, so
/// that a screen writes:
///
/// ```dart
/// Bounceable(onTap: () => provider.open(store), child: StoreCard(store: store));
/// ```
///
/// and reaches `RawBounceable` only for a pace the theme has no name for:
///
/// ```dart
/// RawBounceable(onTap: play, duration: Theme.durations.normal, curve: Theme.easings.emphasized, scale: 0.9, child: cover);
/// ```
///
/// It answers like a `RawPressable` with no color: a phone vibrates
/// briefly, the mouse of a computer or a browser shows [cursor] over it, a
/// hand by default, and [disabledCursor] over a disabled one, the keyboard
/// runs [onTap] with Enter or Space and a screen reader reads a button.
/// Inside a list, a drag that starts on the child cancels the press, so a
/// scroll never runs it. When the system asks for less motion, the child
/// keeps its size and the actions still run. With [isEnabled] false, it
/// is drawn at [disabledOpacity] and does not react.
///
/// It is a `RawSurface` whose style is made of these parameters, with
/// [style] merged over them: the first scale of its feedback gives the
/// [scale], and its timing or spring the [duration] and the [curve], each
/// left null keeping the parameter, and every other facet of [style] is
/// drawn. The generated `Bounceable` passes the surfaces of the theme this
/// way:
///
/// ```dart
/// RawBounceable(style: const Surfaces().bounceable, onTap: provider.open, child: cover);
/// ```
final class RawBounceable extends StatelessWidget {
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
  final SurfaceStyle? style;

  /// A [child] that bounces when it is pressed.
  const RawBounceable({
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

  /// The bounce of these parameters.
  ScaleFeedback get _bounce => ScaleFeedback(
    scale: scale,
    motion: MotionSpec.timing(duration: duration, curve: easingOf(curve)),
  );

  /// The style these parameters make, [style] merged over it; the first scale of the feedback of [style] keeps
  /// [scale] and the pace of these parameters for what it leaves null.
  SurfaceStyle get _style {
    final bounce = _bounce;
    final merged = SurfaceStyle(
      feedback: FeedbackFacet(effects: <FeedbackEffect>[bounce]),
      effects: EffectsFacet(opacity: States<double>(normal: 1, disabled: disabledOpacity)),
      haptics: HapticsFacet(
        rules: isHapticFeedbackOn
            ? const <HapticRule>[
                HapticRule(trigger: HapticTrigger.tap, kind: HapticKind.medium),
                HapticRule(trigger: HapticTrigger.longPress, kind: HapticKind.medium),
              ]
            : const <HapticRule>[],
      ),
      pointer: PointerFacet(
        cursor: States<MouseCursor>(normal: cursor, disabled: disabledCursor),
      ),
    ).merge(style);
    final effects = List<FeedbackEffect>.of(merged.feedback?.effects ?? const <FeedbackEffect>[]);
    final index = effects.indexWhere((effect) => effect is ScaleFeedback);
    if (index < 0) {
      effects.insert(0, bounce);
    } else {
      final given = effects[index] as ScaleFeedback;
      effects[index] = ScaleFeedback(scale: given.scale ?? bounce.scale, motion: given.motion ?? bounce.motion);
    }
    return merged.copyWith(feedback: () => FeedbackFacet(effects: effects));
  }

  @override
  Widget build(BuildContext context) => RawSurface(
    style: _style,
    onTap: onTap,
    onLongPress: onLongPress,
    onTapDown: onTapDown,
    onTapUp: onTapUp,
    onTapCancel: onTapCancel,
    isEnabled: isEnabled,
    child: child,
  );
}
