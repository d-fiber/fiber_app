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
  test('two MotionFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    const second = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const MotionFacet(
        spatial: MotionSpec.timing(duration: Duration(milliseconds: 200)),
        effects: MotionSpec.timing(duration: Duration(milliseconds: 200)),
        appear: MotionSpec.timing(duration: Duration(milliseconds: 200)),
        disappear: MotionSpec.timing(duration: Duration(milliseconds: 200)),
        contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 200)),
        sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 200)),
        contentSwapKind: ContentSwap.none,
        reducedMotion: ReducedMotion.fade,
        stagger: Duration(milliseconds: 200),
        appearFrom: TransitionValues(opacity: 0),
        disappearTo: TransitionValues(opacity: 0),
        isEssential: false,
        progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 200)),
        pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 200)),
      ),
      isNot(first),
    );
  });

  test('copyWith of MotionFacet sets and clears spatial alone', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(spatial: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(spatial: () => null);

    // Assert
    expect(changed.spatial, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('merge of MotionFacet takes spatial from the other when it sets it', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const MotionFacet().copyWith(
      spatial: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.spatial, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('copyWith of MotionFacet sets and clears effects alone', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(effects: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(effects: () => null);

    // Assert
    expect(changed.effects, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('merge of MotionFacet takes effects from the other when it sets it', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const MotionFacet().copyWith(
      effects: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.effects, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('copyWith of MotionFacet sets and clears appear alone', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(appear: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(appear: () => null);

    // Assert
    expect(changed.appear, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('merge of MotionFacet takes appear from the other when it sets it', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const MotionFacet().copyWith(
      appear: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.appear, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('copyWith of MotionFacet sets and clears disappear alone', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(disappear: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(disappear: () => null);

    // Assert
    expect(changed.disappear, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('merge of MotionFacet takes disappear from the other when it sets it', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const MotionFacet().copyWith(
      disappear: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.disappear, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('copyWith of MotionFacet sets and clears contentSwap alone', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(contentSwap: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(contentSwap: () => null);

    // Assert
    expect(changed.contentSwap, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('merge of MotionFacet takes contentSwap from the other when it sets it', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const MotionFacet().copyWith(
      contentSwap: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.contentSwap, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('copyWith of MotionFacet sets and clears sizeChange alone', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(sizeChange: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(sizeChange: () => null);

    // Assert
    expect(changed.sizeChange, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('merge of MotionFacet takes sizeChange from the other when it sets it', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const MotionFacet().copyWith(
      sizeChange: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.sizeChange, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('copyWith of MotionFacet sets and clears contentSwapKind alone', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(contentSwapKind: () => ContentSwap.none);
    final cleared = first.copyWith(contentSwapKind: () => null);

    // Assert
    expect(changed.contentSwapKind, ContentSwap.none);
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

  test('merge of MotionFacet takes contentSwapKind from the other when it sets it', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const MotionFacet().copyWith(contentSwapKind: () => ContentSwap.none);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.contentSwapKind, ContentSwap.none);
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

  test('copyWith of MotionFacet sets and clears reducedMotion alone', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(reducedMotion: () => ReducedMotion.fade);
    final cleared = first.copyWith(reducedMotion: () => null);

    // Assert
    expect(changed.reducedMotion, ReducedMotion.fade);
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

  test('merge of MotionFacet takes reducedMotion from the other when it sets it', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const MotionFacet().copyWith(reducedMotion: () => ReducedMotion.fade);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.reducedMotion, ReducedMotion.fade);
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

  test('copyWith of MotionFacet sets and clears stagger alone', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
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

  test('merge of MotionFacet takes stagger from the other when it sets it', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const MotionFacet().copyWith(stagger: () => const Duration(milliseconds: 200));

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

  test('copyWith of MotionFacet sets and clears appearFrom alone', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(appearFrom: () => const TransitionValues(opacity: 0));
    final cleared = first.copyWith(appearFrom: () => null);

    // Assert
    expect(changed.appearFrom, const TransitionValues(opacity: 0));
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

  test('merge of MotionFacet takes appearFrom from the other when it sets it', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const MotionFacet().copyWith(appearFrom: () => const TransitionValues(opacity: 0));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.appearFrom, const TransitionValues(opacity: 0));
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

  test('copyWith of MotionFacet sets and clears disappearTo alone', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(disappearTo: () => const TransitionValues(opacity: 0));
    final cleared = first.copyWith(disappearTo: () => null);

    // Assert
    expect(changed.disappearTo, const TransitionValues(opacity: 0));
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

  test('merge of MotionFacet takes disappearTo from the other when it sets it', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const MotionFacet().copyWith(disappearTo: () => const TransitionValues(opacity: 0));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.disappearTo, const TransitionValues(opacity: 0));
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

  test('copyWith of MotionFacet sets and clears isEssential alone', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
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

  test('merge of MotionFacet takes isEssential from the other when it sets it', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const MotionFacet().copyWith(isEssential: () => false);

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

  test('copyWith of MotionFacet sets and clears progressMotion alone', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(
      progressMotion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)),
    );
    final cleared = first.copyWith(progressMotion: () => null);

    // Assert
    expect(changed.progressMotion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('merge of MotionFacet takes progressMotion from the other when it sets it', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const MotionFacet().copyWith(
      progressMotion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.progressMotion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('copyWith of MotionFacet sets and clears pathMotion alone', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(pathMotion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(pathMotion: () => null);

    // Assert
    expect(changed.pathMotion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('merge of MotionFacet takes pathMotion from the other when it sets it', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const MotionFacet().copyWith(
      pathMotion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.pathMotion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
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

  test('merge of MotionFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = MotionFacet(
      spatial: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      effects: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      appear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      disappear: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      sizeChange: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      contentSwapKind: ContentSwap.fade,
      reducedMotion: ReducedMotion.jump,
      stagger: Duration(milliseconds: 100),
      appearFrom: TransitionValues(opacity: 1),
      disappearTo: TransitionValues(opacity: 1),
      isEssential: true,
      progressMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
