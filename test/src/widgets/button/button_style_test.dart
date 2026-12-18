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

const ButtonStyle _button = ButtonStyle(
  sizing: SizingFacet(width: 10),
  spacing: SpacingFacet(gap: 4),
  layout: LayoutFacet(leadingGap: 2),
  shape: ShapeFacet(),
  background: BackgroundFacet(),
  border: BorderFacet(),
  focusRing: FocusRingFacet(),
  shadow: ShadowFacet(),
  foreground: ForegroundFacet(),
  typography: TypographyFacet(),
  effects: EffectsFacet(),
  feedback: FeedbackFacet(),
  haptics: HapticsFacet(),
  motion: MotionFacet(),
  pointer: PointerFacet(),
  keyboard: KeyboardFacet(),
  activation: ActivationFacet(),
  accessibility: AccessibilityFacet(),
  indicator: IndicatorFacet(size: 16),
);

const IconButtonStyle _iconButton = IconButtonStyle(
  sizing: SizingFacet(width: 10),
  spacing: SpacingFacet(gap: 4),
  shape: ShapeFacet(),
  background: BackgroundFacet(),
  border: BorderFacet(),
  focusRing: FocusRingFacet(),
  shadow: ShadowFacet(),
  foreground: ForegroundFacet(),
  effects: EffectsFacet(),
  feedback: FeedbackFacet(),
  haptics: HapticsFacet(),
  motion: MotionFacet(),
  pointer: PointerFacet(),
  keyboard: KeyboardFacet(),
  activation: ActivationFacet(),
  accessibility: AccessibilityFacet(),
  indicator: IndicatorFacet(size: 16),
);

void main() {
  test('a button declares the facets of a surface and the indicator, an icon button no layout nor typography', () {
    // Act
    final button = const ButtonStyle().facets;
    final iconButton = const IconButtonStyle().facets;

    // Assert
    expect(button, <FacetKind>[...const SurfaceStyle().facets, FacetKind.indicator]);
    expect(iconButton, <FacetKind>[
      for (final facet in button)
        if (facet != FacetKind.layout && facet != FacetKind.typography) facet,
    ]);
  });

  test('merge of ButtonStyle keeps the facets the other leaves null and merges those both set', () {
    // Arrange
    const screen = ButtonStyle(sizing: SizingFacet(height: 30), indicator: IndicatorFacet(strokeWidth: 2));

    // Act
    final merged = _button.merge(screen);

    // Assert
    expect(merged.sizing, const SizingFacet(width: 10, height: 30));
    expect(merged.indicator, const IndicatorFacet(size: 16, strokeWidth: 2));
    expect(merged.layout, _button.layout);
    expect(_button.merge(null), same(_button));
    expect(_button.merge(_button), _button);
  });

  test('copyWith of ButtonStyle changes the facets given, to null too, and keeps the others', () {
    // Act
    final copied = _button.copyWith(indicator: () => null, typography: () => const TypographyFacet(maxLines: 1));

    // Assert
    expect(copied.indicator, isNull);
    expect(copied.typography, const TypographyFacet(maxLines: 1));
    expect(copied.spacing, _button.spacing);
    expect(_button.copyWith(), _button);
    expect(copied, isNot(_button));
    expect(copied.hashCode, isNot(_button.hashCode));
  });

  test('merge and copyWith of IconButtonStyle work facet by facet', () {
    // Act
    final merged = _iconButton.merge(const IconButtonStyle(sizing: SizingFacet(height: 30)));
    final copied = _iconButton.copyWith(indicator: () => null);

    // Assert
    expect(merged.sizing, const SizingFacet(width: 10, height: 30));
    expect(_iconButton.merge(null), same(_iconButton));
    expect(_iconButton.merge(_iconButton), _iconButton);
    expect(copied.indicator, isNull);
    expect(copied.shape, _iconButton.shape);
    expect(_iconButton.copyWith(), _iconButton);
  });
}
