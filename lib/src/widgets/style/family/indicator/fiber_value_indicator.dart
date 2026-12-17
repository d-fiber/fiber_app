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

import 'package:fiber_app/src/widgets/style/family/indicator/fiber_value_indicator_visibility.dart';
import 'package:fiber_app/src/widgets/style/values/color/fiber_fill.dart';
import 'package:fiber_app/src/widgets/style/values/shape/fiber_shape.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The bubble that shows the value of a slider above its thumb.
///
/// ```dart
/// FiberValueIndicator(background: FiberFill.color(primary), visibility: FiberValueIndicatorVisibility.onDrag);
/// ```
final class FiberValueIndicator with Parity {
  /// The outline of the bubble.
  final FiberShape? shape;

  /// What the bubble is painted with.
  final FiberFill? background;

  /// The style of the value.
  final TextStyle? textStyle;

  /// When the bubble shows.
  final FiberValueIndicatorVisibility? visibility;

  /// Each value left unset unless given.
  const FiberValueIndicator({this.shape, this.background, this.textStyle, this.visibility});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberValueIndicator copyWith({
    FiberShape? Function()? shape,
    FiberFill? Function()? background,
    TextStyle? Function()? textStyle,
    FiberValueIndicatorVisibility? Function()? visibility,
  }) => FiberValueIndicator(
    shape: shape == null ? this.shape : shape(),
    background: background == null ? this.background : background(),
    textStyle: textStyle == null ? this.textStyle : textStyle(),
    visibility: visibility == null ? this.visibility : visibility(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberValueIndicator merge(FiberValueIndicator? other) => other == null
      ? this
      : FiberValueIndicator(
          shape: other.shape ?? shape,
          background: other.background ?? background,
          textStyle: other.textStyle ?? textStyle,
          visibility: other.visibility ?? visibility,
        );

  @override
  void props(ParityProps props) => props
    ..value('shape', shape)
    ..value('background', background)
    ..value('textStyle', textStyle)
    ..value('visibility', visibility);
}
