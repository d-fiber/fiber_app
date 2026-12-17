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

import 'package:fiber_app/src/widgets/style/box/border/fiber_border_image.dart';
import 'package:fiber_app/src/widgets/style/context/fiber_states.dart';
import 'package:fiber_app/src/widgets/style/values/stroke/fiber_border_sides.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The border of a widget, per state: each side its own, solid, dashed or dotted, a color or a gradient.
///
/// ```dart
/// FiberBorderFacet(sides: FiberStates<FiberBorderSides>(
///   normal: FiberBorderSides.all(FiberBorderSide(fill: FiberFill.color(border), width: 1)),
///   focused: FiberBorderSides.all(FiberBorderSide(fill: FiberFill.color(primary), width: 2)),
/// ));
/// ```
final class FiberBorderFacet with Parity {
  /// The sides of the border, per state.
  final FiberStates<FiberBorderSides>? sides;

  /// Whether the border is painted over the content, rather than under it.
  final bool? isPaintedOverContent;

  /// The space between the widget and its border, such as a ring around a selected avatar.
  final double? offset;

  /// More borders drawn around the first one, from the inside out.
  final List<FiberBorderSides>? rings;

  /// An image or a gradient cut into a border, in place of the sides.
  final FiberBorderImage? image;

  /// Each value left unset unless given.
  const FiberBorderFacet({this.sides, this.isPaintedOverContent, this.offset, this.rings, this.image});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberBorderFacet copyWith({
    FiberStates<FiberBorderSides>? Function()? sides,
    bool? Function()? isPaintedOverContent,
    double? Function()? offset,
    List<FiberBorderSides>? Function()? rings,
    FiberBorderImage? Function()? image,
  }) => FiberBorderFacet(
    sides: sides == null ? this.sides : sides(),
    isPaintedOverContent: isPaintedOverContent == null ? this.isPaintedOverContent : isPaintedOverContent(),
    offset: offset == null ? this.offset : offset(),
    rings: rings == null ? this.rings : rings(),
    image: image == null ? this.image : image(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberBorderFacet merge(FiberBorderFacet? other) => other == null
      ? this
      : FiberBorderFacet(
          sides: other.sides ?? sides,
          isPaintedOverContent: other.isPaintedOverContent ?? isPaintedOverContent,
          offset: other.offset ?? offset,
          rings: other.rings ?? rings,
          image: other.image ?? image,
        );

  @override
  void props(ParityProps props) => props
    ..value('sides', sides)
    ..value('isPaintedOverContent', isPaintedOverContent)
    ..value('offset', offset)
    ..value('rings', rings)
    ..value('image', image);
}
