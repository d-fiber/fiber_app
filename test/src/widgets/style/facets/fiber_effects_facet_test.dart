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
  test('two FiberEffectsFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );

    // Act
    const second = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberEffectsFacet(
        opacity: FiberStates<double>.all(2),
        transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 2)),
        imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 2, sigmaY: 2)),
        colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 2)),
        backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 2)),
        clip: Clip.antiAlias,
        shimmer: FiberShimmer(period: Duration(milliseconds: 200)),
        mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.color(Color(0xFF000001)))),
        blendMode: BlendMode.multiply,
        contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 2)),
        isBackfaceHidden: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberEffectsFacet sets and clears opacity alone', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );

    // Act
    final changed = first.copyWith(opacity: () => const FiberStates<double>.all(2));
    final cleared = first.copyWith(opacity: () => null);

    // Assert
    expect(changed.opacity, const FiberStates<double>.all(2));
    expect(changed.transform, first.transform);
    expect(changed.imageFilter, first.imageFilter);
    expect(changed.colorAdjust, first.colorAdjust);
    expect(changed.backdrop, first.backdrop);
    expect(changed.clip, first.clip);
    expect(changed.shimmer, first.shimmer);
    expect(changed.mask, first.mask);
    expect(changed.blendMode, first.blendMode);
    expect(changed.contentShadow, first.contentShadow);
    expect(changed.isBackfaceHidden, first.isBackfaceHidden);
    expect(cleared.opacity, isNull);
  });

  test('merge of FiberEffectsFacet takes opacity from the other when it sets it', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );
    final other = const FiberEffectsFacet().copyWith(opacity: () => const FiberStates<double>.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.opacity, const FiberStates<double>.all(2));
    expect(merged.transform, first.transform);
    expect(merged.imageFilter, first.imageFilter);
    expect(merged.colorAdjust, first.colorAdjust);
    expect(merged.backdrop, first.backdrop);
    expect(merged.clip, first.clip);
    expect(merged.shimmer, first.shimmer);
    expect(merged.mask, first.mask);
    expect(merged.blendMode, first.blendMode);
    expect(merged.contentShadow, first.contentShadow);
    expect(merged.isBackfaceHidden, first.isBackfaceHidden);
  });

  test('copyWith of FiberEffectsFacet sets and clears transform alone', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );

    // Act
    final changed = first.copyWith(transform: () => const FiberStates<FiberTransform>.all(FiberTransform(scale: 2)));
    final cleared = first.copyWith(transform: () => null);

    // Assert
    expect(changed.transform, const FiberStates<FiberTransform>.all(FiberTransform(scale: 2)));
    expect(changed.opacity, first.opacity);
    expect(changed.imageFilter, first.imageFilter);
    expect(changed.colorAdjust, first.colorAdjust);
    expect(changed.backdrop, first.backdrop);
    expect(changed.clip, first.clip);
    expect(changed.shimmer, first.shimmer);
    expect(changed.mask, first.mask);
    expect(changed.blendMode, first.blendMode);
    expect(changed.contentShadow, first.contentShadow);
    expect(changed.isBackfaceHidden, first.isBackfaceHidden);
    expect(cleared.transform, isNull);
  });

  test('merge of FiberEffectsFacet takes transform from the other when it sets it', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );
    final other = const FiberEffectsFacet().copyWith(
      transform: () => const FiberStates<FiberTransform>.all(FiberTransform(scale: 2)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.transform, const FiberStates<FiberTransform>.all(FiberTransform(scale: 2)));
    expect(merged.opacity, first.opacity);
    expect(merged.imageFilter, first.imageFilter);
    expect(merged.colorAdjust, first.colorAdjust);
    expect(merged.backdrop, first.backdrop);
    expect(merged.clip, first.clip);
    expect(merged.shimmer, first.shimmer);
    expect(merged.mask, first.mask);
    expect(merged.blendMode, first.blendMode);
    expect(merged.contentShadow, first.contentShadow);
    expect(merged.isBackfaceHidden, first.isBackfaceHidden);
  });

  test('copyWith of FiberEffectsFacet sets and clears imageFilter alone', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );

    // Act
    final changed = first.copyWith(
      imageFilter: () => const FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 2, sigmaY: 2)),
    );
    final cleared = first.copyWith(imageFilter: () => null);

    // Assert
    expect(changed.imageFilter, const FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 2, sigmaY: 2)));
    expect(changed.opacity, first.opacity);
    expect(changed.transform, first.transform);
    expect(changed.colorAdjust, first.colorAdjust);
    expect(changed.backdrop, first.backdrop);
    expect(changed.clip, first.clip);
    expect(changed.shimmer, first.shimmer);
    expect(changed.mask, first.mask);
    expect(changed.blendMode, first.blendMode);
    expect(changed.contentShadow, first.contentShadow);
    expect(changed.isBackfaceHidden, first.isBackfaceHidden);
    expect(cleared.imageFilter, isNull);
  });

  test('merge of FiberEffectsFacet takes imageFilter from the other when it sets it', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );
    final other = const FiberEffectsFacet().copyWith(
      imageFilter: () => const FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 2, sigmaY: 2)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.imageFilter, const FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 2, sigmaY: 2)));
    expect(merged.opacity, first.opacity);
    expect(merged.transform, first.transform);
    expect(merged.colorAdjust, first.colorAdjust);
    expect(merged.backdrop, first.backdrop);
    expect(merged.clip, first.clip);
    expect(merged.shimmer, first.shimmer);
    expect(merged.mask, first.mask);
    expect(merged.blendMode, first.blendMode);
    expect(merged.contentShadow, first.contentShadow);
    expect(merged.isBackfaceHidden, first.isBackfaceHidden);
  });

  test('copyWith of FiberEffectsFacet sets and clears colorAdjust alone', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );

    // Act
    final changed = first.copyWith(
      colorAdjust: () => const FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 2)),
    );
    final cleared = first.copyWith(colorAdjust: () => null);

    // Assert
    expect(changed.colorAdjust, const FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 2)));
    expect(changed.opacity, first.opacity);
    expect(changed.transform, first.transform);
    expect(changed.imageFilter, first.imageFilter);
    expect(changed.backdrop, first.backdrop);
    expect(changed.clip, first.clip);
    expect(changed.shimmer, first.shimmer);
    expect(changed.mask, first.mask);
    expect(changed.blendMode, first.blendMode);
    expect(changed.contentShadow, first.contentShadow);
    expect(changed.isBackfaceHidden, first.isBackfaceHidden);
    expect(cleared.colorAdjust, isNull);
  });

  test('merge of FiberEffectsFacet takes colorAdjust from the other when it sets it', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );
    final other = const FiberEffectsFacet().copyWith(
      colorAdjust: () => const FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 2)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.colorAdjust, const FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 2)));
    expect(merged.opacity, first.opacity);
    expect(merged.transform, first.transform);
    expect(merged.imageFilter, first.imageFilter);
    expect(merged.backdrop, first.backdrop);
    expect(merged.clip, first.clip);
    expect(merged.shimmer, first.shimmer);
    expect(merged.mask, first.mask);
    expect(merged.blendMode, first.blendMode);
    expect(merged.contentShadow, first.contentShadow);
    expect(merged.isBackfaceHidden, first.isBackfaceHidden);
  });

  test('copyWith of FiberEffectsFacet sets and clears backdrop alone', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );

    // Act
    final changed = first.copyWith(backdrop: () => const FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 2)));
    final cleared = first.copyWith(backdrop: () => null);

    // Assert
    expect(changed.backdrop, const FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 2)));
    expect(changed.opacity, first.opacity);
    expect(changed.transform, first.transform);
    expect(changed.imageFilter, first.imageFilter);
    expect(changed.colorAdjust, first.colorAdjust);
    expect(changed.clip, first.clip);
    expect(changed.shimmer, first.shimmer);
    expect(changed.mask, first.mask);
    expect(changed.blendMode, first.blendMode);
    expect(changed.contentShadow, first.contentShadow);
    expect(changed.isBackfaceHidden, first.isBackfaceHidden);
    expect(cleared.backdrop, isNull);
  });

  test('merge of FiberEffectsFacet takes backdrop from the other when it sets it', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );
    final other = const FiberEffectsFacet().copyWith(
      backdrop: () => const FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 2)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.backdrop, const FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 2)));
    expect(merged.opacity, first.opacity);
    expect(merged.transform, first.transform);
    expect(merged.imageFilter, first.imageFilter);
    expect(merged.colorAdjust, first.colorAdjust);
    expect(merged.clip, first.clip);
    expect(merged.shimmer, first.shimmer);
    expect(merged.mask, first.mask);
    expect(merged.blendMode, first.blendMode);
    expect(merged.contentShadow, first.contentShadow);
    expect(merged.isBackfaceHidden, first.isBackfaceHidden);
  });

  test('copyWith of FiberEffectsFacet sets and clears clip alone', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );

    // Act
    final changed = first.copyWith(clip: () => Clip.antiAlias);
    final cleared = first.copyWith(clip: () => null);

    // Assert
    expect(changed.clip, Clip.antiAlias);
    expect(changed.opacity, first.opacity);
    expect(changed.transform, first.transform);
    expect(changed.imageFilter, first.imageFilter);
    expect(changed.colorAdjust, first.colorAdjust);
    expect(changed.backdrop, first.backdrop);
    expect(changed.shimmer, first.shimmer);
    expect(changed.mask, first.mask);
    expect(changed.blendMode, first.blendMode);
    expect(changed.contentShadow, first.contentShadow);
    expect(changed.isBackfaceHidden, first.isBackfaceHidden);
    expect(cleared.clip, isNull);
  });

  test('merge of FiberEffectsFacet takes clip from the other when it sets it', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );
    final other = const FiberEffectsFacet().copyWith(clip: () => Clip.antiAlias);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.clip, Clip.antiAlias);
    expect(merged.opacity, first.opacity);
    expect(merged.transform, first.transform);
    expect(merged.imageFilter, first.imageFilter);
    expect(merged.colorAdjust, first.colorAdjust);
    expect(merged.backdrop, first.backdrop);
    expect(merged.shimmer, first.shimmer);
    expect(merged.mask, first.mask);
    expect(merged.blendMode, first.blendMode);
    expect(merged.contentShadow, first.contentShadow);
    expect(merged.isBackfaceHidden, first.isBackfaceHidden);
  });

  test('copyWith of FiberEffectsFacet sets and clears shimmer alone', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );

    // Act
    final changed = first.copyWith(shimmer: () => const FiberShimmer(period: Duration(milliseconds: 200)));
    final cleared = first.copyWith(shimmer: () => null);

    // Assert
    expect(changed.shimmer, const FiberShimmer(period: Duration(milliseconds: 200)));
    expect(changed.opacity, first.opacity);
    expect(changed.transform, first.transform);
    expect(changed.imageFilter, first.imageFilter);
    expect(changed.colorAdjust, first.colorAdjust);
    expect(changed.backdrop, first.backdrop);
    expect(changed.clip, first.clip);
    expect(changed.mask, first.mask);
    expect(changed.blendMode, first.blendMode);
    expect(changed.contentShadow, first.contentShadow);
    expect(changed.isBackfaceHidden, first.isBackfaceHidden);
    expect(cleared.shimmer, isNull);
  });

  test('merge of FiberEffectsFacet takes shimmer from the other when it sets it', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );
    final other = const FiberEffectsFacet().copyWith(
      shimmer: () => const FiberShimmer(period: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shimmer, const FiberShimmer(period: Duration(milliseconds: 200)));
    expect(merged.opacity, first.opacity);
    expect(merged.transform, first.transform);
    expect(merged.imageFilter, first.imageFilter);
    expect(merged.colorAdjust, first.colorAdjust);
    expect(merged.backdrop, first.backdrop);
    expect(merged.clip, first.clip);
    expect(merged.mask, first.mask);
    expect(merged.blendMode, first.blendMode);
    expect(merged.contentShadow, first.contentShadow);
    expect(merged.isBackfaceHidden, first.isBackfaceHidden);
  });

  test('copyWith of FiberEffectsFacet sets and clears mask alone', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );

    // Act
    final changed = first.copyWith(
      mask: () => const FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.color(Color(0xFF000001)))),
    );
    final cleared = first.copyWith(mask: () => null);

    // Assert
    expect(changed.mask, const FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.color(Color(0xFF000001)))));
    expect(changed.opacity, first.opacity);
    expect(changed.transform, first.transform);
    expect(changed.imageFilter, first.imageFilter);
    expect(changed.colorAdjust, first.colorAdjust);
    expect(changed.backdrop, first.backdrop);
    expect(changed.clip, first.clip);
    expect(changed.shimmer, first.shimmer);
    expect(changed.blendMode, first.blendMode);
    expect(changed.contentShadow, first.contentShadow);
    expect(changed.isBackfaceHidden, first.isBackfaceHidden);
    expect(cleared.mask, isNull);
  });

  test('merge of FiberEffectsFacet takes mask from the other when it sets it', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );
    final other = const FiberEffectsFacet().copyWith(
      mask: () => const FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.color(Color(0xFF000001)))),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.mask, const FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.color(Color(0xFF000001)))));
    expect(merged.opacity, first.opacity);
    expect(merged.transform, first.transform);
    expect(merged.imageFilter, first.imageFilter);
    expect(merged.colorAdjust, first.colorAdjust);
    expect(merged.backdrop, first.backdrop);
    expect(merged.clip, first.clip);
    expect(merged.shimmer, first.shimmer);
    expect(merged.blendMode, first.blendMode);
    expect(merged.contentShadow, first.contentShadow);
    expect(merged.isBackfaceHidden, first.isBackfaceHidden);
  });

  test('copyWith of FiberEffectsFacet sets and clears blendMode alone', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );

    // Act
    final changed = first.copyWith(blendMode: () => BlendMode.multiply);
    final cleared = first.copyWith(blendMode: () => null);

    // Assert
    expect(changed.blendMode, BlendMode.multiply);
    expect(changed.opacity, first.opacity);
    expect(changed.transform, first.transform);
    expect(changed.imageFilter, first.imageFilter);
    expect(changed.colorAdjust, first.colorAdjust);
    expect(changed.backdrop, first.backdrop);
    expect(changed.clip, first.clip);
    expect(changed.shimmer, first.shimmer);
    expect(changed.mask, first.mask);
    expect(changed.contentShadow, first.contentShadow);
    expect(changed.isBackfaceHidden, first.isBackfaceHidden);
    expect(cleared.blendMode, isNull);
  });

  test('merge of FiberEffectsFacet takes blendMode from the other when it sets it', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );
    final other = const FiberEffectsFacet().copyWith(blendMode: () => BlendMode.multiply);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.blendMode, BlendMode.multiply);
    expect(merged.opacity, first.opacity);
    expect(merged.transform, first.transform);
    expect(merged.imageFilter, first.imageFilter);
    expect(merged.colorAdjust, first.colorAdjust);
    expect(merged.backdrop, first.backdrop);
    expect(merged.clip, first.clip);
    expect(merged.shimmer, first.shimmer);
    expect(merged.mask, first.mask);
    expect(merged.contentShadow, first.contentShadow);
    expect(merged.isBackfaceHidden, first.isBackfaceHidden);
  });

  test('copyWith of FiberEffectsFacet sets and clears contentShadow alone', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );

    // Act
    final changed = first.copyWith(
      contentShadow: () => const FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 2)),
    );
    final cleared = first.copyWith(contentShadow: () => null);

    // Assert
    expect(changed.contentShadow, const FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 2)));
    expect(changed.opacity, first.opacity);
    expect(changed.transform, first.transform);
    expect(changed.imageFilter, first.imageFilter);
    expect(changed.colorAdjust, first.colorAdjust);
    expect(changed.backdrop, first.backdrop);
    expect(changed.clip, first.clip);
    expect(changed.shimmer, first.shimmer);
    expect(changed.mask, first.mask);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isBackfaceHidden, first.isBackfaceHidden);
    expect(cleared.contentShadow, isNull);
  });

  test('merge of FiberEffectsFacet takes contentShadow from the other when it sets it', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );
    final other = const FiberEffectsFacet().copyWith(
      contentShadow: () => const FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 2)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.contentShadow, const FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 2)));
    expect(merged.opacity, first.opacity);
    expect(merged.transform, first.transform);
    expect(merged.imageFilter, first.imageFilter);
    expect(merged.colorAdjust, first.colorAdjust);
    expect(merged.backdrop, first.backdrop);
    expect(merged.clip, first.clip);
    expect(merged.shimmer, first.shimmer);
    expect(merged.mask, first.mask);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isBackfaceHidden, first.isBackfaceHidden);
  });

  test('copyWith of FiberEffectsFacet sets and clears isBackfaceHidden alone', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );

    // Act
    final changed = first.copyWith(isBackfaceHidden: () => false);
    final cleared = first.copyWith(isBackfaceHidden: () => null);

    // Assert
    expect(changed.isBackfaceHidden, false);
    expect(changed.opacity, first.opacity);
    expect(changed.transform, first.transform);
    expect(changed.imageFilter, first.imageFilter);
    expect(changed.colorAdjust, first.colorAdjust);
    expect(changed.backdrop, first.backdrop);
    expect(changed.clip, first.clip);
    expect(changed.shimmer, first.shimmer);
    expect(changed.mask, first.mask);
    expect(changed.blendMode, first.blendMode);
    expect(changed.contentShadow, first.contentShadow);
    expect(cleared.isBackfaceHidden, isNull);
  });

  test('merge of FiberEffectsFacet takes isBackfaceHidden from the other when it sets it', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );
    final other = const FiberEffectsFacet().copyWith(isBackfaceHidden: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isBackfaceHidden, false);
    expect(merged.opacity, first.opacity);
    expect(merged.transform, first.transform);
    expect(merged.imageFilter, first.imageFilter);
    expect(merged.colorAdjust, first.colorAdjust);
    expect(merged.backdrop, first.backdrop);
    expect(merged.clip, first.clip);
    expect(merged.shimmer, first.shimmer);
    expect(merged.mask, first.mask);
    expect(merged.blendMode, first.blendMode);
    expect(merged.contentShadow, first.contentShadow);
  });

  test('merge of FiberEffectsFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberEffectsFacet(
      opacity: FiberStates<double>.all(1),
      transform: FiberStates<FiberTransform>.all(FiberTransform(scale: 1)),
      imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
      colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(brightness: 1)),
      backdrop: FiberStates<FiberBackdrop>.all(FiberBackdrop(blurSigma: 1)),
      clip: Clip.none,
      shimmer: FiberShimmer(period: Duration(milliseconds: 100)),
      mask: FiberStates<FiberMask>.all(FiberMask(fill: FiberFill.none())),
      blendMode: BlendMode.srcOver,
      contentShadow: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isBackfaceHidden: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
