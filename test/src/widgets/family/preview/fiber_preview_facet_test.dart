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
  test('two FiberPreviewFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberPreviewFacet(
      liftScale: 1,
      background: FiberBarrier(blurSigma: 1),
      previewShape: FiberRectangleShape(),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isMenuAttached: true,
    );

    // Act
    const second = FiberPreviewFacet(
      liftScale: 1,
      background: FiberBarrier(blurSigma: 1),
      previewShape: FiberRectangleShape(),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isMenuAttached: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberPreviewFacet(
        liftScale: 2,
        background: FiberBarrier(blurSigma: 2),
        previewShape: FiberPillShape(),
        motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        isMenuAttached: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberPreviewFacet sets and clears liftScale alone', () {
    // Arrange
    const first = FiberPreviewFacet(
      liftScale: 1,
      background: FiberBarrier(blurSigma: 1),
      previewShape: FiberRectangleShape(),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isMenuAttached: true,
    );

    // Act
    final changed = first.copyWith(liftScale: () => 2);
    final cleared = first.copyWith(liftScale: () => null);

    // Assert
    expect(changed.liftScale, 2);
    expect(changed.background, first.background);
    expect(changed.previewShape, first.previewShape);
    expect(changed.motion, first.motion);
    expect(changed.isMenuAttached, first.isMenuAttached);
    expect(cleared.liftScale, isNull);
  });

  test('merge of FiberPreviewFacet takes liftScale from the other when it sets it', () {
    // Arrange
    const first = FiberPreviewFacet(
      liftScale: 1,
      background: FiberBarrier(blurSigma: 1),
      previewShape: FiberRectangleShape(),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isMenuAttached: true,
    );
    final other = const FiberPreviewFacet().copyWith(liftScale: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.liftScale, 2);
    expect(merged.background, first.background);
    expect(merged.previewShape, first.previewShape);
    expect(merged.motion, first.motion);
    expect(merged.isMenuAttached, first.isMenuAttached);
  });

  test('copyWith of FiberPreviewFacet sets and clears background alone', () {
    // Arrange
    const first = FiberPreviewFacet(
      liftScale: 1,
      background: FiberBarrier(blurSigma: 1),
      previewShape: FiberRectangleShape(),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isMenuAttached: true,
    );

    // Act
    final changed = first.copyWith(background: () => const FiberBarrier(blurSigma: 2));
    final cleared = first.copyWith(background: () => null);

    // Assert
    expect(changed.background, const FiberBarrier(blurSigma: 2));
    expect(changed.liftScale, first.liftScale);
    expect(changed.previewShape, first.previewShape);
    expect(changed.motion, first.motion);
    expect(changed.isMenuAttached, first.isMenuAttached);
    expect(cleared.background, isNull);
  });

  test('merge of FiberPreviewFacet takes background from the other when it sets it', () {
    // Arrange
    const first = FiberPreviewFacet(
      liftScale: 1,
      background: FiberBarrier(blurSigma: 1),
      previewShape: FiberRectangleShape(),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isMenuAttached: true,
    );
    final other = const FiberPreviewFacet().copyWith(background: () => const FiberBarrier(blurSigma: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.background, const FiberBarrier(blurSigma: 2));
    expect(merged.liftScale, first.liftScale);
    expect(merged.previewShape, first.previewShape);
    expect(merged.motion, first.motion);
    expect(merged.isMenuAttached, first.isMenuAttached);
  });

  test('copyWith of FiberPreviewFacet sets and clears previewShape alone', () {
    // Arrange
    const first = FiberPreviewFacet(
      liftScale: 1,
      background: FiberBarrier(blurSigma: 1),
      previewShape: FiberRectangleShape(),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isMenuAttached: true,
    );

    // Act
    final changed = first.copyWith(previewShape: () => const FiberPillShape());
    final cleared = first.copyWith(previewShape: () => null);

    // Assert
    expect(changed.previewShape, const FiberPillShape());
    expect(changed.liftScale, first.liftScale);
    expect(changed.background, first.background);
    expect(changed.motion, first.motion);
    expect(changed.isMenuAttached, first.isMenuAttached);
    expect(cleared.previewShape, isNull);
  });

  test('merge of FiberPreviewFacet takes previewShape from the other when it sets it', () {
    // Arrange
    const first = FiberPreviewFacet(
      liftScale: 1,
      background: FiberBarrier(blurSigma: 1),
      previewShape: FiberRectangleShape(),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isMenuAttached: true,
    );
    final other = const FiberPreviewFacet().copyWith(previewShape: () => const FiberPillShape());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.previewShape, const FiberPillShape());
    expect(merged.liftScale, first.liftScale);
    expect(merged.background, first.background);
    expect(merged.motion, first.motion);
    expect(merged.isMenuAttached, first.isMenuAttached);
  });

  test('copyWith of FiberPreviewFacet sets and clears motion alone', () {
    // Arrange
    const first = FiberPreviewFacet(
      liftScale: 1,
      background: FiberBarrier(blurSigma: 1),
      previewShape: FiberRectangleShape(),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isMenuAttached: true,
    );

    // Act
    final changed = first.copyWith(motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.liftScale, first.liftScale);
    expect(changed.background, first.background);
    expect(changed.previewShape, first.previewShape);
    expect(changed.isMenuAttached, first.isMenuAttached);
    expect(cleared.motion, isNull);
  });

  test('merge of FiberPreviewFacet takes motion from the other when it sets it', () {
    // Arrange
    const first = FiberPreviewFacet(
      liftScale: 1,
      background: FiberBarrier(blurSigma: 1),
      previewShape: FiberRectangleShape(),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isMenuAttached: true,
    );
    final other = const FiberPreviewFacet().copyWith(
      motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.liftScale, first.liftScale);
    expect(merged.background, first.background);
    expect(merged.previewShape, first.previewShape);
    expect(merged.isMenuAttached, first.isMenuAttached);
  });

  test('copyWith of FiberPreviewFacet sets and clears isMenuAttached alone', () {
    // Arrange
    const first = FiberPreviewFacet(
      liftScale: 1,
      background: FiberBarrier(blurSigma: 1),
      previewShape: FiberRectangleShape(),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isMenuAttached: true,
    );

    // Act
    final changed = first.copyWith(isMenuAttached: () => false);
    final cleared = first.copyWith(isMenuAttached: () => null);

    // Assert
    expect(changed.isMenuAttached, false);
    expect(changed.liftScale, first.liftScale);
    expect(changed.background, first.background);
    expect(changed.previewShape, first.previewShape);
    expect(changed.motion, first.motion);
    expect(cleared.isMenuAttached, isNull);
  });

  test('merge of FiberPreviewFacet takes isMenuAttached from the other when it sets it', () {
    // Arrange
    const first = FiberPreviewFacet(
      liftScale: 1,
      background: FiberBarrier(blurSigma: 1),
      previewShape: FiberRectangleShape(),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isMenuAttached: true,
    );
    final other = const FiberPreviewFacet().copyWith(isMenuAttached: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isMenuAttached, false);
    expect(merged.liftScale, first.liftScale);
    expect(merged.background, first.background);
    expect(merged.previewShape, first.previewShape);
    expect(merged.motion, first.motion);
  });

  test('merge of FiberPreviewFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberPreviewFacet(
      liftScale: 1,
      background: FiberBarrier(blurSigma: 1),
      previewShape: FiberRectangleShape(),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isMenuAttached: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
