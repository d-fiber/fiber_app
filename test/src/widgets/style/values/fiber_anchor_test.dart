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
  test('two FiberAnchor with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );

    // Act
    const second = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberAnchor(
        targetAnchor: Alignment.topLeft,
        followerAnchor: Alignment.topLeft,
        offset: FiberOffset(dx: 2, dy: 2),
        isFlippedWhenClipped: false,
        isShiftedToFit: false,
        screenMargin: EdgeInsets.all(2),
        isWidthMatched: false,
        fallbacks: <FiberPlacement>[FiberPlacement.endBottom],
        isSizeLimitedToAvailable: false,
        isHiddenWhenTargetHidden: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberAnchor sets and clears targetAnchor alone', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );

    // Act
    final changed = first.copyWith(targetAnchor: () => Alignment.topLeft);
    final cleared = first.copyWith(targetAnchor: () => null);

    // Assert
    expect(changed.targetAnchor, Alignment.topLeft);
    expect(changed.followerAnchor, first.followerAnchor);
    expect(changed.offset, first.offset);
    expect(changed.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(changed.isShiftedToFit, first.isShiftedToFit);
    expect(changed.screenMargin, first.screenMargin);
    expect(changed.isWidthMatched, first.isWidthMatched);
    expect(changed.fallbacks, first.fallbacks);
    expect(changed.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(changed.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
    expect(cleared.targetAnchor, isNull);
  });

  test('merge of FiberAnchor takes targetAnchor from the other when it sets it', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );
    final other = const FiberAnchor().copyWith(targetAnchor: () => Alignment.topLeft);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.targetAnchor, Alignment.topLeft);
    expect(merged.followerAnchor, first.followerAnchor);
    expect(merged.offset, first.offset);
    expect(merged.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(merged.isShiftedToFit, first.isShiftedToFit);
    expect(merged.screenMargin, first.screenMargin);
    expect(merged.isWidthMatched, first.isWidthMatched);
    expect(merged.fallbacks, first.fallbacks);
    expect(merged.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(merged.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
  });

  test('copyWith of FiberAnchor sets and clears followerAnchor alone', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );

    // Act
    final changed = first.copyWith(followerAnchor: () => Alignment.topLeft);
    final cleared = first.copyWith(followerAnchor: () => null);

    // Assert
    expect(changed.followerAnchor, Alignment.topLeft);
    expect(changed.targetAnchor, first.targetAnchor);
    expect(changed.offset, first.offset);
    expect(changed.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(changed.isShiftedToFit, first.isShiftedToFit);
    expect(changed.screenMargin, first.screenMargin);
    expect(changed.isWidthMatched, first.isWidthMatched);
    expect(changed.fallbacks, first.fallbacks);
    expect(changed.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(changed.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
    expect(cleared.followerAnchor, isNull);
  });

  test('merge of FiberAnchor takes followerAnchor from the other when it sets it', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );
    final other = const FiberAnchor().copyWith(followerAnchor: () => Alignment.topLeft);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.followerAnchor, Alignment.topLeft);
    expect(merged.targetAnchor, first.targetAnchor);
    expect(merged.offset, first.offset);
    expect(merged.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(merged.isShiftedToFit, first.isShiftedToFit);
    expect(merged.screenMargin, first.screenMargin);
    expect(merged.isWidthMatched, first.isWidthMatched);
    expect(merged.fallbacks, first.fallbacks);
    expect(merged.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(merged.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
  });

  test('copyWith of FiberAnchor sets and clears offset alone', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );

    // Act
    final changed = first.copyWith(offset: () => const FiberOffset(dx: 2, dy: 2));
    final cleared = first.copyWith(offset: () => null);

    // Assert
    expect(changed.offset, const FiberOffset(dx: 2, dy: 2));
    expect(changed.targetAnchor, first.targetAnchor);
    expect(changed.followerAnchor, first.followerAnchor);
    expect(changed.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(changed.isShiftedToFit, first.isShiftedToFit);
    expect(changed.screenMargin, first.screenMargin);
    expect(changed.isWidthMatched, first.isWidthMatched);
    expect(changed.fallbacks, first.fallbacks);
    expect(changed.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(changed.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
    expect(cleared.offset, isNull);
  });

  test('merge of FiberAnchor takes offset from the other when it sets it', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );
    final other = const FiberAnchor().copyWith(offset: () => const FiberOffset(dx: 2, dy: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.offset, const FiberOffset(dx: 2, dy: 2));
    expect(merged.targetAnchor, first.targetAnchor);
    expect(merged.followerAnchor, first.followerAnchor);
    expect(merged.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(merged.isShiftedToFit, first.isShiftedToFit);
    expect(merged.screenMargin, first.screenMargin);
    expect(merged.isWidthMatched, first.isWidthMatched);
    expect(merged.fallbacks, first.fallbacks);
    expect(merged.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(merged.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
  });

  test('copyWith of FiberAnchor sets and clears isFlippedWhenClipped alone', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );

    // Act
    final changed = first.copyWith(isFlippedWhenClipped: () => false);
    final cleared = first.copyWith(isFlippedWhenClipped: () => null);

    // Assert
    expect(changed.isFlippedWhenClipped, false);
    expect(changed.targetAnchor, first.targetAnchor);
    expect(changed.followerAnchor, first.followerAnchor);
    expect(changed.offset, first.offset);
    expect(changed.isShiftedToFit, first.isShiftedToFit);
    expect(changed.screenMargin, first.screenMargin);
    expect(changed.isWidthMatched, first.isWidthMatched);
    expect(changed.fallbacks, first.fallbacks);
    expect(changed.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(changed.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
    expect(cleared.isFlippedWhenClipped, isNull);
  });

  test('merge of FiberAnchor takes isFlippedWhenClipped from the other when it sets it', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );
    final other = const FiberAnchor().copyWith(isFlippedWhenClipped: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isFlippedWhenClipped, false);
    expect(merged.targetAnchor, first.targetAnchor);
    expect(merged.followerAnchor, first.followerAnchor);
    expect(merged.offset, first.offset);
    expect(merged.isShiftedToFit, first.isShiftedToFit);
    expect(merged.screenMargin, first.screenMargin);
    expect(merged.isWidthMatched, first.isWidthMatched);
    expect(merged.fallbacks, first.fallbacks);
    expect(merged.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(merged.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
  });

  test('copyWith of FiberAnchor sets and clears isShiftedToFit alone', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );

    // Act
    final changed = first.copyWith(isShiftedToFit: () => false);
    final cleared = first.copyWith(isShiftedToFit: () => null);

    // Assert
    expect(changed.isShiftedToFit, false);
    expect(changed.targetAnchor, first.targetAnchor);
    expect(changed.followerAnchor, first.followerAnchor);
    expect(changed.offset, first.offset);
    expect(changed.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(changed.screenMargin, first.screenMargin);
    expect(changed.isWidthMatched, first.isWidthMatched);
    expect(changed.fallbacks, first.fallbacks);
    expect(changed.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(changed.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
    expect(cleared.isShiftedToFit, isNull);
  });

  test('merge of FiberAnchor takes isShiftedToFit from the other when it sets it', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );
    final other = const FiberAnchor().copyWith(isShiftedToFit: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isShiftedToFit, false);
    expect(merged.targetAnchor, first.targetAnchor);
    expect(merged.followerAnchor, first.followerAnchor);
    expect(merged.offset, first.offset);
    expect(merged.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(merged.screenMargin, first.screenMargin);
    expect(merged.isWidthMatched, first.isWidthMatched);
    expect(merged.fallbacks, first.fallbacks);
    expect(merged.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(merged.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
  });

  test('copyWith of FiberAnchor sets and clears screenMargin alone', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );

    // Act
    final changed = first.copyWith(screenMargin: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(screenMargin: () => null);

    // Assert
    expect(changed.screenMargin, const EdgeInsets.all(2));
    expect(changed.targetAnchor, first.targetAnchor);
    expect(changed.followerAnchor, first.followerAnchor);
    expect(changed.offset, first.offset);
    expect(changed.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(changed.isShiftedToFit, first.isShiftedToFit);
    expect(changed.isWidthMatched, first.isWidthMatched);
    expect(changed.fallbacks, first.fallbacks);
    expect(changed.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(changed.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
    expect(cleared.screenMargin, isNull);
  });

  test('merge of FiberAnchor takes screenMargin from the other when it sets it', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );
    final other = const FiberAnchor().copyWith(screenMargin: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.screenMargin, const EdgeInsets.all(2));
    expect(merged.targetAnchor, first.targetAnchor);
    expect(merged.followerAnchor, first.followerAnchor);
    expect(merged.offset, first.offset);
    expect(merged.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(merged.isShiftedToFit, first.isShiftedToFit);
    expect(merged.isWidthMatched, first.isWidthMatched);
    expect(merged.fallbacks, first.fallbacks);
    expect(merged.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(merged.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
  });

  test('copyWith of FiberAnchor sets and clears isWidthMatched alone', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );

    // Act
    final changed = first.copyWith(isWidthMatched: () => false);
    final cleared = first.copyWith(isWidthMatched: () => null);

    // Assert
    expect(changed.isWidthMatched, false);
    expect(changed.targetAnchor, first.targetAnchor);
    expect(changed.followerAnchor, first.followerAnchor);
    expect(changed.offset, first.offset);
    expect(changed.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(changed.isShiftedToFit, first.isShiftedToFit);
    expect(changed.screenMargin, first.screenMargin);
    expect(changed.fallbacks, first.fallbacks);
    expect(changed.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(changed.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
    expect(cleared.isWidthMatched, isNull);
  });

  test('merge of FiberAnchor takes isWidthMatched from the other when it sets it', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );
    final other = const FiberAnchor().copyWith(isWidthMatched: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isWidthMatched, false);
    expect(merged.targetAnchor, first.targetAnchor);
    expect(merged.followerAnchor, first.followerAnchor);
    expect(merged.offset, first.offset);
    expect(merged.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(merged.isShiftedToFit, first.isShiftedToFit);
    expect(merged.screenMargin, first.screenMargin);
    expect(merged.fallbacks, first.fallbacks);
    expect(merged.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(merged.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
  });

  test('copyWith of FiberAnchor sets and clears fallbacks alone', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );

    // Act
    final changed = first.copyWith(fallbacks: () => const <FiberPlacement>[FiberPlacement.endBottom]);
    final cleared = first.copyWith(fallbacks: () => null);

    // Assert
    expect(changed.fallbacks, const <FiberPlacement>[FiberPlacement.endBottom]);
    expect(changed.targetAnchor, first.targetAnchor);
    expect(changed.followerAnchor, first.followerAnchor);
    expect(changed.offset, first.offset);
    expect(changed.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(changed.isShiftedToFit, first.isShiftedToFit);
    expect(changed.screenMargin, first.screenMargin);
    expect(changed.isWidthMatched, first.isWidthMatched);
    expect(changed.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(changed.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
    expect(cleared.fallbacks, isNull);
  });

  test('merge of FiberAnchor takes fallbacks from the other when it sets it', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );
    final other = const FiberAnchor().copyWith(fallbacks: () => const <FiberPlacement>[FiberPlacement.endBottom]);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fallbacks, const <FiberPlacement>[FiberPlacement.endBottom]);
    expect(merged.targetAnchor, first.targetAnchor);
    expect(merged.followerAnchor, first.followerAnchor);
    expect(merged.offset, first.offset);
    expect(merged.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(merged.isShiftedToFit, first.isShiftedToFit);
    expect(merged.screenMargin, first.screenMargin);
    expect(merged.isWidthMatched, first.isWidthMatched);
    expect(merged.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(merged.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
  });

  test('copyWith of FiberAnchor sets and clears isSizeLimitedToAvailable alone', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );

    // Act
    final changed = first.copyWith(isSizeLimitedToAvailable: () => false);
    final cleared = first.copyWith(isSizeLimitedToAvailable: () => null);

    // Assert
    expect(changed.isSizeLimitedToAvailable, false);
    expect(changed.targetAnchor, first.targetAnchor);
    expect(changed.followerAnchor, first.followerAnchor);
    expect(changed.offset, first.offset);
    expect(changed.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(changed.isShiftedToFit, first.isShiftedToFit);
    expect(changed.screenMargin, first.screenMargin);
    expect(changed.isWidthMatched, first.isWidthMatched);
    expect(changed.fallbacks, first.fallbacks);
    expect(changed.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
    expect(cleared.isSizeLimitedToAvailable, isNull);
  });

  test('merge of FiberAnchor takes isSizeLimitedToAvailable from the other when it sets it', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );
    final other = const FiberAnchor().copyWith(isSizeLimitedToAvailable: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isSizeLimitedToAvailable, false);
    expect(merged.targetAnchor, first.targetAnchor);
    expect(merged.followerAnchor, first.followerAnchor);
    expect(merged.offset, first.offset);
    expect(merged.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(merged.isShiftedToFit, first.isShiftedToFit);
    expect(merged.screenMargin, first.screenMargin);
    expect(merged.isWidthMatched, first.isWidthMatched);
    expect(merged.fallbacks, first.fallbacks);
    expect(merged.isHiddenWhenTargetHidden, first.isHiddenWhenTargetHidden);
  });

  test('copyWith of FiberAnchor sets and clears isHiddenWhenTargetHidden alone', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );

    // Act
    final changed = first.copyWith(isHiddenWhenTargetHidden: () => false);
    final cleared = first.copyWith(isHiddenWhenTargetHidden: () => null);

    // Assert
    expect(changed.isHiddenWhenTargetHidden, false);
    expect(changed.targetAnchor, first.targetAnchor);
    expect(changed.followerAnchor, first.followerAnchor);
    expect(changed.offset, first.offset);
    expect(changed.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(changed.isShiftedToFit, first.isShiftedToFit);
    expect(changed.screenMargin, first.screenMargin);
    expect(changed.isWidthMatched, first.isWidthMatched);
    expect(changed.fallbacks, first.fallbacks);
    expect(changed.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
    expect(cleared.isHiddenWhenTargetHidden, isNull);
  });

  test('merge of FiberAnchor takes isHiddenWhenTargetHidden from the other when it sets it', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );
    final other = const FiberAnchor().copyWith(isHiddenWhenTargetHidden: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isHiddenWhenTargetHidden, false);
    expect(merged.targetAnchor, first.targetAnchor);
    expect(merged.followerAnchor, first.followerAnchor);
    expect(merged.offset, first.offset);
    expect(merged.isFlippedWhenClipped, first.isFlippedWhenClipped);
    expect(merged.isShiftedToFit, first.isShiftedToFit);
    expect(merged.screenMargin, first.screenMargin);
    expect(merged.isWidthMatched, first.isWidthMatched);
    expect(merged.fallbacks, first.fallbacks);
    expect(merged.isSizeLimitedToAvailable, first.isSizeLimitedToAvailable);
  });

  test('merge of FiberAnchor keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberAnchor(
      targetAnchor: Alignment.center,
      followerAnchor: Alignment.center,
      offset: FiberOffset(dx: 1, dy: 1),
      isFlippedWhenClipped: true,
      isShiftedToFit: true,
      screenMargin: EdgeInsets.all(1),
      isWidthMatched: true,
      fallbacks: <FiberPlacement>[FiberPlacement.top],
      isSizeLimitedToAvailable: true,
      isHiddenWhenTargetHidden: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
