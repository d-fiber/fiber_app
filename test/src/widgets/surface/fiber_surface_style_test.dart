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
  test('declares every facet a surface draws, in the order of its mixins', () {
    // Act
    final facets = const FiberSurfaceStyle().facets;

    // Assert
    expect(facets, <FiberFacetKind>[
      FiberFacetKind.sizing,
      FiberFacetKind.spacing,
      FiberFacetKind.layout,
      FiberFacetKind.shape,
      FiberFacetKind.background,
      FiberFacetKind.border,
      FiberFacetKind.focusRing,
      FiberFacetKind.shadow,
      FiberFacetKind.foreground,
      FiberFacetKind.typography,
      FiberFacetKind.effects,
      FiberFacetKind.feedback,
      FiberFacetKind.haptics,
      FiberFacetKind.motion,
      FiberFacetKind.pointer,
      FiberFacetKind.keyboard,
      FiberFacetKind.activation,
      FiberFacetKind.accessibility,
    ]);
  });

  test('merge keeps the facets the other leaves null and merges those both set, field by field', () {
    // Arrange
    const theme = FiberSurfaceStyle(
      sizing: FiberSizingFacet(width: 10, height: 20),
      haptics: FiberHapticsFacet(rules: <FiberHapticRule>[]),
    );
    const screen = FiberSurfaceStyle(sizing: FiberSizingFacet(height: 30), pointer: FiberPointerFacet(isOpaque: true));

    // Act
    final merged = theme.merge(screen);

    // Assert
    expect(merged.sizing, const FiberSizingFacet(width: 10, height: 30));
    expect(merged.pointer, const FiberPointerFacet(isOpaque: true));
    expect(merged.haptics, theme.haptics);
    expect(theme.merge(null), same(theme));
  });

  test('copyWith changes the facets given, to null too, and keeps the others', () {
    // Arrange
    const style = FiberSurfaceStyle(
      sizing: FiberSizingFacet(width: 10),
      spacing: FiberSpacingFacet(gap: 4),
      layout: FiberLayoutFacet(leadingGap: 2),
      shape: FiberShapeFacet(),
      background: FiberBackgroundFacet(),
      border: FiberBorderFacet(),
      focusRing: FiberFocusRingFacet(),
      shadow: FiberShadowFacet(),
      foreground: FiberForegroundFacet(),
      typography: FiberTypographyFacet(),
      effects: FiberEffectsFacet(),
      feedback: FiberFeedbackFacet(),
      haptics: FiberHapticsFacet(),
      motion: FiberMotionFacet(),
      pointer: FiberPointerFacet(),
      keyboard: FiberKeyboardFacet(),
      activation: FiberActivationFacet(),
      accessibility: FiberAccessibilityFacet(),
    );

    // Act
    final copied = style.copyWith(
      sizing: () => null,
      accessibility: () => const FiberAccessibilityFacet(label: 'x'),
    );

    // Assert
    expect(copied.sizing, isNull);
    expect(copied.accessibility, const FiberAccessibilityFacet(label: 'x'));
    expect(copied.spacing, style.spacing);
    expect(style.copyWith(), style);
    expect(style.merge(style), style);
    expect(copied, isNot(style));
  });
}
