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

/// A rectangle with each corner of its own kind: round, squircle, bevel,
/// scoop, notch, superellipse or square, as `corner-shape` of CSS.
final class CornersShape extends Shape {
  /// The corner at the top, on the side the reading starts from.
  final Corner? topStart;

  /// The corner at the top, on the side the reading ends at.
  final Corner? topEnd;

  /// The corner at the bottom, on the side the reading starts from.
  final Corner? bottomStart;

  /// The corner at the bottom, on the side the reading ends at.
  final Corner? bottomEnd;

  /// A rectangle with these corners; a corner left null is square.
  const CornersShape({this.topStart, this.topEnd, this.bottomStart, this.bottomEnd});

  /// [corner] at all four corners.
  const CornersShape.all(Corner corner) : topStart = corner, topEnd = corner, bottomStart = corner, bottomEnd = corner;

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) {
    final isRtl = textDirection == TextDirection.rtl;
    final topLeft = isRtl ? topEnd : topStart;
    final topRight = isRtl ? topStart : topEnd;
    final bottomRight = isRtl ? bottomStart : bottomEnd;
    final bottomLeft = isRtl ? bottomEnd : bottomStart;
    return _cornersPath(
      rect: rect,
      corners: <Corner?>[topLeft, topRight, bottomRight, bottomLeft]
          .map(
            (corner) => _Corner(
              kind: corner?.kind ?? CornerKind.square,
              radius: corner?.radius ?? 0,
              smoothing: corner?.smoothing ?? 0,
            ),
          )
          .toList(),
    );
  }

  /// This shape with the corners given changed; a function given sets its
  /// corner, to null too.
  CornersShape copyWith({
    Corner? Function()? topStart,
    Corner? Function()? topEnd,
    Corner? Function()? bottomStart,
    Corner? Function()? bottomEnd,
  }) => CornersShape(
    topStart: topStart == null ? this.topStart : topStart(),
    topEnd: topEnd == null ? this.topEnd : topEnd(),
    bottomStart: bottomStart == null ? this.bottomStart : bottomStart(),
    bottomEnd: bottomEnd == null ? this.bottomEnd : bottomEnd(),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'topStart', value: topStart)
    ..value(name: 'topEnd', value: topEnd)
    ..value(name: 'bottomStart', value: bottomStart)
    ..value(name: 'bottomEnd', value: bottomEnd);
}
