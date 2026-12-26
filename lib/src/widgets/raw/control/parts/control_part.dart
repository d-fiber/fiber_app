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

import 'package:fiber_app/src/values/design/color/fill.dart';
import 'package:fiber_app/src/widgets/facets/box/background/background_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/sizing/sizing_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/motion_facet.dart';
import 'package:fiber_app/src/widgets/raw/control/styles/control_part_style.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/states.dart';
import 'package:fiber_app/src/widgets/surface/raw_surface.dart';
import 'package:fiber_app/src/widgets/surface/surface_style.dart';
import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart';

/// A part of a control, such as the track or the thumb of a switch, drawn by a [RawSurface] from its style.
///
/// What the part leaves unset comes from the indicator of the control: [size] when the part has no sizing, [fill]
/// when it has no background. The part follows the layers of the control, checked, selected or mixed, and its colors
/// and its outline move as the [motion] of the control says.
@internal
final class ControlPart extends StatelessWidget {
  /// The style of the part, when the control gives one.
  final ControlPartStyle? style;

  /// The size of the part when its style gives no sizing.
  final Size? size;

  /// The fill of the part when its style gives no background.
  final States<Fill>? fill;

  /// How the part moves from one state to the next.
  final MotionFacet? motion;

  /// Whether the control answers.
  final bool isEnabled;

  /// Whether the control is checked, such as a switch turned on.
  final bool isChecked;

  /// Whether the control is selected, such as the radio button of the choice made.
  final bool isSelected;

  /// Whether the control shows a mixed value.
  final bool isIndeterminate;

  /// A part drawn from [style].
  const ControlPart({
    required this.style,
    required this.motion,
    super.key,
    this.size,
    this.fill,
    this.isEnabled = true,
    this.isChecked = false,
    this.isSelected = false,
    this.isIndeterminate = false,
  });

  /// The style of the surface that draws the part.
  SurfaceStyle get surfaceStyle {
    final size = this.size;
    final fill = this.fill;
    return SurfaceStyle(
      sizing: style?.sizing ?? (size == null ? null : SizingFacet(width: size.width, height: size.height)),
      shape: style?.shape,
      background: style?.background ?? (fill == null ? null : BackgroundFacet(fill: fill)),
      border: style?.border,
      shadow: style?.shadow,
      motion: motion == null
          ? null
          : MotionFacet(spatial: motion?.spatial, effects: motion?.effects, properties: motion?.properties),
    );
  }

  @override
  Widget build(BuildContext context) => RawSurface(
    style: surfaceStyle,
    isEnabled: isEnabled,
    isChecked: isChecked,
    isSelected: isSelected,
    isIndeterminate: isIndeterminate,
    child: const SizedBox.shrink(),
  );
}
