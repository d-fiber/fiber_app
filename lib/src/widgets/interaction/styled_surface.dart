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
import 'package:fiber_app/src/widgets/style/context/fiber_resolve_context.dart';
import 'package:fiber_app/src/widgets/style/effect/feedback/fiber_feedback_effect.dart';
import 'package:fiber_app/src/widgets/style/interaction/haptics/fiber_haptic_rule.dart';
import 'package:fiber_app/src/widgets/style/interaction/haptics/fiber_haptic_trigger.dart';
import 'package:fiber_app/src/widgets/style/state/fiber_active_states.dart';
import 'package:fiber_app/src/widgets/style/state/fiber_state_values.dart';
import 'package:fiber_app/src/widgets/style/values/color/fiber_fill.dart';
import 'package:fiber_app/src/widgets/style/values/haptic/fiber_haptic_kind.dart';
import 'package:fiber_app/src/widgets/style/values/shape/fiber_shape.dart';
import 'package:fiber_app/src/widgets/surface/fiber_surface_style.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The values a `FiberPressable` and a `FiberBounceable` draw from a
/// [FiberSurfaceStyle]: each getter is null when the style sets nothing for
/// it, so that the parameter of the widget applies.
@internal
final class StyledSurface {
  /// The style read.
  final FiberSurfaceStyle style;

  /// The values of [style].
  const StyledSurface(this.style);

  /// The color of the background at rest, when the style fills it with a
  /// color.
  Color? get color => switch (style.background?.fill?.normal) {
    final FiberColorFill fill => fill.color,
    _ => null,
  };

  /// The colors laid over the surface by state, from the first overlay of
  /// the feedback.
  FiberStateValues<Color>? get overlay => _first<FiberOverlayFeedback>()?.color;

  /// The color laid over the surface in [states], none at rest.
  Color? overlayIn(FiberActiveStates states) => overlay?.resolve(states);

  /// The outline the surface is cut to at rest.
  FiberShape? get shape => style.shape?.shape?.normal;

  /// The width of the surface.
  double? get width => style.sizing?.width;

  /// The height of the surface.
  double? get height => style.sizing?.height;

  /// The smallest side of the surface, the target of the system the app
  /// runs on when the style keeps it.
  double? get minSize =>
      style.sizing?.isMinTargetKept == true ? ShownTheme.current.family.minTargetOn(ShownTheme.current.platform) : null;

  /// The opacity of the surface once disabled.
  double? get disabledOpacity => style.effects?.opacity?.disabled;

  /// The bounce of the surface, from the first scale of the feedback.
  FiberScaleFeedback? get scale => _first<FiberScaleFeedback>();

  /// The kind of vibration [trigger] plays, null when the rules of the
  /// style leave [trigger] out.
  FiberHapticKind? hapticFor(FiberHapticTrigger trigger) {
    for (final rule in style.haptics?.rules ?? const <FiberHapticRule>[]) {
      if (rule.trigger == trigger) {
        return rule.kind;
      }
    }
    return null;
  }

  /// Whether the style says how the surface vibrates.
  bool get hasHaptics => style.haptics?.rules != null;

  /// The cursor over the surface while it answers, or once disabled when
  /// [isDisabled].
  MouseCursor? cursor({required bool isDisabled}) =>
      style.pointer?.cursor?.resolve(FiberResolveContext(states: FiberActiveStates(isDisabled: isDisabled)));

  T? _first<T extends FiberFeedbackEffect>() {
    for (final effect in style.feedback?.effects ?? const <FiberFeedbackEffect>[]) {
      if (effect is T) {
        return effect;
      }
    }
    return null;
  }
}
