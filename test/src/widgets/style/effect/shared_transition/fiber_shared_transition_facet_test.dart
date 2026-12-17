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
  test('two FiberSharedTransitionFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );

    // Act
    const second = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberSharedTransitionFacet(
        id: 'b',
        motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        isContentMorphed: false,
        isPlaceholderKept: false,
        flightZIndex: 2,
        flightClip: Clip.antiAlias,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberSharedTransitionFacet sets and clears id alone', () {
    // Arrange
    const first = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );

    // Act
    final changed = first.copyWith(id: () => 'b');
    final cleared = first.copyWith(id: () => null);

    // Assert
    expect(changed.id, 'b');
    expect(changed.motion, first.motion);
    expect(changed.isContentMorphed, first.isContentMorphed);
    expect(changed.isPlaceholderKept, first.isPlaceholderKept);
    expect(changed.flightZIndex, first.flightZIndex);
    expect(changed.flightClip, first.flightClip);
    expect(cleared.id, isNull);
  });

  test('merge of FiberSharedTransitionFacet takes id from the other when it sets it', () {
    // Arrange
    const first = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );
    final other = const FiberSharedTransitionFacet().copyWith(id: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.id, 'b');
    expect(merged.motion, first.motion);
    expect(merged.isContentMorphed, first.isContentMorphed);
    expect(merged.isPlaceholderKept, first.isPlaceholderKept);
    expect(merged.flightZIndex, first.flightZIndex);
    expect(merged.flightClip, first.flightClip);
  });

  test('copyWith of FiberSharedTransitionFacet sets and clears motion alone', () {
    // Arrange
    const first = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );

    // Act
    final changed = first.copyWith(motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.id, first.id);
    expect(changed.isContentMorphed, first.isContentMorphed);
    expect(changed.isPlaceholderKept, first.isPlaceholderKept);
    expect(changed.flightZIndex, first.flightZIndex);
    expect(changed.flightClip, first.flightClip);
    expect(cleared.motion, isNull);
  });

  test('merge of FiberSharedTransitionFacet takes motion from the other when it sets it', () {
    // Arrange
    const first = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );
    final other = const FiberSharedTransitionFacet().copyWith(
      motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.id, first.id);
    expect(merged.isContentMorphed, first.isContentMorphed);
    expect(merged.isPlaceholderKept, first.isPlaceholderKept);
    expect(merged.flightZIndex, first.flightZIndex);
    expect(merged.flightClip, first.flightClip);
  });

  test('copyWith of FiberSharedTransitionFacet sets and clears isContentMorphed alone', () {
    // Arrange
    const first = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );

    // Act
    final changed = first.copyWith(isContentMorphed: () => false);
    final cleared = first.copyWith(isContentMorphed: () => null);

    // Assert
    expect(changed.isContentMorphed, false);
    expect(changed.id, first.id);
    expect(changed.motion, first.motion);
    expect(changed.isPlaceholderKept, first.isPlaceholderKept);
    expect(changed.flightZIndex, first.flightZIndex);
    expect(changed.flightClip, first.flightClip);
    expect(cleared.isContentMorphed, isNull);
  });

  test('merge of FiberSharedTransitionFacet takes isContentMorphed from the other when it sets it', () {
    // Arrange
    const first = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );
    final other = const FiberSharedTransitionFacet().copyWith(isContentMorphed: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isContentMorphed, false);
    expect(merged.id, first.id);
    expect(merged.motion, first.motion);
    expect(merged.isPlaceholderKept, first.isPlaceholderKept);
    expect(merged.flightZIndex, first.flightZIndex);
    expect(merged.flightClip, first.flightClip);
  });

  test('copyWith of FiberSharedTransitionFacet sets and clears isPlaceholderKept alone', () {
    // Arrange
    const first = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );

    // Act
    final changed = first.copyWith(isPlaceholderKept: () => false);
    final cleared = first.copyWith(isPlaceholderKept: () => null);

    // Assert
    expect(changed.isPlaceholderKept, false);
    expect(changed.id, first.id);
    expect(changed.motion, first.motion);
    expect(changed.isContentMorphed, first.isContentMorphed);
    expect(changed.flightZIndex, first.flightZIndex);
    expect(changed.flightClip, first.flightClip);
    expect(cleared.isPlaceholderKept, isNull);
  });

  test('merge of FiberSharedTransitionFacet takes isPlaceholderKept from the other when it sets it', () {
    // Arrange
    const first = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );
    final other = const FiberSharedTransitionFacet().copyWith(isPlaceholderKept: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isPlaceholderKept, false);
    expect(merged.id, first.id);
    expect(merged.motion, first.motion);
    expect(merged.isContentMorphed, first.isContentMorphed);
    expect(merged.flightZIndex, first.flightZIndex);
    expect(merged.flightClip, first.flightClip);
  });

  test('copyWith of FiberSharedTransitionFacet sets and clears flightZIndex alone', () {
    // Arrange
    const first = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );

    // Act
    final changed = first.copyWith(flightZIndex: () => 2);
    final cleared = first.copyWith(flightZIndex: () => null);

    // Assert
    expect(changed.flightZIndex, 2);
    expect(changed.id, first.id);
    expect(changed.motion, first.motion);
    expect(changed.isContentMorphed, first.isContentMorphed);
    expect(changed.isPlaceholderKept, first.isPlaceholderKept);
    expect(changed.flightClip, first.flightClip);
    expect(cleared.flightZIndex, isNull);
  });

  test('merge of FiberSharedTransitionFacet takes flightZIndex from the other when it sets it', () {
    // Arrange
    const first = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );
    final other = const FiberSharedTransitionFacet().copyWith(flightZIndex: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.flightZIndex, 2);
    expect(merged.id, first.id);
    expect(merged.motion, first.motion);
    expect(merged.isContentMorphed, first.isContentMorphed);
    expect(merged.isPlaceholderKept, first.isPlaceholderKept);
    expect(merged.flightClip, first.flightClip);
  });

  test('copyWith of FiberSharedTransitionFacet sets and clears flightClip alone', () {
    // Arrange
    const first = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );

    // Act
    final changed = first.copyWith(flightClip: () => Clip.antiAlias);
    final cleared = first.copyWith(flightClip: () => null);

    // Assert
    expect(changed.flightClip, Clip.antiAlias);
    expect(changed.id, first.id);
    expect(changed.motion, first.motion);
    expect(changed.isContentMorphed, first.isContentMorphed);
    expect(changed.isPlaceholderKept, first.isPlaceholderKept);
    expect(changed.flightZIndex, first.flightZIndex);
    expect(cleared.flightClip, isNull);
  });

  test('merge of FiberSharedTransitionFacet takes flightClip from the other when it sets it', () {
    // Arrange
    const first = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );
    final other = const FiberSharedTransitionFacet().copyWith(flightClip: () => Clip.antiAlias);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.flightClip, Clip.antiAlias);
    expect(merged.id, first.id);
    expect(merged.motion, first.motion);
    expect(merged.isContentMorphed, first.isContentMorphed);
    expect(merged.isPlaceholderKept, first.isPlaceholderKept);
    expect(merged.flightZIndex, first.flightZIndex);
  });

  test('merge of FiberSharedTransitionFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberSharedTransitionFacet(
      id: 'a',
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isContentMorphed: true,
      isPlaceholderKept: true,
      flightZIndex: 1,
      flightClip: Clip.none,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
