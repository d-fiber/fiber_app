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

/// A tab whose foot flares out into the bar under it with two concave
/// corners, as the tabs of a browser or of a folder.
final class FlaredShape extends Shape {
  /// The edge that flares into the bar, the bottom when null.
  final Edge? edge;

  /// The radius of the two corners away from the flare.
  final double? radius;

  /// The radius of the two concave flares.
  final double? flareRadius;

  /// A tab that flares at [edge].
  const FlaredShape({this.edge, this.radius, this.flareRadius});

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) {
    final edge = this.edge ?? Edge.bottom;
    final isRtl = textDirection == TextDirection.rtl;
    final turns = switch (edge) {
      Edge.bottom => 0,
      Edge.top => 2,
      Edge.start => isRtl ? 3 : 1,
      Edge.end => isRtl ? 1 : 3,
    };
    final isTurned = turns.isOdd;
    final frame = Rect.fromLTWH(0, 0, isTurned ? rect.height : rect.width, isTurned ? rect.width : rect.height);
    final flare = math.min(flareRadius ?? 0, math.min(frame.width / 4, frame.height / 2));
    final corner = math.min(radius ?? 0, math.min((frame.width - 2 * flare) / 2, frame.height - flare));
    final left = frame.left + flare;
    final right = frame.right - flare;
    final path = Path()
      ..moveTo(frame.left, frame.bottom)
      ..arcToPoint(Offset(left, frame.bottom - flare), radius: Radius.circular(flare), clockwise: false)
      ..lineTo(left, frame.top + corner)
      ..arcToPoint(Offset(left + corner, frame.top), radius: Radius.circular(corner))
      ..lineTo(right - corner, frame.top)
      ..arcToPoint(Offset(right, frame.top + corner), radius: Radius.circular(corner))
      ..lineTo(right, frame.bottom - flare)
      ..arcToPoint(Offset(frame.right, frame.bottom), radius: Radius.circular(flare), clockwise: false)
      ..close();
    final matrix = Matrix4.identity()
      ..translateByDouble(rect.center.dx, rect.center.dy, 0, 1)
      ..rotateZ(turns * math.pi / 2)
      ..translateByDouble(-frame.center.dx, -frame.center.dy, 0, 1);
    return path.transform(matrix.storage);
  }

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  FlaredShape copyWith({Edge? Function()? edge, double? Function()? radius, double? Function()? flareRadius}) =>
      FlaredShape(
        edge: edge == null ? this.edge : edge(),
        radius: radius == null ? this.radius : radius(),
        flareRadius: flareRadius == null ? this.flareRadius : flareRadius(),
      );

  @override
  void props(ParityProps props) => props
    ..value(name: 'edge', value: edge)
    ..value(name: 'radius', value: radius)
    ..value(name: 'flareRadius', value: flareRadius);
}
