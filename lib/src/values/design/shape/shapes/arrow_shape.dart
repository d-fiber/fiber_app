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

part of '../shape.dart';

/// A rounded rectangle with an arrow on one edge, as a tooltip or a bubble
/// of a chat.
final class ArrowShape extends Shape {
  /// The edge the arrow points out of.
  final Edge edge;

  /// The size, the tip and the place of the arrow; 12 wide and 6 high,
  /// centered, when null.
  final Arrow? arrow;

  /// The radius of the corners of the body.
  final double? radius;

  /// A body with an arrow out of [edge].
  const ArrowShape({required this.edge, this.arrow, this.radius});

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) {
    final arrow = this.arrow;
    final height = arrow?.height ?? 6;
    final width = arrow?.width ?? 12;
    final isRtl = textDirection == TextDirection.rtl;
    final position = arrow?.position ?? 0.5;
    final side = switch (edge) {
      Edge.top => _Side.top,
      Edge.bottom => _Side.bottom,
      Edge.start => isRtl ? _Side.right : _Side.left,
      Edge.end => isRtl ? _Side.left : _Side.right,
    };
    final body = switch (side) {
      _Side.top => Rect.fromLTRB(rect.left, rect.top + height, rect.right, rect.bottom),
      _Side.bottom => Rect.fromLTRB(rect.left, rect.top, rect.right, rect.bottom - height),
      _Side.left => Rect.fromLTRB(rect.left + height, rect.top, rect.right, rect.bottom),
      _Side.right => Rect.fromLTRB(rect.left, rect.top, rect.right - height, rect.bottom),
    };
    final along = side == _Side.top || side == _Side.bottom
        ? body.left + body.width * (isRtl ? 1 - position : position)
        : body.top + body.height * position;
    final triangle = switch (side) {
      _Side.top => <Offset>[
        Offset(along - width / 2, body.top),
        Offset(along, rect.top),
        Offset(along + width / 2, body.top),
      ],
      _Side.bottom => <Offset>[
        Offset(along + width / 2, body.bottom),
        Offset(along, rect.bottom),
        Offset(along - width / 2, body.bottom),
      ],
      _Side.left => <Offset>[
        Offset(body.left, along + width / 2),
        Offset(rect.left, along),
        Offset(body.left, along - width / 2),
      ],
      _Side.right => <Offset>[
        Offset(body.right, along - width / 2),
        Offset(rect.right, along),
        Offset(body.right, along + width / 2),
      ],
    };
    final tipRadius = arrow?.radius ?? 0;
    final tipRounding = tipRadius <= 0 ? 0.0 : math.min(1, tipRadius / (width / 2)).toDouble();
    final bodyPath = Path()..addRRect(RRect.fromRectAndRadius(body, Radius.circular(radius ?? 0)));
    return Path.combine(
      PathOperation.union,
      bodyPath,
      roundedPolygon(vertices: triangle, roundings: <double>[0, tipRounding, 0]),
    );
  }

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  ArrowShape copyWith({Edge? edge, Arrow? Function()? arrow, double? Function()? radius}) => ArrowShape(
    edge: edge ?? this.edge,
    arrow: arrow == null ? this.arrow : arrow(),
    radius: radius == null ? this.radius : radius(),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'edge', value: edge)
    ..value(name: 'arrow', value: arrow)
    ..value(name: 'radius', value: radius);
}
