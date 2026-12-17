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
  test('two FiberImageFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    const second = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberImageFacet(
        fit: BoxFit.contain,
        alignment: Alignment.topLeft,
        repeat: ImageRepeat.repeat,
        filterQuality: FilterQuality.high,
        isAntiAliased: false,
        centerSlice: Rect.fromLTWH(0, 0, 2, 2),
        isTextDirectionMatched: false,
        placeholder: FiberFillPlaceholder(),
        fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        isGaplessPlayback: false,
        errorPlaceholder: FiberFillPlaceholder(),
        isAnimationPausedWhenReducedMotion: false,
        loopCount: 2,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberImageFacet sets and clears fit alone', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    final changed = first.copyWith(fit: () => BoxFit.contain);
    final cleared = first.copyWith(fit: () => null);

    // Assert
    expect(changed.fit, BoxFit.contain);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.placeholder, first.placeholder);
    expect(changed.fadeIn, first.fadeIn);
    expect(changed.isGaplessPlayback, first.isGaplessPlayback);
    expect(changed.errorPlaceholder, first.errorPlaceholder);
    expect(changed.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(changed.loopCount, first.loopCount);
    expect(cleared.fit, isNull);
  });

  test('merge of FiberImageFacet takes fit from the other when it sets it', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );
    final other = const FiberImageFacet().copyWith(fit: () => BoxFit.contain);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fit, BoxFit.contain);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.placeholder, first.placeholder);
    expect(merged.fadeIn, first.fadeIn);
    expect(merged.isGaplessPlayback, first.isGaplessPlayback);
    expect(merged.errorPlaceholder, first.errorPlaceholder);
    expect(merged.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(merged.loopCount, first.loopCount);
  });

  test('copyWith of FiberImageFacet sets and clears alignment alone', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    final changed = first.copyWith(alignment: () => Alignment.topLeft);
    final cleared = first.copyWith(alignment: () => null);

    // Assert
    expect(changed.alignment, Alignment.topLeft);
    expect(changed.fit, first.fit);
    expect(changed.repeat, first.repeat);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.placeholder, first.placeholder);
    expect(changed.fadeIn, first.fadeIn);
    expect(changed.isGaplessPlayback, first.isGaplessPlayback);
    expect(changed.errorPlaceholder, first.errorPlaceholder);
    expect(changed.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(changed.loopCount, first.loopCount);
    expect(cleared.alignment, isNull);
  });

  test('merge of FiberImageFacet takes alignment from the other when it sets it', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );
    final other = const FiberImageFacet().copyWith(alignment: () => Alignment.topLeft);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.alignment, Alignment.topLeft);
    expect(merged.fit, first.fit);
    expect(merged.repeat, first.repeat);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.placeholder, first.placeholder);
    expect(merged.fadeIn, first.fadeIn);
    expect(merged.isGaplessPlayback, first.isGaplessPlayback);
    expect(merged.errorPlaceholder, first.errorPlaceholder);
    expect(merged.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(merged.loopCount, first.loopCount);
  });

  test('copyWith of FiberImageFacet sets and clears repeat alone', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    final changed = first.copyWith(repeat: () => ImageRepeat.repeat);
    final cleared = first.copyWith(repeat: () => null);

    // Assert
    expect(changed.repeat, ImageRepeat.repeat);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.placeholder, first.placeholder);
    expect(changed.fadeIn, first.fadeIn);
    expect(changed.isGaplessPlayback, first.isGaplessPlayback);
    expect(changed.errorPlaceholder, first.errorPlaceholder);
    expect(changed.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(changed.loopCount, first.loopCount);
    expect(cleared.repeat, isNull);
  });

  test('merge of FiberImageFacet takes repeat from the other when it sets it', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );
    final other = const FiberImageFacet().copyWith(repeat: () => ImageRepeat.repeat);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.repeat, ImageRepeat.repeat);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.placeholder, first.placeholder);
    expect(merged.fadeIn, first.fadeIn);
    expect(merged.isGaplessPlayback, first.isGaplessPlayback);
    expect(merged.errorPlaceholder, first.errorPlaceholder);
    expect(merged.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(merged.loopCount, first.loopCount);
  });

  test('copyWith of FiberImageFacet sets and clears filterQuality alone', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    final changed = first.copyWith(filterQuality: () => FilterQuality.high);
    final cleared = first.copyWith(filterQuality: () => null);

    // Assert
    expect(changed.filterQuality, FilterQuality.high);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.placeholder, first.placeholder);
    expect(changed.fadeIn, first.fadeIn);
    expect(changed.isGaplessPlayback, first.isGaplessPlayback);
    expect(changed.errorPlaceholder, first.errorPlaceholder);
    expect(changed.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(changed.loopCount, first.loopCount);
    expect(cleared.filterQuality, isNull);
  });

  test('merge of FiberImageFacet takes filterQuality from the other when it sets it', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );
    final other = const FiberImageFacet().copyWith(filterQuality: () => FilterQuality.high);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.filterQuality, FilterQuality.high);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.placeholder, first.placeholder);
    expect(merged.fadeIn, first.fadeIn);
    expect(merged.isGaplessPlayback, first.isGaplessPlayback);
    expect(merged.errorPlaceholder, first.errorPlaceholder);
    expect(merged.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(merged.loopCount, first.loopCount);
  });

  test('copyWith of FiberImageFacet sets and clears isAntiAliased alone', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    final changed = first.copyWith(isAntiAliased: () => false);
    final cleared = first.copyWith(isAntiAliased: () => null);

    // Assert
    expect(changed.isAntiAliased, false);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.placeholder, first.placeholder);
    expect(changed.fadeIn, first.fadeIn);
    expect(changed.isGaplessPlayback, first.isGaplessPlayback);
    expect(changed.errorPlaceholder, first.errorPlaceholder);
    expect(changed.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(changed.loopCount, first.loopCount);
    expect(cleared.isAntiAliased, isNull);
  });

  test('merge of FiberImageFacet takes isAntiAliased from the other when it sets it', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );
    final other = const FiberImageFacet().copyWith(isAntiAliased: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isAntiAliased, false);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.placeholder, first.placeholder);
    expect(merged.fadeIn, first.fadeIn);
    expect(merged.isGaplessPlayback, first.isGaplessPlayback);
    expect(merged.errorPlaceholder, first.errorPlaceholder);
    expect(merged.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(merged.loopCount, first.loopCount);
  });

  test('copyWith of FiberImageFacet sets and clears centerSlice alone', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    final changed = first.copyWith(centerSlice: () => const Rect.fromLTWH(0, 0, 2, 2));
    final cleared = first.copyWith(centerSlice: () => null);

    // Assert
    expect(changed.centerSlice, const Rect.fromLTWH(0, 0, 2, 2));
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.placeholder, first.placeholder);
    expect(changed.fadeIn, first.fadeIn);
    expect(changed.isGaplessPlayback, first.isGaplessPlayback);
    expect(changed.errorPlaceholder, first.errorPlaceholder);
    expect(changed.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(changed.loopCount, first.loopCount);
    expect(cleared.centerSlice, isNull);
  });

  test('merge of FiberImageFacet takes centerSlice from the other when it sets it', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );
    final other = const FiberImageFacet().copyWith(centerSlice: () => const Rect.fromLTWH(0, 0, 2, 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.centerSlice, const Rect.fromLTWH(0, 0, 2, 2));
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.placeholder, first.placeholder);
    expect(merged.fadeIn, first.fadeIn);
    expect(merged.isGaplessPlayback, first.isGaplessPlayback);
    expect(merged.errorPlaceholder, first.errorPlaceholder);
    expect(merged.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(merged.loopCount, first.loopCount);
  });

  test('copyWith of FiberImageFacet sets and clears isTextDirectionMatched alone', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    final changed = first.copyWith(isTextDirectionMatched: () => false);
    final cleared = first.copyWith(isTextDirectionMatched: () => null);

    // Assert
    expect(changed.isTextDirectionMatched, false);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.placeholder, first.placeholder);
    expect(changed.fadeIn, first.fadeIn);
    expect(changed.isGaplessPlayback, first.isGaplessPlayback);
    expect(changed.errorPlaceholder, first.errorPlaceholder);
    expect(changed.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(changed.loopCount, first.loopCount);
    expect(cleared.isTextDirectionMatched, isNull);
  });

  test('merge of FiberImageFacet takes isTextDirectionMatched from the other when it sets it', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );
    final other = const FiberImageFacet().copyWith(isTextDirectionMatched: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isTextDirectionMatched, false);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.placeholder, first.placeholder);
    expect(merged.fadeIn, first.fadeIn);
    expect(merged.isGaplessPlayback, first.isGaplessPlayback);
    expect(merged.errorPlaceholder, first.errorPlaceholder);
    expect(merged.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(merged.loopCount, first.loopCount);
  });

  test('copyWith of FiberImageFacet sets and clears placeholder alone', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    final changed = first.copyWith(placeholder: () => const FiberFillPlaceholder());
    final cleared = first.copyWith(placeholder: () => null);

    // Assert
    expect(changed.placeholder, const FiberFillPlaceholder());
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.fadeIn, first.fadeIn);
    expect(changed.isGaplessPlayback, first.isGaplessPlayback);
    expect(changed.errorPlaceholder, first.errorPlaceholder);
    expect(changed.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(changed.loopCount, first.loopCount);
    expect(cleared.placeholder, isNull);
  });

  test('merge of FiberImageFacet takes placeholder from the other when it sets it', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );
    final other = const FiberImageFacet().copyWith(placeholder: () => const FiberFillPlaceholder());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.placeholder, const FiberFillPlaceholder());
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.fadeIn, first.fadeIn);
    expect(merged.isGaplessPlayback, first.isGaplessPlayback);
    expect(merged.errorPlaceholder, first.errorPlaceholder);
    expect(merged.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(merged.loopCount, first.loopCount);
  });

  test('copyWith of FiberImageFacet sets and clears fadeIn alone', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    final changed = first.copyWith(fadeIn: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(fadeIn: () => null);

    // Assert
    expect(changed.fadeIn, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.placeholder, first.placeholder);
    expect(changed.isGaplessPlayback, first.isGaplessPlayback);
    expect(changed.errorPlaceholder, first.errorPlaceholder);
    expect(changed.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(changed.loopCount, first.loopCount);
    expect(cleared.fadeIn, isNull);
  });

  test('merge of FiberImageFacet takes fadeIn from the other when it sets it', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );
    final other = const FiberImageFacet().copyWith(
      fadeIn: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fadeIn, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.placeholder, first.placeholder);
    expect(merged.isGaplessPlayback, first.isGaplessPlayback);
    expect(merged.errorPlaceholder, first.errorPlaceholder);
    expect(merged.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(merged.loopCount, first.loopCount);
  });

  test('copyWith of FiberImageFacet sets and clears isGaplessPlayback alone', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    final changed = first.copyWith(isGaplessPlayback: () => false);
    final cleared = first.copyWith(isGaplessPlayback: () => null);

    // Assert
    expect(changed.isGaplessPlayback, false);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.placeholder, first.placeholder);
    expect(changed.fadeIn, first.fadeIn);
    expect(changed.errorPlaceholder, first.errorPlaceholder);
    expect(changed.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(changed.loopCount, first.loopCount);
    expect(cleared.isGaplessPlayback, isNull);
  });

  test('merge of FiberImageFacet takes isGaplessPlayback from the other when it sets it', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );
    final other = const FiberImageFacet().copyWith(isGaplessPlayback: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isGaplessPlayback, false);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.placeholder, first.placeholder);
    expect(merged.fadeIn, first.fadeIn);
    expect(merged.errorPlaceholder, first.errorPlaceholder);
    expect(merged.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(merged.loopCount, first.loopCount);
  });

  test('copyWith of FiberImageFacet sets and clears errorPlaceholder alone', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    final changed = first.copyWith(errorPlaceholder: () => const FiberFillPlaceholder());
    final cleared = first.copyWith(errorPlaceholder: () => null);

    // Assert
    expect(changed.errorPlaceholder, const FiberFillPlaceholder());
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.placeholder, first.placeholder);
    expect(changed.fadeIn, first.fadeIn);
    expect(changed.isGaplessPlayback, first.isGaplessPlayback);
    expect(changed.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(changed.loopCount, first.loopCount);
    expect(cleared.errorPlaceholder, isNull);
  });

  test('merge of FiberImageFacet takes errorPlaceholder from the other when it sets it', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );
    final other = const FiberImageFacet().copyWith(errorPlaceholder: () => const FiberFillPlaceholder());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.errorPlaceholder, const FiberFillPlaceholder());
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.placeholder, first.placeholder);
    expect(merged.fadeIn, first.fadeIn);
    expect(merged.isGaplessPlayback, first.isGaplessPlayback);
    expect(merged.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(merged.loopCount, first.loopCount);
  });

  test('copyWith of FiberImageFacet sets and clears isAnimationPausedWhenReducedMotion alone', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    final changed = first.copyWith(isAnimationPausedWhenReducedMotion: () => false);
    final cleared = first.copyWith(isAnimationPausedWhenReducedMotion: () => null);

    // Assert
    expect(changed.isAnimationPausedWhenReducedMotion, false);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.placeholder, first.placeholder);
    expect(changed.fadeIn, first.fadeIn);
    expect(changed.isGaplessPlayback, first.isGaplessPlayback);
    expect(changed.errorPlaceholder, first.errorPlaceholder);
    expect(changed.loopCount, first.loopCount);
    expect(cleared.isAnimationPausedWhenReducedMotion, isNull);
  });

  test('merge of FiberImageFacet takes isAnimationPausedWhenReducedMotion from the other when it sets it', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );
    final other = const FiberImageFacet().copyWith(isAnimationPausedWhenReducedMotion: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isAnimationPausedWhenReducedMotion, false);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.placeholder, first.placeholder);
    expect(merged.fadeIn, first.fadeIn);
    expect(merged.isGaplessPlayback, first.isGaplessPlayback);
    expect(merged.errorPlaceholder, first.errorPlaceholder);
    expect(merged.loopCount, first.loopCount);
  });

  test('copyWith of FiberImageFacet sets and clears loopCount alone', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    final changed = first.copyWith(loopCount: () => 2);
    final cleared = first.copyWith(loopCount: () => null);

    // Assert
    expect(changed.loopCount, 2);
    expect(changed.fit, first.fit);
    expect(changed.alignment, first.alignment);
    expect(changed.repeat, first.repeat);
    expect(changed.filterQuality, first.filterQuality);
    expect(changed.isAntiAliased, first.isAntiAliased);
    expect(changed.centerSlice, first.centerSlice);
    expect(changed.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(changed.placeholder, first.placeholder);
    expect(changed.fadeIn, first.fadeIn);
    expect(changed.isGaplessPlayback, first.isGaplessPlayback);
    expect(changed.errorPlaceholder, first.errorPlaceholder);
    expect(changed.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
    expect(cleared.loopCount, isNull);
  });

  test('merge of FiberImageFacet takes loopCount from the other when it sets it', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );
    final other = const FiberImageFacet().copyWith(loopCount: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.loopCount, 2);
    expect(merged.fit, first.fit);
    expect(merged.alignment, first.alignment);
    expect(merged.repeat, first.repeat);
    expect(merged.filterQuality, first.filterQuality);
    expect(merged.isAntiAliased, first.isAntiAliased);
    expect(merged.centerSlice, first.centerSlice);
    expect(merged.isTextDirectionMatched, first.isTextDirectionMatched);
    expect(merged.placeholder, first.placeholder);
    expect(merged.fadeIn, first.fadeIn);
    expect(merged.isGaplessPlayback, first.isGaplessPlayback);
    expect(merged.errorPlaceholder, first.errorPlaceholder);
    expect(merged.isAnimationPausedWhenReducedMotion, first.isAnimationPausedWhenReducedMotion);
  });

  test('merge of FiberImageFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberImageFacet(
      fit: BoxFit.cover,
      alignment: Alignment.center,
      repeat: ImageRepeat.noRepeat,
      filterQuality: FilterQuality.low,
      isAntiAliased: true,
      centerSlice: Rect.fromLTWH(0, 0, 1, 1),
      isTextDirectionMatched: true,
      placeholder: FiberNoPlaceholder(),
      fadeIn: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isGaplessPlayback: true,
      errorPlaceholder: FiberNoPlaceholder(),
      isAnimationPausedWhenReducedMotion: true,
      loopCount: 1,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
