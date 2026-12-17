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
  test('two FiberMotionFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    const second = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberMotionFacet(
        spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        contentSwapKind: FiberContentSwap.none,
        reducedMotion: FiberReducedMotion.fade,
        stagger: Duration(milliseconds: 200),
        appearFrom: FiberTransitionValues(opacity: 0),
        disappearTo: FiberTransitionValues(opacity: 0),
        isEssential: false,
        progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberMotionFacet sets and clears spatial alone', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(spatial: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(spatial: () => null);

    // Assert
    expect(changed.spatial, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.effects, first.effects);
    expect(changed.appear, first.appear);
    expect(changed.disappear, first.disappear);
    expect(changed.contentSwap, first.contentSwap);
    expect(changed.sizeChange, first.sizeChange);
    expect(changed.contentSwapKind, first.contentSwapKind);
    expect(changed.reducedMotion, first.reducedMotion);
    expect(changed.stagger, first.stagger);
    expect(changed.appearFrom, first.appearFrom);
    expect(changed.disappearTo, first.disappearTo);
    expect(changed.isEssential, first.isEssential);
    expect(changed.progressMotion, first.progressMotion);
    expect(changed.pathMotion, first.pathMotion);
    expect(cleared.spatial, isNull);
  });

  test('merge of FiberMotionFacet takes spatial from the other when it sets it', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const FiberMotionFacet().copyWith(
      spatial: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.spatial, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.effects, first.effects);
    expect(merged.appear, first.appear);
    expect(merged.disappear, first.disappear);
    expect(merged.contentSwap, first.contentSwap);
    expect(merged.sizeChange, first.sizeChange);
    expect(merged.contentSwapKind, first.contentSwapKind);
    expect(merged.reducedMotion, first.reducedMotion);
    expect(merged.stagger, first.stagger);
    expect(merged.appearFrom, first.appearFrom);
    expect(merged.disappearTo, first.disappearTo);
    expect(merged.isEssential, first.isEssential);
    expect(merged.progressMotion, first.progressMotion);
    expect(merged.pathMotion, first.pathMotion);
  });

  test('copyWith of FiberMotionFacet sets and clears effects alone', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(effects: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(effects: () => null);

    // Assert
    expect(changed.effects, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.spatial, first.spatial);
    expect(changed.appear, first.appear);
    expect(changed.disappear, first.disappear);
    expect(changed.contentSwap, first.contentSwap);
    expect(changed.sizeChange, first.sizeChange);
    expect(changed.contentSwapKind, first.contentSwapKind);
    expect(changed.reducedMotion, first.reducedMotion);
    expect(changed.stagger, first.stagger);
    expect(changed.appearFrom, first.appearFrom);
    expect(changed.disappearTo, first.disappearTo);
    expect(changed.isEssential, first.isEssential);
    expect(changed.progressMotion, first.progressMotion);
    expect(changed.pathMotion, first.pathMotion);
    expect(cleared.effects, isNull);
  });

  test('merge of FiberMotionFacet takes effects from the other when it sets it', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const FiberMotionFacet().copyWith(
      effects: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.effects, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.spatial, first.spatial);
    expect(merged.appear, first.appear);
    expect(merged.disappear, first.disappear);
    expect(merged.contentSwap, first.contentSwap);
    expect(merged.sizeChange, first.sizeChange);
    expect(merged.contentSwapKind, first.contentSwapKind);
    expect(merged.reducedMotion, first.reducedMotion);
    expect(merged.stagger, first.stagger);
    expect(merged.appearFrom, first.appearFrom);
    expect(merged.disappearTo, first.disappearTo);
    expect(merged.isEssential, first.isEssential);
    expect(merged.progressMotion, first.progressMotion);
    expect(merged.pathMotion, first.pathMotion);
  });

  test('copyWith of FiberMotionFacet sets and clears appear alone', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(appear: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(appear: () => null);

    // Assert
    expect(changed.appear, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.spatial, first.spatial);
    expect(changed.effects, first.effects);
    expect(changed.disappear, first.disappear);
    expect(changed.contentSwap, first.contentSwap);
    expect(changed.sizeChange, first.sizeChange);
    expect(changed.contentSwapKind, first.contentSwapKind);
    expect(changed.reducedMotion, first.reducedMotion);
    expect(changed.stagger, first.stagger);
    expect(changed.appearFrom, first.appearFrom);
    expect(changed.disappearTo, first.disappearTo);
    expect(changed.isEssential, first.isEssential);
    expect(changed.progressMotion, first.progressMotion);
    expect(changed.pathMotion, first.pathMotion);
    expect(cleared.appear, isNull);
  });

  test('merge of FiberMotionFacet takes appear from the other when it sets it', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const FiberMotionFacet().copyWith(
      appear: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.appear, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.spatial, first.spatial);
    expect(merged.effects, first.effects);
    expect(merged.disappear, first.disappear);
    expect(merged.contentSwap, first.contentSwap);
    expect(merged.sizeChange, first.sizeChange);
    expect(merged.contentSwapKind, first.contentSwapKind);
    expect(merged.reducedMotion, first.reducedMotion);
    expect(merged.stagger, first.stagger);
    expect(merged.appearFrom, first.appearFrom);
    expect(merged.disappearTo, first.disappearTo);
    expect(merged.isEssential, first.isEssential);
    expect(merged.progressMotion, first.progressMotion);
    expect(merged.pathMotion, first.pathMotion);
  });

  test('copyWith of FiberMotionFacet sets and clears disappear alone', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(
      disappear: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );
    final cleared = first.copyWith(disappear: () => null);

    // Assert
    expect(changed.disappear, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.spatial, first.spatial);
    expect(changed.effects, first.effects);
    expect(changed.appear, first.appear);
    expect(changed.contentSwap, first.contentSwap);
    expect(changed.sizeChange, first.sizeChange);
    expect(changed.contentSwapKind, first.contentSwapKind);
    expect(changed.reducedMotion, first.reducedMotion);
    expect(changed.stagger, first.stagger);
    expect(changed.appearFrom, first.appearFrom);
    expect(changed.disappearTo, first.disappearTo);
    expect(changed.isEssential, first.isEssential);
    expect(changed.progressMotion, first.progressMotion);
    expect(changed.pathMotion, first.pathMotion);
    expect(cleared.disappear, isNull);
  });

  test('merge of FiberMotionFacet takes disappear from the other when it sets it', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const FiberMotionFacet().copyWith(
      disappear: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.disappear, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.spatial, first.spatial);
    expect(merged.effects, first.effects);
    expect(merged.appear, first.appear);
    expect(merged.contentSwap, first.contentSwap);
    expect(merged.sizeChange, first.sizeChange);
    expect(merged.contentSwapKind, first.contentSwapKind);
    expect(merged.reducedMotion, first.reducedMotion);
    expect(merged.stagger, first.stagger);
    expect(merged.appearFrom, first.appearFrom);
    expect(merged.disappearTo, first.disappearTo);
    expect(merged.isEssential, first.isEssential);
    expect(merged.progressMotion, first.progressMotion);
    expect(merged.pathMotion, first.pathMotion);
  });

  test('copyWith of FiberMotionFacet sets and clears contentSwap alone', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(
      contentSwap: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );
    final cleared = first.copyWith(contentSwap: () => null);

    // Assert
    expect(changed.contentSwap, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.spatial, first.spatial);
    expect(changed.effects, first.effects);
    expect(changed.appear, first.appear);
    expect(changed.disappear, first.disappear);
    expect(changed.sizeChange, first.sizeChange);
    expect(changed.contentSwapKind, first.contentSwapKind);
    expect(changed.reducedMotion, first.reducedMotion);
    expect(changed.stagger, first.stagger);
    expect(changed.appearFrom, first.appearFrom);
    expect(changed.disappearTo, first.disappearTo);
    expect(changed.isEssential, first.isEssential);
    expect(changed.progressMotion, first.progressMotion);
    expect(changed.pathMotion, first.pathMotion);
    expect(cleared.contentSwap, isNull);
  });

  test('merge of FiberMotionFacet takes contentSwap from the other when it sets it', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const FiberMotionFacet().copyWith(
      contentSwap: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.contentSwap, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.spatial, first.spatial);
    expect(merged.effects, first.effects);
    expect(merged.appear, first.appear);
    expect(merged.disappear, first.disappear);
    expect(merged.sizeChange, first.sizeChange);
    expect(merged.contentSwapKind, first.contentSwapKind);
    expect(merged.reducedMotion, first.reducedMotion);
    expect(merged.stagger, first.stagger);
    expect(merged.appearFrom, first.appearFrom);
    expect(merged.disappearTo, first.disappearTo);
    expect(merged.isEssential, first.isEssential);
    expect(merged.progressMotion, first.progressMotion);
    expect(merged.pathMotion, first.pathMotion);
  });

  test('copyWith of FiberMotionFacet sets and clears sizeChange alone', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(
      sizeChange: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );
    final cleared = first.copyWith(sizeChange: () => null);

    // Assert
    expect(changed.sizeChange, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.spatial, first.spatial);
    expect(changed.effects, first.effects);
    expect(changed.appear, first.appear);
    expect(changed.disappear, first.disappear);
    expect(changed.contentSwap, first.contentSwap);
    expect(changed.contentSwapKind, first.contentSwapKind);
    expect(changed.reducedMotion, first.reducedMotion);
    expect(changed.stagger, first.stagger);
    expect(changed.appearFrom, first.appearFrom);
    expect(changed.disappearTo, first.disappearTo);
    expect(changed.isEssential, first.isEssential);
    expect(changed.progressMotion, first.progressMotion);
    expect(changed.pathMotion, first.pathMotion);
    expect(cleared.sizeChange, isNull);
  });

  test('merge of FiberMotionFacet takes sizeChange from the other when it sets it', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const FiberMotionFacet().copyWith(
      sizeChange: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.sizeChange, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.spatial, first.spatial);
    expect(merged.effects, first.effects);
    expect(merged.appear, first.appear);
    expect(merged.disappear, first.disappear);
    expect(merged.contentSwap, first.contentSwap);
    expect(merged.contentSwapKind, first.contentSwapKind);
    expect(merged.reducedMotion, first.reducedMotion);
    expect(merged.stagger, first.stagger);
    expect(merged.appearFrom, first.appearFrom);
    expect(merged.disappearTo, first.disappearTo);
    expect(merged.isEssential, first.isEssential);
    expect(merged.progressMotion, first.progressMotion);
    expect(merged.pathMotion, first.pathMotion);
  });

  test('copyWith of FiberMotionFacet sets and clears contentSwapKind alone', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(contentSwapKind: () => FiberContentSwap.none);
    final cleared = first.copyWith(contentSwapKind: () => null);

    // Assert
    expect(changed.contentSwapKind, FiberContentSwap.none);
    expect(changed.spatial, first.spatial);
    expect(changed.effects, first.effects);
    expect(changed.appear, first.appear);
    expect(changed.disappear, first.disappear);
    expect(changed.contentSwap, first.contentSwap);
    expect(changed.sizeChange, first.sizeChange);
    expect(changed.reducedMotion, first.reducedMotion);
    expect(changed.stagger, first.stagger);
    expect(changed.appearFrom, first.appearFrom);
    expect(changed.disappearTo, first.disappearTo);
    expect(changed.isEssential, first.isEssential);
    expect(changed.progressMotion, first.progressMotion);
    expect(changed.pathMotion, first.pathMotion);
    expect(cleared.contentSwapKind, isNull);
  });

  test('merge of FiberMotionFacet takes contentSwapKind from the other when it sets it', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const FiberMotionFacet().copyWith(contentSwapKind: () => FiberContentSwap.none);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.contentSwapKind, FiberContentSwap.none);
    expect(merged.spatial, first.spatial);
    expect(merged.effects, first.effects);
    expect(merged.appear, first.appear);
    expect(merged.disappear, first.disappear);
    expect(merged.contentSwap, first.contentSwap);
    expect(merged.sizeChange, first.sizeChange);
    expect(merged.reducedMotion, first.reducedMotion);
    expect(merged.stagger, first.stagger);
    expect(merged.appearFrom, first.appearFrom);
    expect(merged.disappearTo, first.disappearTo);
    expect(merged.isEssential, first.isEssential);
    expect(merged.progressMotion, first.progressMotion);
    expect(merged.pathMotion, first.pathMotion);
  });

  test('copyWith of FiberMotionFacet sets and clears reducedMotion alone', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(reducedMotion: () => FiberReducedMotion.fade);
    final cleared = first.copyWith(reducedMotion: () => null);

    // Assert
    expect(changed.reducedMotion, FiberReducedMotion.fade);
    expect(changed.spatial, first.spatial);
    expect(changed.effects, first.effects);
    expect(changed.appear, first.appear);
    expect(changed.disappear, first.disappear);
    expect(changed.contentSwap, first.contentSwap);
    expect(changed.sizeChange, first.sizeChange);
    expect(changed.contentSwapKind, first.contentSwapKind);
    expect(changed.stagger, first.stagger);
    expect(changed.appearFrom, first.appearFrom);
    expect(changed.disappearTo, first.disappearTo);
    expect(changed.isEssential, first.isEssential);
    expect(changed.progressMotion, first.progressMotion);
    expect(changed.pathMotion, first.pathMotion);
    expect(cleared.reducedMotion, isNull);
  });

  test('merge of FiberMotionFacet takes reducedMotion from the other when it sets it', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const FiberMotionFacet().copyWith(reducedMotion: () => FiberReducedMotion.fade);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.reducedMotion, FiberReducedMotion.fade);
    expect(merged.spatial, first.spatial);
    expect(merged.effects, first.effects);
    expect(merged.appear, first.appear);
    expect(merged.disappear, first.disappear);
    expect(merged.contentSwap, first.contentSwap);
    expect(merged.sizeChange, first.sizeChange);
    expect(merged.contentSwapKind, first.contentSwapKind);
    expect(merged.stagger, first.stagger);
    expect(merged.appearFrom, first.appearFrom);
    expect(merged.disappearTo, first.disappearTo);
    expect(merged.isEssential, first.isEssential);
    expect(merged.progressMotion, first.progressMotion);
    expect(merged.pathMotion, first.pathMotion);
  });

  test('copyWith of FiberMotionFacet sets and clears stagger alone', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(stagger: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(stagger: () => null);

    // Assert
    expect(changed.stagger, const Duration(milliseconds: 200));
    expect(changed.spatial, first.spatial);
    expect(changed.effects, first.effects);
    expect(changed.appear, first.appear);
    expect(changed.disappear, first.disappear);
    expect(changed.contentSwap, first.contentSwap);
    expect(changed.sizeChange, first.sizeChange);
    expect(changed.contentSwapKind, first.contentSwapKind);
    expect(changed.reducedMotion, first.reducedMotion);
    expect(changed.appearFrom, first.appearFrom);
    expect(changed.disappearTo, first.disappearTo);
    expect(changed.isEssential, first.isEssential);
    expect(changed.progressMotion, first.progressMotion);
    expect(changed.pathMotion, first.pathMotion);
    expect(cleared.stagger, isNull);
  });

  test('merge of FiberMotionFacet takes stagger from the other when it sets it', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const FiberMotionFacet().copyWith(stagger: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.stagger, const Duration(milliseconds: 200));
    expect(merged.spatial, first.spatial);
    expect(merged.effects, first.effects);
    expect(merged.appear, first.appear);
    expect(merged.disappear, first.disappear);
    expect(merged.contentSwap, first.contentSwap);
    expect(merged.sizeChange, first.sizeChange);
    expect(merged.contentSwapKind, first.contentSwapKind);
    expect(merged.reducedMotion, first.reducedMotion);
    expect(merged.appearFrom, first.appearFrom);
    expect(merged.disappearTo, first.disappearTo);
    expect(merged.isEssential, first.isEssential);
    expect(merged.progressMotion, first.progressMotion);
    expect(merged.pathMotion, first.pathMotion);
  });

  test('copyWith of FiberMotionFacet sets and clears appearFrom alone', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(appearFrom: () => const FiberTransitionValues(opacity: 0));
    final cleared = first.copyWith(appearFrom: () => null);

    // Assert
    expect(changed.appearFrom, const FiberTransitionValues(opacity: 0));
    expect(changed.spatial, first.spatial);
    expect(changed.effects, first.effects);
    expect(changed.appear, first.appear);
    expect(changed.disappear, first.disappear);
    expect(changed.contentSwap, first.contentSwap);
    expect(changed.sizeChange, first.sizeChange);
    expect(changed.contentSwapKind, first.contentSwapKind);
    expect(changed.reducedMotion, first.reducedMotion);
    expect(changed.stagger, first.stagger);
    expect(changed.disappearTo, first.disappearTo);
    expect(changed.isEssential, first.isEssential);
    expect(changed.progressMotion, first.progressMotion);
    expect(changed.pathMotion, first.pathMotion);
    expect(cleared.appearFrom, isNull);
  });

  test('merge of FiberMotionFacet takes appearFrom from the other when it sets it', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const FiberMotionFacet().copyWith(appearFrom: () => const FiberTransitionValues(opacity: 0));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.appearFrom, const FiberTransitionValues(opacity: 0));
    expect(merged.spatial, first.spatial);
    expect(merged.effects, first.effects);
    expect(merged.appear, first.appear);
    expect(merged.disappear, first.disappear);
    expect(merged.contentSwap, first.contentSwap);
    expect(merged.sizeChange, first.sizeChange);
    expect(merged.contentSwapKind, first.contentSwapKind);
    expect(merged.reducedMotion, first.reducedMotion);
    expect(merged.stagger, first.stagger);
    expect(merged.disappearTo, first.disappearTo);
    expect(merged.isEssential, first.isEssential);
    expect(merged.progressMotion, first.progressMotion);
    expect(merged.pathMotion, first.pathMotion);
  });

  test('copyWith of FiberMotionFacet sets and clears disappearTo alone', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(disappearTo: () => const FiberTransitionValues(opacity: 0));
    final cleared = first.copyWith(disappearTo: () => null);

    // Assert
    expect(changed.disappearTo, const FiberTransitionValues(opacity: 0));
    expect(changed.spatial, first.spatial);
    expect(changed.effects, first.effects);
    expect(changed.appear, first.appear);
    expect(changed.disappear, first.disappear);
    expect(changed.contentSwap, first.contentSwap);
    expect(changed.sizeChange, first.sizeChange);
    expect(changed.contentSwapKind, first.contentSwapKind);
    expect(changed.reducedMotion, first.reducedMotion);
    expect(changed.stagger, first.stagger);
    expect(changed.appearFrom, first.appearFrom);
    expect(changed.isEssential, first.isEssential);
    expect(changed.progressMotion, first.progressMotion);
    expect(changed.pathMotion, first.pathMotion);
    expect(cleared.disappearTo, isNull);
  });

  test('merge of FiberMotionFacet takes disappearTo from the other when it sets it', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const FiberMotionFacet().copyWith(disappearTo: () => const FiberTransitionValues(opacity: 0));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.disappearTo, const FiberTransitionValues(opacity: 0));
    expect(merged.spatial, first.spatial);
    expect(merged.effects, first.effects);
    expect(merged.appear, first.appear);
    expect(merged.disappear, first.disappear);
    expect(merged.contentSwap, first.contentSwap);
    expect(merged.sizeChange, first.sizeChange);
    expect(merged.contentSwapKind, first.contentSwapKind);
    expect(merged.reducedMotion, first.reducedMotion);
    expect(merged.stagger, first.stagger);
    expect(merged.appearFrom, first.appearFrom);
    expect(merged.isEssential, first.isEssential);
    expect(merged.progressMotion, first.progressMotion);
    expect(merged.pathMotion, first.pathMotion);
  });

  test('copyWith of FiberMotionFacet sets and clears isEssential alone', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(isEssential: () => false);
    final cleared = first.copyWith(isEssential: () => null);

    // Assert
    expect(changed.isEssential, false);
    expect(changed.spatial, first.spatial);
    expect(changed.effects, first.effects);
    expect(changed.appear, first.appear);
    expect(changed.disappear, first.disappear);
    expect(changed.contentSwap, first.contentSwap);
    expect(changed.sizeChange, first.sizeChange);
    expect(changed.contentSwapKind, first.contentSwapKind);
    expect(changed.reducedMotion, first.reducedMotion);
    expect(changed.stagger, first.stagger);
    expect(changed.appearFrom, first.appearFrom);
    expect(changed.disappearTo, first.disappearTo);
    expect(changed.progressMotion, first.progressMotion);
    expect(changed.pathMotion, first.pathMotion);
    expect(cleared.isEssential, isNull);
  });

  test('merge of FiberMotionFacet takes isEssential from the other when it sets it', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const FiberMotionFacet().copyWith(isEssential: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isEssential, false);
    expect(merged.spatial, first.spatial);
    expect(merged.effects, first.effects);
    expect(merged.appear, first.appear);
    expect(merged.disappear, first.disappear);
    expect(merged.contentSwap, first.contentSwap);
    expect(merged.sizeChange, first.sizeChange);
    expect(merged.contentSwapKind, first.contentSwapKind);
    expect(merged.reducedMotion, first.reducedMotion);
    expect(merged.stagger, first.stagger);
    expect(merged.appearFrom, first.appearFrom);
    expect(merged.disappearTo, first.disappearTo);
    expect(merged.progressMotion, first.progressMotion);
    expect(merged.pathMotion, first.pathMotion);
  });

  test('copyWith of FiberMotionFacet sets and clears progressMotion alone', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(
      progressMotion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );
    final cleared = first.copyWith(progressMotion: () => null);

    // Assert
    expect(changed.progressMotion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.spatial, first.spatial);
    expect(changed.effects, first.effects);
    expect(changed.appear, first.appear);
    expect(changed.disappear, first.disappear);
    expect(changed.contentSwap, first.contentSwap);
    expect(changed.sizeChange, first.sizeChange);
    expect(changed.contentSwapKind, first.contentSwapKind);
    expect(changed.reducedMotion, first.reducedMotion);
    expect(changed.stagger, first.stagger);
    expect(changed.appearFrom, first.appearFrom);
    expect(changed.disappearTo, first.disappearTo);
    expect(changed.isEssential, first.isEssential);
    expect(changed.pathMotion, first.pathMotion);
    expect(cleared.progressMotion, isNull);
  });

  test('merge of FiberMotionFacet takes progressMotion from the other when it sets it', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const FiberMotionFacet().copyWith(
      progressMotion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.progressMotion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.spatial, first.spatial);
    expect(merged.effects, first.effects);
    expect(merged.appear, first.appear);
    expect(merged.disappear, first.disappear);
    expect(merged.contentSwap, first.contentSwap);
    expect(merged.sizeChange, first.sizeChange);
    expect(merged.contentSwapKind, first.contentSwapKind);
    expect(merged.reducedMotion, first.reducedMotion);
    expect(merged.stagger, first.stagger);
    expect(merged.appearFrom, first.appearFrom);
    expect(merged.disappearTo, first.disappearTo);
    expect(merged.isEssential, first.isEssential);
    expect(merged.pathMotion, first.pathMotion);
  });

  test('copyWith of FiberMotionFacet sets and clears pathMotion alone', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(
      pathMotion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );
    final cleared = first.copyWith(pathMotion: () => null);

    // Assert
    expect(changed.pathMotion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.spatial, first.spatial);
    expect(changed.effects, first.effects);
    expect(changed.appear, first.appear);
    expect(changed.disappear, first.disappear);
    expect(changed.contentSwap, first.contentSwap);
    expect(changed.sizeChange, first.sizeChange);
    expect(changed.contentSwapKind, first.contentSwapKind);
    expect(changed.reducedMotion, first.reducedMotion);
    expect(changed.stagger, first.stagger);
    expect(changed.appearFrom, first.appearFrom);
    expect(changed.disappearTo, first.disappearTo);
    expect(changed.isEssential, first.isEssential);
    expect(changed.progressMotion, first.progressMotion);
    expect(cleared.pathMotion, isNull);
  });

  test('merge of FiberMotionFacet takes pathMotion from the other when it sets it', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const FiberMotionFacet().copyWith(
      pathMotion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.pathMotion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.spatial, first.spatial);
    expect(merged.effects, first.effects);
    expect(merged.appear, first.appear);
    expect(merged.disappear, first.disappear);
    expect(merged.contentSwap, first.contentSwap);
    expect(merged.sizeChange, first.sizeChange);
    expect(merged.contentSwapKind, first.contentSwapKind);
    expect(merged.reducedMotion, first.reducedMotion);
    expect(merged.stagger, first.stagger);
    expect(merged.appearFrom, first.appearFrom);
    expect(merged.disappearTo, first.disappearTo);
    expect(merged.isEssential, first.isEssential);
    expect(merged.progressMotion, first.progressMotion);
  });

  test('merge of FiberMotionFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberMotionFacet(
      spatial: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: FiberContentSwap.fade,
      reducedMotion: FiberReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: FiberTransitionValues(opacity: 1),
      disappearTo: FiberTransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
