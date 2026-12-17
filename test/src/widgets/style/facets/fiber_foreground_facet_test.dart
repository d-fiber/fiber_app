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
  test('two FiberForegroundFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    const second = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberForegroundFacet(
        color: FiberStates<Color>.all(Color(0xFF000002)),
        iconColor: FiberStates<Color>.all(Color(0xFF000002)),
        iconSize: FiberStates<double>.all(2),
        opacity: FiberStates<double>.all(2),
        iconFill: FiberStates<double>.all(2),
        iconWeight: FiberStates<double>.all(2),
        iconGrade: FiberStates<double>.all(2),
        iconOpticalSize: FiberStates<double>.all(2),
        iconShadows: <Shadow>[Shadow(blurRadius: 2)],
        isIconTextScaled: false,
        loaderColor: FiberStates<Color>.all(Color(0xFF000002)),
        secondaryColor: FiberStates<Color>.all(Color(0xFF000002)),
        tertiaryColor: FiberStates<Color>.all(Color(0xFF000002)),
        blendMode: BlendMode.multiply,
        iconRenderingMode: FiberIconRenderingMode.multicolor,
        iconPalette: <Color>[Color(0xFF000002)],
        isIconMirroredInRtl: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberForegroundFacet sets and clears color alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(color: () => const FiberStates<Color>.all(Color(0xFF000002)));
    final cleared = first.copyWith(color: () => null);

    // Assert
    expect(changed.color, const FiberStates<Color>.all(Color(0xFF000002)));
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.color, isNull);
  });

  test('merge of FiberForegroundFacet takes color from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(color: () => const FiberStates<Color>.all(Color(0xFF000002)));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.color, const FiberStates<Color>.all(Color(0xFF000002)));
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears iconColor alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(iconColor: () => const FiberStates<Color>.all(Color(0xFF000002)));
    final cleared = first.copyWith(iconColor: () => null);

    // Assert
    expect(changed.iconColor, const FiberStates<Color>.all(Color(0xFF000002)));
    expect(changed.color, first.color);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.iconColor, isNull);
  });

  test('merge of FiberForegroundFacet takes iconColor from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(
      iconColor: () => const FiberStates<Color>.all(Color(0xFF000002)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.iconColor, const FiberStates<Color>.all(Color(0xFF000002)));
    expect(merged.color, first.color);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears iconSize alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(iconSize: () => const FiberStates<double>.all(2));
    final cleared = first.copyWith(iconSize: () => null);

    // Assert
    expect(changed.iconSize, const FiberStates<double>.all(2));
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.iconSize, isNull);
  });

  test('merge of FiberForegroundFacet takes iconSize from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(iconSize: () => const FiberStates<double>.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.iconSize, const FiberStates<double>.all(2));
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears opacity alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(opacity: () => const FiberStates<double>.all(2));
    final cleared = first.copyWith(opacity: () => null);

    // Assert
    expect(changed.opacity, const FiberStates<double>.all(2));
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.opacity, isNull);
  });

  test('merge of FiberForegroundFacet takes opacity from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(opacity: () => const FiberStates<double>.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.opacity, const FiberStates<double>.all(2));
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears iconFill alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(iconFill: () => const FiberStates<double>.all(2));
    final cleared = first.copyWith(iconFill: () => null);

    // Assert
    expect(changed.iconFill, const FiberStates<double>.all(2));
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.iconFill, isNull);
  });

  test('merge of FiberForegroundFacet takes iconFill from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(iconFill: () => const FiberStates<double>.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.iconFill, const FiberStates<double>.all(2));
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears iconWeight alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(iconWeight: () => const FiberStates<double>.all(2));
    final cleared = first.copyWith(iconWeight: () => null);

    // Assert
    expect(changed.iconWeight, const FiberStates<double>.all(2));
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.iconWeight, isNull);
  });

  test('merge of FiberForegroundFacet takes iconWeight from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(iconWeight: () => const FiberStates<double>.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.iconWeight, const FiberStates<double>.all(2));
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears iconGrade alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(iconGrade: () => const FiberStates<double>.all(2));
    final cleared = first.copyWith(iconGrade: () => null);

    // Assert
    expect(changed.iconGrade, const FiberStates<double>.all(2));
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.iconGrade, isNull);
  });

  test('merge of FiberForegroundFacet takes iconGrade from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(iconGrade: () => const FiberStates<double>.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.iconGrade, const FiberStates<double>.all(2));
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears iconOpticalSize alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(iconOpticalSize: () => const FiberStates<double>.all(2));
    final cleared = first.copyWith(iconOpticalSize: () => null);

    // Assert
    expect(changed.iconOpticalSize, const FiberStates<double>.all(2));
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.iconOpticalSize, isNull);
  });

  test('merge of FiberForegroundFacet takes iconOpticalSize from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(iconOpticalSize: () => const FiberStates<double>.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.iconOpticalSize, const FiberStates<double>.all(2));
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears iconShadows alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(iconShadows: () => const <Shadow>[Shadow(blurRadius: 2)]);
    final cleared = first.copyWith(iconShadows: () => null);

    // Assert
    expect(changed.iconShadows, const <Shadow>[Shadow(blurRadius: 2)]);
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.iconShadows, isNull);
  });

  test('merge of FiberForegroundFacet takes iconShadows from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(iconShadows: () => const <Shadow>[Shadow(blurRadius: 2)]);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.iconShadows, const <Shadow>[Shadow(blurRadius: 2)]);
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears isIconTextScaled alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(isIconTextScaled: () => false);
    final cleared = first.copyWith(isIconTextScaled: () => null);

    // Assert
    expect(changed.isIconTextScaled, false);
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.isIconTextScaled, isNull);
  });

  test('merge of FiberForegroundFacet takes isIconTextScaled from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(isIconTextScaled: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isIconTextScaled, false);
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears loaderColor alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(loaderColor: () => const FiberStates<Color>.all(Color(0xFF000002)));
    final cleared = first.copyWith(loaderColor: () => null);

    // Assert
    expect(changed.loaderColor, const FiberStates<Color>.all(Color(0xFF000002)));
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.loaderColor, isNull);
  });

  test('merge of FiberForegroundFacet takes loaderColor from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(
      loaderColor: () => const FiberStates<Color>.all(Color(0xFF000002)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.loaderColor, const FiberStates<Color>.all(Color(0xFF000002)));
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears secondaryColor alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(secondaryColor: () => const FiberStates<Color>.all(Color(0xFF000002)));
    final cleared = first.copyWith(secondaryColor: () => null);

    // Assert
    expect(changed.secondaryColor, const FiberStates<Color>.all(Color(0xFF000002)));
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.secondaryColor, isNull);
  });

  test('merge of FiberForegroundFacet takes secondaryColor from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(
      secondaryColor: () => const FiberStates<Color>.all(Color(0xFF000002)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.secondaryColor, const FiberStates<Color>.all(Color(0xFF000002)));
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears tertiaryColor alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(tertiaryColor: () => const FiberStates<Color>.all(Color(0xFF000002)));
    final cleared = first.copyWith(tertiaryColor: () => null);

    // Assert
    expect(changed.tertiaryColor, const FiberStates<Color>.all(Color(0xFF000002)));
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.tertiaryColor, isNull);
  });

  test('merge of FiberForegroundFacet takes tertiaryColor from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(
      tertiaryColor: () => const FiberStates<Color>.all(Color(0xFF000002)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.tertiaryColor, const FiberStates<Color>.all(Color(0xFF000002)));
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears blendMode alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(blendMode: () => BlendMode.multiply);
    final cleared = first.copyWith(blendMode: () => null);

    // Assert
    expect(changed.blendMode, BlendMode.multiply);
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.blendMode, isNull);
  });

  test('merge of FiberForegroundFacet takes blendMode from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(blendMode: () => BlendMode.multiply);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.blendMode, BlendMode.multiply);
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears iconRenderingMode alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(iconRenderingMode: () => FiberIconRenderingMode.multicolor);
    final cleared = first.copyWith(iconRenderingMode: () => null);

    // Assert
    expect(changed.iconRenderingMode, FiberIconRenderingMode.multicolor);
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.iconRenderingMode, isNull);
  });

  test('merge of FiberForegroundFacet takes iconRenderingMode from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(iconRenderingMode: () => FiberIconRenderingMode.multicolor);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.iconRenderingMode, FiberIconRenderingMode.multicolor);
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconPalette, first.iconPalette);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears iconPalette alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(iconPalette: () => const <Color>[Color(0xFF000002)]);
    final cleared = first.copyWith(iconPalette: () => null);

    // Assert
    expect(changed.iconPalette, const <Color>[Color(0xFF000002)]);
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.isIconMirroredInRtl, first.isIconMirroredInRtl);
    expect(cleared.iconPalette, isNull);
  });

  test('merge of FiberForegroundFacet takes iconPalette from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(iconPalette: () => const <Color>[Color(0xFF000002)]);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.iconPalette, const <Color>[Color(0xFF000002)]);
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.isIconMirroredInRtl, first.isIconMirroredInRtl);
  });

  test('copyWith of FiberForegroundFacet sets and clears isIconMirroredInRtl alone', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final changed = first.copyWith(isIconMirroredInRtl: () => false);
    final cleared = first.copyWith(isIconMirroredInRtl: () => null);

    // Assert
    expect(changed.isIconMirroredInRtl, false);
    expect(changed.color, first.color);
    expect(changed.iconColor, first.iconColor);
    expect(changed.iconSize, first.iconSize);
    expect(changed.opacity, first.opacity);
    expect(changed.iconFill, first.iconFill);
    expect(changed.iconWeight, first.iconWeight);
    expect(changed.iconGrade, first.iconGrade);
    expect(changed.iconOpticalSize, first.iconOpticalSize);
    expect(changed.iconShadows, first.iconShadows);
    expect(changed.isIconTextScaled, first.isIconTextScaled);
    expect(changed.loaderColor, first.loaderColor);
    expect(changed.secondaryColor, first.secondaryColor);
    expect(changed.tertiaryColor, first.tertiaryColor);
    expect(changed.blendMode, first.blendMode);
    expect(changed.iconRenderingMode, first.iconRenderingMode);
    expect(changed.iconPalette, first.iconPalette);
    expect(cleared.isIconMirroredInRtl, isNull);
  });

  test('merge of FiberForegroundFacet takes isIconMirroredInRtl from the other when it sets it', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );
    final other = const FiberForegroundFacet().copyWith(isIconMirroredInRtl: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isIconMirroredInRtl, false);
    expect(merged.color, first.color);
    expect(merged.iconColor, first.iconColor);
    expect(merged.iconSize, first.iconSize);
    expect(merged.opacity, first.opacity);
    expect(merged.iconFill, first.iconFill);
    expect(merged.iconWeight, first.iconWeight);
    expect(merged.iconGrade, first.iconGrade);
    expect(merged.iconOpticalSize, first.iconOpticalSize);
    expect(merged.iconShadows, first.iconShadows);
    expect(merged.isIconTextScaled, first.isIconTextScaled);
    expect(merged.loaderColor, first.loaderColor);
    expect(merged.secondaryColor, first.secondaryColor);
    expect(merged.tertiaryColor, first.tertiaryColor);
    expect(merged.blendMode, first.blendMode);
    expect(merged.iconRenderingMode, first.iconRenderingMode);
    expect(merged.iconPalette, first.iconPalette);
  });

  test('merge of FiberForegroundFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberForegroundFacet(
      color: FiberStates<Color>.all(Color(0xFF000001)),
      iconColor: FiberStates<Color>.all(Color(0xFF000001)),
      iconSize: FiberStates<double>.all(1),
      opacity: FiberStates<double>.all(1),
      iconFill: FiberStates<double>.all(1),
      iconWeight: FiberStates<double>.all(1),
      iconGrade: FiberStates<double>.all(1),
      iconOpticalSize: FiberStates<double>.all(1),
      iconShadows: <Shadow>[Shadow(blurRadius: 1)],
      isIconTextScaled: true,
      loaderColor: FiberStates<Color>.all(Color(0xFF000001)),
      secondaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      tertiaryColor: FiberStates<Color>.all(Color(0xFF000001)),
      blendMode: BlendMode.srcOver,
      iconRenderingMode: FiberIconRenderingMode.monochrome,
      iconPalette: <Color>[Color(0xFF000001)],
      isIconMirroredInRtl: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
