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

import 'package:fiber_app/src/widgets/facets/box/background/background_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/background/has_background.dart';
import 'package:fiber_app/src/widgets/facets/box/border/border_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/border/has_border.dart';
import 'package:fiber_app/src/widgets/facets/box/shadow/has_shadow.dart';
import 'package:fiber_app/src/widgets/facets/box/shadow/shadow_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/shape/has_shape.dart';
import 'package:fiber_app/src/widgets/facets/box/shape/shape_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/sizing/has_sizing.dart';
import 'package:fiber_app/src/widgets/facets/box/sizing/sizing_facet.dart';
import 'package:fiber_app/src/widgets/style/core/style.dart';

/// The style of a part of a control, such as the track, the thumb or the mark of a switch: its size, its outline, its
/// fill, its border and its shadow.
final class ControlPartStyle extends Style with HasSizing, HasShape, HasBackground, HasBorder, HasShadow {
  @override
  final SizingFacet? sizing;

  @override
  final ShapeFacet? shape;

  @override
  final BackgroundFacet? background;

  @override
  final BorderFacet? border;

  @override
  final ShadowFacet? shadow;

  /// A style with the facets given, every other left unset.
  const ControlPartStyle({this.sizing, this.shape, this.background, this.border, this.shadow});

  /// This style with those given changed; a function given sets its facet, to null too.
  ControlPartStyle copyWith({
    SizingFacet? Function()? sizing,
    ShapeFacet? Function()? shape,
    BackgroundFacet? Function()? background,
    BorderFacet? Function()? border,
    ShadowFacet? Function()? shadow,
  }) => ControlPartStyle(
    sizing: sizing == null ? this.sizing : sizing(),
    shape: shape == null ? this.shape : shape(),
    background: background == null ? this.background : background(),
    border: border == null ? this.border : border(),
    shadow: shadow == null ? this.shadow : shadow(),
  );

  /// This style with the facets of [other] merged over it, field by field: a field [other] sets wins, a field it leaves
  /// null keeps this one.
  ControlPartStyle merge(ControlPartStyle? other) => other == null
      ? this
      : ControlPartStyle(
          sizing: sizing?.merge(other.sizing) ?? other.sizing,
          shape: shape?.merge(other.shape) ?? other.shape,
          background: background?.merge(other.background) ?? other.background,
          border: border?.merge(other.border) ?? other.border,
          shadow: shadow?.merge(other.shadow) ?? other.shadow,
        );
}
