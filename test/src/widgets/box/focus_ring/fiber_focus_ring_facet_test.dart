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
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberFocusRingFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Act
    const second = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberFocusRingFacet(
        color: Color(0xFF000002),
        fill: FiberFill.none(),
        width: 2,
        offset: 2,
        shape: FiberPillShape(),
        style: FiberStrokeStyle.none,
        isShownForPointerFocus: false,
        motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        innerColor: Color(0xFF000002),
        innerWidth: 2,
        blurRadius: 2,
        trigger: FiberFocusRingTrigger.within,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberFocusRingFacet sets and clears color alone', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Act
    final changed = first.copyWith(color: () => const Color(0xFF000002));
    final cleared = first.copyWith(color: () => null);

    // Assert
    expect(changed.color, const Color(0xFF000002));
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.offset, first.offset);
    expect(changed.shape, first.shape);
    expect(changed.style, first.style);
    expect(changed.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(changed.motion, first.motion);
    expect(changed.innerColor, first.innerColor);
    expect(changed.innerWidth, first.innerWidth);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.trigger, first.trigger);
    expect(cleared.color, isNull);
  });

  test('merge of FiberFocusRingFacet takes color from the other when it sets it', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );
    final other = const FiberFocusRingFacet().copyWith(color: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.color, const Color(0xFF000002));
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.offset, first.offset);
    expect(merged.shape, first.shape);
    expect(merged.style, first.style);
    expect(merged.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(merged.motion, first.motion);
    expect(merged.innerColor, first.innerColor);
    expect(merged.innerWidth, first.innerWidth);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.trigger, first.trigger);
  });

  test('copyWith of FiberFocusRingFacet sets and clears fill alone', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Act
    final changed = first.copyWith(fill: () => const FiberFill.none());
    final cleared = first.copyWith(fill: () => null);

    // Assert
    expect(changed.fill, const FiberFill.none());
    expect(changed.color, first.color);
    expect(changed.width, first.width);
    expect(changed.offset, first.offset);
    expect(changed.shape, first.shape);
    expect(changed.style, first.style);
    expect(changed.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(changed.motion, first.motion);
    expect(changed.innerColor, first.innerColor);
    expect(changed.innerWidth, first.innerWidth);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.trigger, first.trigger);
    expect(cleared.fill, isNull);
  });

  test('merge of FiberFocusRingFacet takes fill from the other when it sets it', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );
    final other = const FiberFocusRingFacet().copyWith(fill: () => const FiberFill.none());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fill, const FiberFill.none());
    expect(merged.color, first.color);
    expect(merged.width, first.width);
    expect(merged.offset, first.offset);
    expect(merged.shape, first.shape);
    expect(merged.style, first.style);
    expect(merged.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(merged.motion, first.motion);
    expect(merged.innerColor, first.innerColor);
    expect(merged.innerWidth, first.innerWidth);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.trigger, first.trigger);
  });

  test('copyWith of FiberFocusRingFacet sets and clears width alone', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Act
    final changed = first.copyWith(width: () => 2);
    final cleared = first.copyWith(width: () => null);

    // Assert
    expect(changed.width, 2);
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.offset, first.offset);
    expect(changed.shape, first.shape);
    expect(changed.style, first.style);
    expect(changed.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(changed.motion, first.motion);
    expect(changed.innerColor, first.innerColor);
    expect(changed.innerWidth, first.innerWidth);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.trigger, first.trigger);
    expect(cleared.width, isNull);
  });

  test('merge of FiberFocusRingFacet takes width from the other when it sets it', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );
    final other = const FiberFocusRingFacet().copyWith(width: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.width, 2);
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.offset, first.offset);
    expect(merged.shape, first.shape);
    expect(merged.style, first.style);
    expect(merged.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(merged.motion, first.motion);
    expect(merged.innerColor, first.innerColor);
    expect(merged.innerWidth, first.innerWidth);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.trigger, first.trigger);
  });

  test('copyWith of FiberFocusRingFacet sets and clears offset alone', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Act
    final changed = first.copyWith(offset: () => 2);
    final cleared = first.copyWith(offset: () => null);

    // Assert
    expect(changed.offset, 2);
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.shape, first.shape);
    expect(changed.style, first.style);
    expect(changed.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(changed.motion, first.motion);
    expect(changed.innerColor, first.innerColor);
    expect(changed.innerWidth, first.innerWidth);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.trigger, first.trigger);
    expect(cleared.offset, isNull);
  });

  test('merge of FiberFocusRingFacet takes offset from the other when it sets it', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );
    final other = const FiberFocusRingFacet().copyWith(offset: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.offset, 2);
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.shape, first.shape);
    expect(merged.style, first.style);
    expect(merged.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(merged.motion, first.motion);
    expect(merged.innerColor, first.innerColor);
    expect(merged.innerWidth, first.innerWidth);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.trigger, first.trigger);
  });

  test('copyWith of FiberFocusRingFacet sets and clears shape alone', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Act
    final changed = first.copyWith(shape: () => const FiberPillShape());
    final cleared = first.copyWith(shape: () => null);

    // Assert
    expect(changed.shape, const FiberPillShape());
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.offset, first.offset);
    expect(changed.style, first.style);
    expect(changed.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(changed.motion, first.motion);
    expect(changed.innerColor, first.innerColor);
    expect(changed.innerWidth, first.innerWidth);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.trigger, first.trigger);
    expect(cleared.shape, isNull);
  });

  test('merge of FiberFocusRingFacet takes shape from the other when it sets it', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );
    final other = const FiberFocusRingFacet().copyWith(shape: () => const FiberPillShape());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shape, const FiberPillShape());
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.offset, first.offset);
    expect(merged.style, first.style);
    expect(merged.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(merged.motion, first.motion);
    expect(merged.innerColor, first.innerColor);
    expect(merged.innerWidth, first.innerWidth);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.trigger, first.trigger);
  });

  test('copyWith of FiberFocusRingFacet sets and clears style alone', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Act
    final changed = first.copyWith(style: () => FiberStrokeStyle.none);
    final cleared = first.copyWith(style: () => null);

    // Assert
    expect(changed.style, FiberStrokeStyle.none);
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.offset, first.offset);
    expect(changed.shape, first.shape);
    expect(changed.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(changed.motion, first.motion);
    expect(changed.innerColor, first.innerColor);
    expect(changed.innerWidth, first.innerWidth);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.trigger, first.trigger);
    expect(cleared.style, isNull);
  });

  test('merge of FiberFocusRingFacet takes style from the other when it sets it', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );
    final other = const FiberFocusRingFacet().copyWith(style: () => FiberStrokeStyle.none);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.style, FiberStrokeStyle.none);
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.offset, first.offset);
    expect(merged.shape, first.shape);
    expect(merged.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(merged.motion, first.motion);
    expect(merged.innerColor, first.innerColor);
    expect(merged.innerWidth, first.innerWidth);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.trigger, first.trigger);
  });

  test('copyWith of FiberFocusRingFacet sets and clears isShownForPointerFocus alone', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Act
    final changed = first.copyWith(isShownForPointerFocus: () => false);
    final cleared = first.copyWith(isShownForPointerFocus: () => null);

    // Assert
    expect(changed.isShownForPointerFocus, false);
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.offset, first.offset);
    expect(changed.shape, first.shape);
    expect(changed.style, first.style);
    expect(changed.motion, first.motion);
    expect(changed.innerColor, first.innerColor);
    expect(changed.innerWidth, first.innerWidth);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.trigger, first.trigger);
    expect(cleared.isShownForPointerFocus, isNull);
  });

  test('merge of FiberFocusRingFacet takes isShownForPointerFocus from the other when it sets it', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );
    final other = const FiberFocusRingFacet().copyWith(isShownForPointerFocus: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isShownForPointerFocus, false);
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.offset, first.offset);
    expect(merged.shape, first.shape);
    expect(merged.style, first.style);
    expect(merged.motion, first.motion);
    expect(merged.innerColor, first.innerColor);
    expect(merged.innerWidth, first.innerWidth);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.trigger, first.trigger);
  });

  test('copyWith of FiberFocusRingFacet sets and clears motion alone', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Act
    final changed = first.copyWith(motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.offset, first.offset);
    expect(changed.shape, first.shape);
    expect(changed.style, first.style);
    expect(changed.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(changed.innerColor, first.innerColor);
    expect(changed.innerWidth, first.innerWidth);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.trigger, first.trigger);
    expect(cleared.motion, isNull);
  });

  test('merge of FiberFocusRingFacet takes motion from the other when it sets it', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );
    final other = const FiberFocusRingFacet().copyWith(
      motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.offset, first.offset);
    expect(merged.shape, first.shape);
    expect(merged.style, first.style);
    expect(merged.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(merged.innerColor, first.innerColor);
    expect(merged.innerWidth, first.innerWidth);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.trigger, first.trigger);
  });

  test('copyWith of FiberFocusRingFacet sets and clears innerColor alone', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Act
    final changed = first.copyWith(innerColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(innerColor: () => null);

    // Assert
    expect(changed.innerColor, const Color(0xFF000002));
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.offset, first.offset);
    expect(changed.shape, first.shape);
    expect(changed.style, first.style);
    expect(changed.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(changed.motion, first.motion);
    expect(changed.innerWidth, first.innerWidth);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.trigger, first.trigger);
    expect(cleared.innerColor, isNull);
  });

  test('merge of FiberFocusRingFacet takes innerColor from the other when it sets it', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );
    final other = const FiberFocusRingFacet().copyWith(innerColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.innerColor, const Color(0xFF000002));
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.offset, first.offset);
    expect(merged.shape, first.shape);
    expect(merged.style, first.style);
    expect(merged.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(merged.motion, first.motion);
    expect(merged.innerWidth, first.innerWidth);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.trigger, first.trigger);
  });

  test('copyWith of FiberFocusRingFacet sets and clears innerWidth alone', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Act
    final changed = first.copyWith(innerWidth: () => 2);
    final cleared = first.copyWith(innerWidth: () => null);

    // Assert
    expect(changed.innerWidth, 2);
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.offset, first.offset);
    expect(changed.shape, first.shape);
    expect(changed.style, first.style);
    expect(changed.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(changed.motion, first.motion);
    expect(changed.innerColor, first.innerColor);
    expect(changed.blurRadius, first.blurRadius);
    expect(changed.trigger, first.trigger);
    expect(cleared.innerWidth, isNull);
  });

  test('merge of FiberFocusRingFacet takes innerWidth from the other when it sets it', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );
    final other = const FiberFocusRingFacet().copyWith(innerWidth: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.innerWidth, 2);
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.offset, first.offset);
    expect(merged.shape, first.shape);
    expect(merged.style, first.style);
    expect(merged.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(merged.motion, first.motion);
    expect(merged.innerColor, first.innerColor);
    expect(merged.blurRadius, first.blurRadius);
    expect(merged.trigger, first.trigger);
  });

  test('copyWith of FiberFocusRingFacet sets and clears blurRadius alone', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Act
    final changed = first.copyWith(blurRadius: () => 2);
    final cleared = first.copyWith(blurRadius: () => null);

    // Assert
    expect(changed.blurRadius, 2);
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.offset, first.offset);
    expect(changed.shape, first.shape);
    expect(changed.style, first.style);
    expect(changed.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(changed.motion, first.motion);
    expect(changed.innerColor, first.innerColor);
    expect(changed.innerWidth, first.innerWidth);
    expect(changed.trigger, first.trigger);
    expect(cleared.blurRadius, isNull);
  });

  test('merge of FiberFocusRingFacet takes blurRadius from the other when it sets it', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );
    final other = const FiberFocusRingFacet().copyWith(blurRadius: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.blurRadius, 2);
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.offset, first.offset);
    expect(merged.shape, first.shape);
    expect(merged.style, first.style);
    expect(merged.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(merged.motion, first.motion);
    expect(merged.innerColor, first.innerColor);
    expect(merged.innerWidth, first.innerWidth);
    expect(merged.trigger, first.trigger);
  });

  test('copyWith of FiberFocusRingFacet sets and clears trigger alone', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Act
    final changed = first.copyWith(trigger: () => FiberFocusRingTrigger.within);
    final cleared = first.copyWith(trigger: () => null);

    // Assert
    expect(changed.trigger, FiberFocusRingTrigger.within);
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(changed.width, first.width);
    expect(changed.offset, first.offset);
    expect(changed.shape, first.shape);
    expect(changed.style, first.style);
    expect(changed.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(changed.motion, first.motion);
    expect(changed.innerColor, first.innerColor);
    expect(changed.innerWidth, first.innerWidth);
    expect(changed.blurRadius, first.blurRadius);
    expect(cleared.trigger, isNull);
  });

  test('merge of FiberFocusRingFacet takes trigger from the other when it sets it', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );
    final other = const FiberFocusRingFacet().copyWith(trigger: () => FiberFocusRingTrigger.within);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.trigger, FiberFocusRingTrigger.within);
    expect(merged.color, first.color);
    expect(merged.fill, first.fill);
    expect(merged.width, first.width);
    expect(merged.offset, first.offset);
    expect(merged.shape, first.shape);
    expect(merged.style, first.style);
    expect(merged.isShownForPointerFocus, first.isShownForPointerFocus);
    expect(merged.motion, first.motion);
    expect(merged.innerColor, first.innerColor);
    expect(merged.innerWidth, first.innerWidth);
    expect(merged.blurRadius, first.blurRadius);
  });

  test('merge of FiberFocusRingFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberFocusRingFacet(
      color: Color(0xFF000001),
      fill: FiberFill.color(Color(0xFF000001)),
      width: 1,
      offset: 1,
      shape: FiberRectangleShape(),
      style: FiberStrokeStyle.solid,
      isShownForPointerFocus: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      innerColor: Color(0xFF000001),
      innerWidth: 1,
      blurRadius: 1,
      trigger: FiberFocusRingTrigger.self,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
