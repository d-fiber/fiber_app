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

/// Two shapes combined into one: together, one cut out of the other, their
/// overlap, or all but their overlap.
final class CombinedShape extends Shape {
  /// The first shape, which fills the widget.
  final Shape first;

  /// The second shape.
  final Shape second;

  /// The size of the second shape, the size of the widget when null.
  final Size? secondSize;

  /// Where the second shape sits, in the center when null.
  final AlignmentGeometry? secondAlignment;

  /// How the two shapes combine.
  final ShapeOperation operation;

  /// [first] and [second] combined by [operation].
  const CombinedShape({
    required this.first,
    required this.second,
    required this.operation,
    this.secondSize,
    this.secondAlignment,
  });

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) {
    final size = secondSize ?? rect.size;
    final secondRect = (secondAlignment ?? Alignment.center).resolve(textDirection).inscribe(size, rect);
    return Path.combine(
      switch (operation) {
        ShapeOperation.union => PathOperation.union,
        ShapeOperation.subtract => PathOperation.difference,
        ShapeOperation.intersect => PathOperation.intersect,
        ShapeOperation.xor => PathOperation.xor,
      },
      first.pathOf(rect: rect, textDirection: textDirection),
      second.pathOf(rect: secondRect, textDirection: textDirection),
    );
  }

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  CombinedShape copyWith({
    Shape? first,
    Shape? second,
    ShapeOperation? operation,
    Size? Function()? secondSize,
    AlignmentGeometry? Function()? secondAlignment,
  }) => CombinedShape(
    first: first ?? this.first,
    second: second ?? this.second,
    operation: operation ?? this.operation,
    secondSize: secondSize == null ? this.secondSize : secondSize(),
    secondAlignment: secondAlignment == null ? this.secondAlignment : secondAlignment(),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'first', value: first)
    ..value(name: 'second', value: second)
    ..value(name: 'secondSize', value: secondSize)
    ..value(name: 'secondAlignment', value: secondAlignment)
    ..value(name: 'operation', value: operation);
}
