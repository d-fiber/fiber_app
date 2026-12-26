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

/// A rectangle with each corner cut by a straight line.
final class BeveledShape extends Shape {
  /// How far each cut reaches along the two sides of its corner.
  final BorderRadiusGeometry cut;

  /// A rectangle with corners cut by [cut].
  const BeveledShape(this.cut);

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) =>
      toBorder().getOuterPath(rect, textDirection: textDirection);

  @override
  OutlinedBorder toBorder([BorderSide side = BorderSide.none]) => BeveledRectangleBorder(side: side, borderRadius: cut);

  @override
  Shape blendWith({required Shape other, required double t}) => switch (other) {
    BeveledShape(cut: final to) => BeveledShape(BorderRadiusGeometry.lerp(cut, to, t) ?? to),
    _ => super.blendWith(other: other, t: t),
  };

  @override
  void props(ParityProps props) => props.value(name: 'cut', value: cut);
}
