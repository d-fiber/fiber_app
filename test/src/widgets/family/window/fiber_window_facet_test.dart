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
  test('two FiberWindowFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberWindowFacet(
      material: FiberWindowMaterial.none,
      titleBarStyle: FiberTitleBarStyle.normal,
      isFullSizeContent: true,
      cornerPreference: FiberWindowCorner.platform,
      trafficLightsOffset: Offset(1, 1),
    );

    // Act
    const second = FiberWindowFacet(
      material: FiberWindowMaterial.none,
      titleBarStyle: FiberTitleBarStyle.normal,
      isFullSizeContent: true,
      cornerPreference: FiberWindowCorner.platform,
      trafficLightsOffset: Offset(1, 1),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberWindowFacet(
        material: FiberWindowMaterial.vibrancy,
        titleBarStyle: FiberTitleBarStyle.unified,
        isFullSizeContent: false,
        cornerPreference: FiberWindowCorner.square,
        trafficLightsOffset: Offset(2, 2),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberWindowFacet sets and clears material alone', () {
    // Arrange
    const first = FiberWindowFacet(
      material: FiberWindowMaterial.none,
      titleBarStyle: FiberTitleBarStyle.normal,
      isFullSizeContent: true,
      cornerPreference: FiberWindowCorner.platform,
      trafficLightsOffset: Offset(1, 1),
    );

    // Act
    final changed = first.copyWith(material: () => FiberWindowMaterial.vibrancy);
    final cleared = first.copyWith(material: () => null);

    // Assert
    expect(changed.material, FiberWindowMaterial.vibrancy);
    expect(changed.titleBarStyle, first.titleBarStyle);
    expect(changed.isFullSizeContent, first.isFullSizeContent);
    expect(changed.cornerPreference, first.cornerPreference);
    expect(changed.trafficLightsOffset, first.trafficLightsOffset);
    expect(cleared.material, isNull);
  });

  test('merge of FiberWindowFacet takes material from the other when it sets it', () {
    // Arrange
    const first = FiberWindowFacet(
      material: FiberWindowMaterial.none,
      titleBarStyle: FiberTitleBarStyle.normal,
      isFullSizeContent: true,
      cornerPreference: FiberWindowCorner.platform,
      trafficLightsOffset: Offset(1, 1),
    );
    final other = const FiberWindowFacet().copyWith(material: () => FiberWindowMaterial.vibrancy);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.material, FiberWindowMaterial.vibrancy);
    expect(merged.titleBarStyle, first.titleBarStyle);
    expect(merged.isFullSizeContent, first.isFullSizeContent);
    expect(merged.cornerPreference, first.cornerPreference);
    expect(merged.trafficLightsOffset, first.trafficLightsOffset);
  });

  test('copyWith of FiberWindowFacet sets and clears titleBarStyle alone', () {
    // Arrange
    const first = FiberWindowFacet(
      material: FiberWindowMaterial.none,
      titleBarStyle: FiberTitleBarStyle.normal,
      isFullSizeContent: true,
      cornerPreference: FiberWindowCorner.platform,
      trafficLightsOffset: Offset(1, 1),
    );

    // Act
    final changed = first.copyWith(titleBarStyle: () => FiberTitleBarStyle.unified);
    final cleared = first.copyWith(titleBarStyle: () => null);

    // Assert
    expect(changed.titleBarStyle, FiberTitleBarStyle.unified);
    expect(changed.material, first.material);
    expect(changed.isFullSizeContent, first.isFullSizeContent);
    expect(changed.cornerPreference, first.cornerPreference);
    expect(changed.trafficLightsOffset, first.trafficLightsOffset);
    expect(cleared.titleBarStyle, isNull);
  });

  test('merge of FiberWindowFacet takes titleBarStyle from the other when it sets it', () {
    // Arrange
    const first = FiberWindowFacet(
      material: FiberWindowMaterial.none,
      titleBarStyle: FiberTitleBarStyle.normal,
      isFullSizeContent: true,
      cornerPreference: FiberWindowCorner.platform,
      trafficLightsOffset: Offset(1, 1),
    );
    final other = const FiberWindowFacet().copyWith(titleBarStyle: () => FiberTitleBarStyle.unified);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.titleBarStyle, FiberTitleBarStyle.unified);
    expect(merged.material, first.material);
    expect(merged.isFullSizeContent, first.isFullSizeContent);
    expect(merged.cornerPreference, first.cornerPreference);
    expect(merged.trafficLightsOffset, first.trafficLightsOffset);
  });

  test('copyWith of FiberWindowFacet sets and clears isFullSizeContent alone', () {
    // Arrange
    const first = FiberWindowFacet(
      material: FiberWindowMaterial.none,
      titleBarStyle: FiberTitleBarStyle.normal,
      isFullSizeContent: true,
      cornerPreference: FiberWindowCorner.platform,
      trafficLightsOffset: Offset(1, 1),
    );

    // Act
    final changed = first.copyWith(isFullSizeContent: () => false);
    final cleared = first.copyWith(isFullSizeContent: () => null);

    // Assert
    expect(changed.isFullSizeContent, false);
    expect(changed.material, first.material);
    expect(changed.titleBarStyle, first.titleBarStyle);
    expect(changed.cornerPreference, first.cornerPreference);
    expect(changed.trafficLightsOffset, first.trafficLightsOffset);
    expect(cleared.isFullSizeContent, isNull);
  });

  test('merge of FiberWindowFacet takes isFullSizeContent from the other when it sets it', () {
    // Arrange
    const first = FiberWindowFacet(
      material: FiberWindowMaterial.none,
      titleBarStyle: FiberTitleBarStyle.normal,
      isFullSizeContent: true,
      cornerPreference: FiberWindowCorner.platform,
      trafficLightsOffset: Offset(1, 1),
    );
    final other = const FiberWindowFacet().copyWith(isFullSizeContent: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isFullSizeContent, false);
    expect(merged.material, first.material);
    expect(merged.titleBarStyle, first.titleBarStyle);
    expect(merged.cornerPreference, first.cornerPreference);
    expect(merged.trafficLightsOffset, first.trafficLightsOffset);
  });

  test('copyWith of FiberWindowFacet sets and clears cornerPreference alone', () {
    // Arrange
    const first = FiberWindowFacet(
      material: FiberWindowMaterial.none,
      titleBarStyle: FiberTitleBarStyle.normal,
      isFullSizeContent: true,
      cornerPreference: FiberWindowCorner.platform,
      trafficLightsOffset: Offset(1, 1),
    );

    // Act
    final changed = first.copyWith(cornerPreference: () => FiberWindowCorner.square);
    final cleared = first.copyWith(cornerPreference: () => null);

    // Assert
    expect(changed.cornerPreference, FiberWindowCorner.square);
    expect(changed.material, first.material);
    expect(changed.titleBarStyle, first.titleBarStyle);
    expect(changed.isFullSizeContent, first.isFullSizeContent);
    expect(changed.trafficLightsOffset, first.trafficLightsOffset);
    expect(cleared.cornerPreference, isNull);
  });

  test('merge of FiberWindowFacet takes cornerPreference from the other when it sets it', () {
    // Arrange
    const first = FiberWindowFacet(
      material: FiberWindowMaterial.none,
      titleBarStyle: FiberTitleBarStyle.normal,
      isFullSizeContent: true,
      cornerPreference: FiberWindowCorner.platform,
      trafficLightsOffset: Offset(1, 1),
    );
    final other = const FiberWindowFacet().copyWith(cornerPreference: () => FiberWindowCorner.square);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.cornerPreference, FiberWindowCorner.square);
    expect(merged.material, first.material);
    expect(merged.titleBarStyle, first.titleBarStyle);
    expect(merged.isFullSizeContent, first.isFullSizeContent);
    expect(merged.trafficLightsOffset, first.trafficLightsOffset);
  });

  test('copyWith of FiberWindowFacet sets and clears trafficLightsOffset alone', () {
    // Arrange
    const first = FiberWindowFacet(
      material: FiberWindowMaterial.none,
      titleBarStyle: FiberTitleBarStyle.normal,
      isFullSizeContent: true,
      cornerPreference: FiberWindowCorner.platform,
      trafficLightsOffset: Offset(1, 1),
    );

    // Act
    final changed = first.copyWith(trafficLightsOffset: () => const Offset(2, 2));
    final cleared = first.copyWith(trafficLightsOffset: () => null);

    // Assert
    expect(changed.trafficLightsOffset, const Offset(2, 2));
    expect(changed.material, first.material);
    expect(changed.titleBarStyle, first.titleBarStyle);
    expect(changed.isFullSizeContent, first.isFullSizeContent);
    expect(changed.cornerPreference, first.cornerPreference);
    expect(cleared.trafficLightsOffset, isNull);
  });

  test('merge of FiberWindowFacet takes trafficLightsOffset from the other when it sets it', () {
    // Arrange
    const first = FiberWindowFacet(
      material: FiberWindowMaterial.none,
      titleBarStyle: FiberTitleBarStyle.normal,
      isFullSizeContent: true,
      cornerPreference: FiberWindowCorner.platform,
      trafficLightsOffset: Offset(1, 1),
    );
    final other = const FiberWindowFacet().copyWith(trafficLightsOffset: () => const Offset(2, 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.trafficLightsOffset, const Offset(2, 2));
    expect(merged.material, first.material);
    expect(merged.titleBarStyle, first.titleBarStyle);
    expect(merged.isFullSizeContent, first.isFullSizeContent);
    expect(merged.cornerPreference, first.cornerPreference);
  });

  test('merge of FiberWindowFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberWindowFacet(
      material: FiberWindowMaterial.none,
      titleBarStyle: FiberTitleBarStyle.normal,
      isFullSizeContent: true,
      cornerPreference: FiberWindowCorner.platform,
      trafficLightsOffset: Offset(1, 1),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
