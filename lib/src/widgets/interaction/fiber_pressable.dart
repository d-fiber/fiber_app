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

import 'package:fiber_app/src/values/color/fiber_fill.dart';
import 'package:fiber_app/src/values/haptic/fiber_haptic_kind.dart';
import 'package:fiber_app/src/values/shape/fiber_shape.dart';
import 'package:fiber_app/src/widgets/box/background/fiber_background_facet.dart';
import 'package:fiber_app/src/widgets/box/shape/fiber_shape_facet.dart';
import 'package:fiber_app/src/widgets/box/sizing/fiber_sizing_facet.dart';
import 'package:fiber_app/src/widgets/effect/effects/fiber_effects_facet.dart';
import 'package:fiber_app/src/widgets/effect/feedback/fiber_feedback_effect.dart';
import 'package:fiber_app/src/widgets/effect/feedback/fiber_feedback_facet.dart';
import 'package:fiber_app/src/widgets/interaction/haptics/fiber_haptic_rule.dart';
import 'package:fiber_app/src/widgets/interaction/haptics/fiber_haptic_trigger.dart';
import 'package:fiber_app/src/widgets/interaction/haptics/fiber_haptics_facet.dart';
import 'package:fiber_app/src/widgets/interaction/pointer/fiber_pointer_facet.dart';
import 'package:fiber_app/src/widgets/style/context/fiber_states.dart';
import 'package:fiber_app/src/widgets/style/state/fiber_state_values.dart';
import 'package:fiber_app/src/widgets/surface/fiber_surface.dart';
import 'package:fiber_app/src/widgets/surface/fiber_surface_style.dart';
import 'package:flutter/widgets.dart';

/// A surface that answers a tap, a double tap and a long press, such as a
/// row of a list or a card, with a color laid over it while it is pressed,
/// hovered by the mouse or focused by the keyboard.
///
/// It has no look of its own: the app builds its `Pressable` on it,
/// generated into `lib/gen/widgets/interaction/pressable.g.dart` by
/// `dart run fiber_app:build`, which lays the `pressed`, `hovered` and
/// `focused` colors of the interaction of its theme, fades in its
/// `disabled` opacity and keeps the smallest target of the system, so
/// that a screen writes:
///
/// ```dart
/// Pressable(onTap: () => provider.open(task), radius: Theme.radii.medium, child: TaskRow(task: task));
/// ```
///
/// and reaches `FiberPressable` only for colors the theme has no name for:
///
/// ```dart
/// FiberPressable(onTap: openCart, pressedColor: Theme.colors.action.primary.withValues(alpha: 0.2), child: cart);
/// ```
///
/// It answers each family of devices in its own way. On a phone, a tap
/// makes it vibrate briefly, and nothing follows a mouse. On a computer and
/// in a browser, which have no vibration to give, the mouse shows [cursor]
/// over it, a hand by default, and [disabledCursor], the arrow by default,
/// over a disabled one:
///
/// ```dart
/// FiberPressable(onTap: save, isEnabled: isValid, disabledCursor: SystemMouseCursors.forbidden, child: label);
/// ```
///
/// The keyboard reaches it with Tab and runs [onTap] with Enter or Space,
/// and a screen reader reads it as a button. With [onDoubleTap] set, a tap
/// is only reported once the time for a second tap has passed.
///
/// Without any action, or with [isEnabled] false, it does not react: a
/// disabled surface is drawn at [disabledOpacity] and the keyboard skips
/// it.
///
/// It is a `FiberSurface` whose style is made of these parameters, with
/// [style] merged over them: every facet of [style] is drawn, and a facet it
/// sets, such as its background, its overlay, its shape, its size, its
/// opacity once disabled, its haptics or its cursors, wins over the
/// parameter it replaces. The generated `Pressable` passes the surfaces of
/// the theme this way:
///
/// ```dart
/// FiberPressable(style: Theme.surfaces.card, onTap: provider.open, child: row);
/// ```
final class FiberPressable extends StatelessWidget {
  /// The content, drawn over [color] and under the color of the state.
  final Widget child;

  /// Called on a tap, and when the keyboard activates the surface.
  final VoidCallback? onTap;

  /// Called on a double tap.
  final VoidCallback? onDoubleTap;

  /// Called on a long press.
  final VoidCallback? onLongPress;

  /// Called when a press that may become a tap starts, before the surface
  /// shows [pressedColor].
  final VoidCallback? onTapDown;

  /// Called when the pointer that pressed the surface is lifted on it,
  /// before [onTap].
  final VoidCallback? onTapUp;

  /// Called when a press ends without a tap: the pointer left the surface,
  /// a scroll took over, or the press became a long press.
  final VoidCallback? onTapCancel;

  /// The color under [child], none when null.
  final Color? color;

  /// The color laid over [child] while the surface is pressed.
  final Color pressedColor;

  /// The color laid over [child] while the mouse is over the surface.
  final Color hoveredColor;

  /// The color laid over [child] while the surface has the focus of the
  /// keyboard.
  final Color focusedColor;

  /// The width of the surface, the width of [child] when null.
  final double? width;

  /// The height of the surface, the height of [child] when null.
  final double? height;

  /// The radius of the corners the surface and its colors are cut to.
  final double radius;

  /// The smallest side of the surface, in logical pixels, so that a small
  /// [child], such as an icon, is still easy to hit; [child] stays in its
  /// center.
  final double minSize;

  /// Whether the surface answers; a disabled one is drawn at
  /// [disabledOpacity].
  final bool isEnabled;

  /// The opacity of a disabled surface, from 0, invisible, to 1, opaque.
  final double disabledOpacity;

  /// Whether a tap, a double tap or a long press makes a phone vibrate
  /// briefly.
  final bool isHapticFeedbackOn;

  /// The cursor the mouse shows over the surface on a computer and in a
  /// browser; a phone shows none.
  final MouseCursor cursor;

  /// The cursor the mouse shows over a disabled surface on a computer and
  /// in a browser, such as [SystemMouseCursors.forbidden]; a phone shows
  /// none.
  final MouseCursor disabledCursor;

  /// The look of the surface, whose facets win over the parameters above
  /// when they set a value; none when null.
  final FiberSurfaceStyle? style;

  /// A surface around [child] that answers the actions it is given.
  const FiberPressable({
    required this.child,
    super.key,
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.onTapDown,
    this.onTapUp,
    this.onTapCancel,
    this.color,
    this.pressedColor = const Color(0x00000000),
    this.hoveredColor = const Color(0x00000000),
    this.focusedColor = const Color(0x00000000),
    this.width,
    this.height,
    this.radius = 0,
    this.minSize = 0,
    this.isEnabled = true,
    this.disabledOpacity = 0.5,
    this.isHapticFeedbackOn = true,
    this.cursor = SystemMouseCursors.click,
    this.disabledCursor = SystemMouseCursors.basic,
    this.style,
  });

  /// The style these parameters make, [style] merged over it; the overlay of these colors stays when the feedback of
  /// [style] has none.
  FiberSurfaceStyle get _style {
    final color = this.color;
    final overlay = FiberOverlayFeedback(
      color: FiberStateValues<Color>(
        normal: const Color(0x00000000),
        pressed: pressedColor,
        hovered: hoveredColor,
        focusVisible: focusedColor,
      ),
    );
    final merged = FiberSurfaceStyle(
      background: color == null ? null : FiberBackgroundFacet(fill: FiberStates<FiberFill>.all(FiberFill.color(color))),
      feedback: FiberFeedbackFacet(effects: <FiberFeedbackEffect>[overlay]),
      sizing: FiberSizingFacet(width: width, height: height, minWidth: minSize, minHeight: minSize),
      shape: radius > 0
          ? FiberShapeFacet(
              shape: FiberStates<FiberShape>.all(FiberRoundedShape(radius: BorderRadius.circular(radius))),
            )
          : null,
      effects: FiberEffectsFacet(opacity: FiberStates<double>(normal: 1, disabled: disabledOpacity)),
      haptics: FiberHapticsFacet(
        rules: isHapticFeedbackOn
            ? const <FiberHapticRule>[
                FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.medium),
                FiberHapticRule(trigger: FiberHapticTrigger.doubleTap, kind: FiberHapticKind.medium),
                FiberHapticRule(trigger: FiberHapticTrigger.longPress, kind: FiberHapticKind.medium),
              ]
            : const <FiberHapticRule>[],
      ),
      pointer: FiberPointerFacet(
        cursor: FiberStates<MouseCursor>(normal: cursor, disabled: disabledCursor),
      ),
    ).merge(style);
    final effects = merged.feedback?.effects ?? const <FiberFeedbackEffect>[];
    if (effects.any((effect) => effect is FiberOverlayFeedback)) return merged;
    return merged.copyWith(feedback: () => FiberFeedbackFacet(effects: <FiberFeedbackEffect>[overlay, ...effects]));
  }

  @override
  Widget build(BuildContext context) => FiberSurface(
    style: _style,
    onTap: onTap,
    onDoubleTap: onDoubleTap,
    onLongPress: onLongPress,
    onTapDown: onTapDown,
    onTapUp: onTapUp,
    onTapCancel: onTapCancel,
    isEnabled: isEnabled,
    child: child,
  );
}
