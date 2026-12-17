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

import 'package:fiber_app/src/widgets/style/values/shadow/fiber_shadow_layers.dart';
import 'package:fiber_app/src/widgets/style/values/shape/fiber_shape.dart';
import 'package:fiber_app/src/widgets/style/values/stroke/fiber_border_side.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The look of the magnifier that shows over the text of a field while the cursor is dragged.
///
/// ```dart
/// FiberMagnifierStyle(size: Size(80, 40), zoom: 1.25);
/// ```
final class FiberMagnifierStyle with Parity {
  /// The size of the magnifier.
  final Size? size;

  /// How much the text grows in the magnifier.
  final double? zoom;

  /// The outline of the magnifier.
  final FiberShape? shape;

  /// The border of the magnifier.
  final FiberBorderSide? border;

  /// The shadows of the magnifier.
  final FiberShadowLayers? shadow;

  /// How far the magnifier sits from the finger.
  final Offset? offset;

  /// Each value left unset unless given.
  const FiberMagnifierStyle({this.size, this.zoom, this.shape, this.border, this.shadow, this.offset});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberMagnifierStyle copyWith({
    Size? Function()? size,
    double? Function()? zoom,
    FiberShape? Function()? shape,
    FiberBorderSide? Function()? border,
    FiberShadowLayers? Function()? shadow,
    Offset? Function()? offset,
  }) => FiberMagnifierStyle(
    size: size == null ? this.size : size(),
    zoom: zoom == null ? this.zoom : zoom(),
    shape: shape == null ? this.shape : shape(),
    border: border == null ? this.border : border(),
    shadow: shadow == null ? this.shadow : shadow(),
    offset: offset == null ? this.offset : offset(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberMagnifierStyle merge(FiberMagnifierStyle? other) => other == null
      ? this
      : FiberMagnifierStyle(
          size: other.size ?? size,
          zoom: other.zoom ?? zoom,
          shape: other.shape ?? shape,
          border: other.border ?? border,
          shadow: other.shadow ?? shadow,
          offset: other.offset ?? offset,
        );

  @override
  void props(ParityProps props) => props
    ..value('size', size)
    ..value('zoom', zoom)
    ..value('shape', shape)
    ..value('border', border)
    ..value('shadow', shadow)
    ..value('offset', offset);
}
