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
  test('two FiberBackgroundFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberBackgroundFacet(
      fill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      blendMode: BlendMode.srcOver,
      area: FiberPaintArea.borderBox,
      isIsolated: true,
      isFixedToViewport: true,
    );

    // Act
    const second = FiberBackgroundFacet(
      fill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      blendMode: BlendMode.srcOver,
      area: FiberPaintArea.borderBox,
      isIsolated: true,
      isFixedToViewport: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberBackgroundFacet(
        fill: FiberStates<FiberFill>.all(FiberFill.none()),
        blendMode: BlendMode.multiply,
        area: FiberPaintArea.contentBox,
        isIsolated: false,
        isFixedToViewport: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberBackgroundFacet sets and clears fill alone', () {
    // Arrange
    const first = FiberBackgroundFacet(
      fill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      blendMode: BlendMode.srcOver,
      area: FiberPaintArea.borderBox,
      isIsolated: true,
      isFixedToViewport: true,
    );

    // Act
    final changed = first.copyWith(fill: () => const FiberStates<FiberFill>.all(FiberFill.none()));
    final cleared = first.copyWith(fill: () => null);

    // Assert
    expect(changed.fill, const FiberStates<FiberFill>.all(FiberFill.none()));
    expect(changed.blendMode, first.blendMode);
    expect(changed.area, first.area);
    expect(changed.isIsolated, first.isIsolated);
    expect(changed.isFixedToViewport, first.isFixedToViewport);
    expect(cleared.fill, isNull);
  });

  test('merge of FiberBackgroundFacet takes fill from the other when it sets it', () {
    // Arrange
    const first = FiberBackgroundFacet(
      fill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      blendMode: BlendMode.srcOver,
      area: FiberPaintArea.borderBox,
      isIsolated: true,
      isFixedToViewport: true,
    );
    final other = const FiberBackgroundFacet().copyWith(fill: () => const FiberStates<FiberFill>.all(FiberFill.none()));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fill, const FiberStates<FiberFill>.all(FiberFill.none()));
    expect(merged.blendMode, first.blendMode);
    expect(merged.area, first.area);
    expect(merged.isIsolated, first.isIsolated);
    expect(merged.isFixedToViewport, first.isFixedToViewport);
  });

  test('copyWith of FiberBackgroundFacet sets and clears blendMode alone', () {
    // Arrange
    const first = FiberBackgroundFacet(
      fill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      blendMode: BlendMode.srcOver,
      area: FiberPaintArea.borderBox,
      isIsolated: true,
      isFixedToViewport: true,
    );

    // Act
    final changed = first.copyWith(blendMode: () => BlendMode.multiply);
    final cleared = first.copyWith(blendMode: () => null);

    // Assert
    expect(changed.blendMode, BlendMode.multiply);
    expect(changed.fill, first.fill);
    expect(changed.area, first.area);
    expect(changed.isIsolated, first.isIsolated);
    expect(changed.isFixedToViewport, first.isFixedToViewport);
    expect(cleared.blendMode, isNull);
  });

  test('merge of FiberBackgroundFacet takes blendMode from the other when it sets it', () {
    // Arrange
    const first = FiberBackgroundFacet(
      fill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      blendMode: BlendMode.srcOver,
      area: FiberPaintArea.borderBox,
      isIsolated: true,
      isFixedToViewport: true,
    );
    final other = const FiberBackgroundFacet().copyWith(blendMode: () => BlendMode.multiply);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.blendMode, BlendMode.multiply);
    expect(merged.fill, first.fill);
    expect(merged.area, first.area);
    expect(merged.isIsolated, first.isIsolated);
    expect(merged.isFixedToViewport, first.isFixedToViewport);
  });

  test('copyWith of FiberBackgroundFacet sets and clears area alone', () {
    // Arrange
    const first = FiberBackgroundFacet(
      fill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      blendMode: BlendMode.srcOver,
      area: FiberPaintArea.borderBox,
      isIsolated: true,
      isFixedToViewport: true,
    );

    // Act
    final changed = first.copyWith(area: () => FiberPaintArea.contentBox);
    final cleared = first.copyWith(area: () => null);

    // Assert
    expect(changed.area, FiberPaintArea.contentBox);
    expect(changed.fill, first.fill);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isIsolated, first.isIsolated);
    expect(changed.isFixedToViewport, first.isFixedToViewport);
    expect(cleared.area, isNull);
  });

  test('merge of FiberBackgroundFacet takes area from the other when it sets it', () {
    // Arrange
    const first = FiberBackgroundFacet(
      fill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      blendMode: BlendMode.srcOver,
      area: FiberPaintArea.borderBox,
      isIsolated: true,
      isFixedToViewport: true,
    );
    final other = const FiberBackgroundFacet().copyWith(area: () => FiberPaintArea.contentBox);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.area, FiberPaintArea.contentBox);
    expect(merged.fill, first.fill);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isIsolated, first.isIsolated);
    expect(merged.isFixedToViewport, first.isFixedToViewport);
  });

  test('copyWith of FiberBackgroundFacet sets and clears isIsolated alone', () {
    // Arrange
    const first = FiberBackgroundFacet(
      fill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      blendMode: BlendMode.srcOver,
      area: FiberPaintArea.borderBox,
      isIsolated: true,
      isFixedToViewport: true,
    );

    // Act
    final changed = first.copyWith(isIsolated: () => false);
    final cleared = first.copyWith(isIsolated: () => null);

    // Assert
    expect(changed.isIsolated, false);
    expect(changed.fill, first.fill);
    expect(changed.blendMode, first.blendMode);
    expect(changed.area, first.area);
    expect(changed.isFixedToViewport, first.isFixedToViewport);
    expect(cleared.isIsolated, isNull);
  });

  test('merge of FiberBackgroundFacet takes isIsolated from the other when it sets it', () {
    // Arrange
    const first = FiberBackgroundFacet(
      fill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      blendMode: BlendMode.srcOver,
      area: FiberPaintArea.borderBox,
      isIsolated: true,
      isFixedToViewport: true,
    );
    final other = const FiberBackgroundFacet().copyWith(isIsolated: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isIsolated, false);
    expect(merged.fill, first.fill);
    expect(merged.blendMode, first.blendMode);
    expect(merged.area, first.area);
    expect(merged.isFixedToViewport, first.isFixedToViewport);
  });

  test('copyWith of FiberBackgroundFacet sets and clears isFixedToViewport alone', () {
    // Arrange
    const first = FiberBackgroundFacet(
      fill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      blendMode: BlendMode.srcOver,
      area: FiberPaintArea.borderBox,
      isIsolated: true,
      isFixedToViewport: true,
    );

    // Act
    final changed = first.copyWith(isFixedToViewport: () => false);
    final cleared = first.copyWith(isFixedToViewport: () => null);

    // Assert
    expect(changed.isFixedToViewport, false);
    expect(changed.fill, first.fill);
    expect(changed.blendMode, first.blendMode);
    expect(changed.area, first.area);
    expect(changed.isIsolated, first.isIsolated);
    expect(cleared.isFixedToViewport, isNull);
  });

  test('merge of FiberBackgroundFacet takes isFixedToViewport from the other when it sets it', () {
    // Arrange
    const first = FiberBackgroundFacet(
      fill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      blendMode: BlendMode.srcOver,
      area: FiberPaintArea.borderBox,
      isIsolated: true,
      isFixedToViewport: true,
    );
    final other = const FiberBackgroundFacet().copyWith(isFixedToViewport: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isFixedToViewport, false);
    expect(merged.fill, first.fill);
    expect(merged.blendMode, first.blendMode);
    expect(merged.area, first.area);
    expect(merged.isIsolated, first.isIsolated);
  });

  test('merge of FiberBackgroundFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberBackgroundFacet(
      fill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      blendMode: BlendMode.srcOver,
      area: FiberPaintArea.borderBox,
      isIsolated: true,
      isFixedToViewport: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
