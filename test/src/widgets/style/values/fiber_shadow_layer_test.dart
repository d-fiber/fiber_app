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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberShadowLayer with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );

    // Act
    const second = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberShadowLayer(
        color: Color(0xFF000002),
        fill: FiberFill.none(),
        offset: Offset(2, 2),
        blurRadius: 2,
        spreadRadius: 2,
        blurStyle: BlurStyle.inner,
        blendMode: BlendMode.multiply,
        isInner: false,
        isKnockedOut: false,
        longShadow: FiberLongShadow(angleTurns: 2, length: 2),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberShadowLayer sets and clears color alone', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );

    // Act
    final changed = first.copyWith(color: () => const Color(0xFF000002));
    final cleared = first.copyWith(color: () => null);

    // Assert
    expect(changed.color, const Color(0xFF000002));
    expect(changed.fill, first.fill);
    expect(changed.offset, first.offset);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.spreadRadius, first.spreadRadius);
    expect(changed.blurStyle, first.blurStyle);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isInner, first.isInner);
    expect(changed.isKnockedOut, first.isKnockedOut);
    expect(changed.longShadow, first.longShadow);
    expect(cleared.color, isNull);
  });

  test('merge of FiberShadowLayer takes color from the other when it sets it', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );
    final other = const FiberShadowLayer().copyWith(color: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.color, const Color(0xFF000002));
    expect(merged.fill, first.fill);
    expect(merged.offset, first.offset);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.spreadRadius, first.spreadRadius);
    expect(merged.blurStyle, first.blurStyle);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isInner, first.isInner);
    expect(merged.isKnockedOut, first.isKnockedOut);
    expect(merged.longShadow, first.longShadow);
  });

  test('copyWith of FiberShadowLayer sets and clears fill alone', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );

    // Act
    final changed = first.copyWith(fill: () => const FiberFill.none());
    final cleared = first.copyWith(fill: () => null);

    // Assert
    expect(changed.fill, const FiberFill.none());
    expect(changed.color, first.color);
    expect(changed.offset, first.offset);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.spreadRadius, first.spreadRadius);
    expect(changed.blurStyle, first.blurStyle);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isInner, first.isInner);
    expect(changed.isKnockedOut, first.isKnockedOut);
    expect(changed.longShadow, first.longShadow);
    expect(cleared.fill, isNull);
  });

  test('merge of FiberShadowLayer takes fill from the other when it sets it', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );
    final other = const FiberShadowLayer().copyWith(fill: () => const FiberFill.none());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fill, const FiberFill.none());
    expect(merged.color, first.color);
    expect(merged.offset, first.offset);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.spreadRadius, first.spreadRadius);
    expect(merged.blurStyle, first.blurStyle);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isInner, first.isInner);
    expect(merged.isKnockedOut, first.isKnockedOut);
    expect(merged.longShadow, first.longShadow);
  });

  test('copyWith of FiberShadowLayer sets and clears offset alone', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );

    // Act
    final changed = first.copyWith(offset: () => const Offset(2, 2));
    final cleared = first.copyWith(offset: () => null);

    // Assert
    expect(changed.offset, const Offset(2, 2));
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.spreadRadius, first.spreadRadius);
    expect(changed.blurStyle, first.blurStyle);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isInner, first.isInner);
    expect(changed.isKnockedOut, first.isKnockedOut);
    expect(changed.longShadow, first.longShadow);
    expect(cleared.offset, isNull);
  });

  test('merge of FiberShadowLayer takes offset from the other when it sets it', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );
    final other = const FiberShadowLayer().copyWith(offset: () => const Offset(2, 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.offset, const Offset(2, 2));
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.spreadRadius, first.spreadRadius);
    expect(merged.blurStyle, first.blurStyle);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isInner, first.isInner);
    expect(merged.isKnockedOut, first.isKnockedOut);
    expect(merged.longShadow, first.longShadow);
  });

  test('copyWith of FiberShadowLayer sets and clears blurRadius alone', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );

    // Act
    final changed = first.copyWith(blurRadius: () => 2);
    final cleared = first.copyWith(blurRadius: () => null);

    // Assert
    expect(changed.blurRadius, 2);
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.offset, first.offset);
    expect(changed.spreadRadius, first.spreadRadius);
    expect(changed.blurStyle, first.blurStyle);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isInner, first.isInner);
    expect(changed.isKnockedOut, first.isKnockedOut);
    expect(changed.longShadow, first.longShadow);
    expect(cleared.blurRadius, isNull);
  });

  test('merge of FiberShadowLayer takes blurRadius from the other when it sets it', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );
    final other = const FiberShadowLayer().copyWith(blurRadius: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.blurRadius, 2);
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.offset, first.offset);
    expect(merged.spreadRadius, first.spreadRadius);
    expect(merged.blurStyle, first.blurStyle);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isInner, first.isInner);
    expect(merged.isKnockedOut, first.isKnockedOut);
    expect(merged.longShadow, first.longShadow);
  });

  test('copyWith of FiberShadowLayer sets and clears spreadRadius alone', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );

    // Act
    final changed = first.copyWith(spreadRadius: () => 2);
    final cleared = first.copyWith(spreadRadius: () => null);

    // Assert
    expect(changed.spreadRadius, 2);
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.offset, first.offset);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.blurStyle, first.blurStyle);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isInner, first.isInner);
    expect(changed.isKnockedOut, first.isKnockedOut);
    expect(changed.longShadow, first.longShadow);
    expect(cleared.spreadRadius, isNull);
  });

  test('merge of FiberShadowLayer takes spreadRadius from the other when it sets it', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );
    final other = const FiberShadowLayer().copyWith(spreadRadius: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.spreadRadius, 2);
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.offset, first.offset);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.blurStyle, first.blurStyle);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isInner, first.isInner);
    expect(merged.isKnockedOut, first.isKnockedOut);
    expect(merged.longShadow, first.longShadow);
  });

  test('copyWith of FiberShadowLayer sets and clears blurStyle alone', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );

    // Act
    final changed = first.copyWith(blurStyle: () => BlurStyle.inner);
    final cleared = first.copyWith(blurStyle: () => null);

    // Assert
    expect(changed.blurStyle, BlurStyle.inner);
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.offset, first.offset);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.spreadRadius, first.spreadRadius);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isInner, first.isInner);
    expect(changed.isKnockedOut, first.isKnockedOut);
    expect(changed.longShadow, first.longShadow);
    expect(cleared.blurStyle, isNull);
  });

  test('merge of FiberShadowLayer takes blurStyle from the other when it sets it', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );
    final other = const FiberShadowLayer().copyWith(blurStyle: () => BlurStyle.inner);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.blurStyle, BlurStyle.inner);
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.offset, first.offset);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.spreadRadius, first.spreadRadius);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isInner, first.isInner);
    expect(merged.isKnockedOut, first.isKnockedOut);
    expect(merged.longShadow, first.longShadow);
  });

  test('copyWith of FiberShadowLayer sets and clears blendMode alone', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );

    // Act
    final changed = first.copyWith(blendMode: () => BlendMode.multiply);
    final cleared = first.copyWith(blendMode: () => null);

    // Assert
    expect(changed.blendMode, BlendMode.multiply);
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.offset, first.offset);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.spreadRadius, first.spreadRadius);
    expect(changed.blurStyle, first.blurStyle);
    expect(changed.isInner, first.isInner);
    expect(changed.isKnockedOut, first.isKnockedOut);
    expect(changed.longShadow, first.longShadow);
    expect(cleared.blendMode, isNull);
  });

  test('merge of FiberShadowLayer takes blendMode from the other when it sets it', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );
    final other = const FiberShadowLayer().copyWith(blendMode: () => BlendMode.multiply);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.blendMode, BlendMode.multiply);
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.offset, first.offset);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.spreadRadius, first.spreadRadius);
    expect(merged.blurStyle, first.blurStyle);
    expect(merged.isInner, first.isInner);
    expect(merged.isKnockedOut, first.isKnockedOut);
    expect(merged.longShadow, first.longShadow);
  });

  test('copyWith of FiberShadowLayer sets and clears isInner alone', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );

    // Act
    final changed = first.copyWith(isInner: () => false);
    final cleared = first.copyWith(isInner: () => null);

    // Assert
    expect(changed.isInner, false);
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.offset, first.offset);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.spreadRadius, first.spreadRadius);
    expect(changed.blurStyle, first.blurStyle);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isKnockedOut, first.isKnockedOut);
    expect(changed.longShadow, first.longShadow);
    expect(cleared.isInner, isNull);
  });

  test('merge of FiberShadowLayer takes isInner from the other when it sets it', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );
    final other = const FiberShadowLayer().copyWith(isInner: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isInner, false);
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.offset, first.offset);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.spreadRadius, first.spreadRadius);
    expect(merged.blurStyle, first.blurStyle);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isKnockedOut, first.isKnockedOut);
    expect(merged.longShadow, first.longShadow);
  });

  test('copyWith of FiberShadowLayer sets and clears isKnockedOut alone', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );

    // Act
    final changed = first.copyWith(isKnockedOut: () => false);
    final cleared = first.copyWith(isKnockedOut: () => null);

    // Assert
    expect(changed.isKnockedOut, false);
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.offset, first.offset);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.spreadRadius, first.spreadRadius);
    expect(changed.blurStyle, first.blurStyle);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isInner, first.isInner);
    expect(changed.longShadow, first.longShadow);
    expect(cleared.isKnockedOut, isNull);
  });

  test('merge of FiberShadowLayer takes isKnockedOut from the other when it sets it', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );
    final other = const FiberShadowLayer().copyWith(isKnockedOut: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isKnockedOut, false);
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.offset, first.offset);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.spreadRadius, first.spreadRadius);
    expect(merged.blurStyle, first.blurStyle);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isInner, first.isInner);
    expect(merged.longShadow, first.longShadow);
  });

  test('copyWith of FiberShadowLayer sets and clears longShadow alone', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );

    // Act
    final changed = first.copyWith(longShadow: () => const FiberLongShadow(angleTurns: 2, length: 2));
    final cleared = first.copyWith(longShadow: () => null);

    // Assert
    expect(changed.longShadow, const FiberLongShadow(angleTurns: 2, length: 2));
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.offset, first.offset);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.spreadRadius, first.spreadRadius);
    expect(changed.blurStyle, first.blurStyle);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isInner, first.isInner);
    expect(changed.isKnockedOut, first.isKnockedOut);
    expect(cleared.longShadow, isNull);
  });

  test('merge of FiberShadowLayer takes longShadow from the other when it sets it', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );
    final other = const FiberShadowLayer().copyWith(longShadow: () => const FiberLongShadow(angleTurns: 2, length: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.longShadow, const FiberLongShadow(angleTurns: 2, length: 2));
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.offset, first.offset);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.spreadRadius, first.spreadRadius);
    expect(merged.blurStyle, first.blurStyle);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isInner, first.isInner);
    expect(merged.isKnockedOut, first.isKnockedOut);
  });

  test('merge of FiberShadowLayer keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberShadowLayer(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      offset: Offset(1, 1),
      blurRadius: 1,
      spreadRadius: 1,
      blurStyle: BlurStyle.normal,
      blendMode: BlendMode.srcOver,
      isInner: true,
      isKnockedOut: true,
      longShadow: FiberLongShadow(angleTurns: 1, length: 1),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
