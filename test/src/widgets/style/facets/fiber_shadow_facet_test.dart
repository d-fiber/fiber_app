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
  test('two FiberShadowFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberShadowFacet(
      layers: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isKnockedOut: true,
    );

    // Act
    const second = FiberShadowFacet(
      layers: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isKnockedOut: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberShadowFacet(
        layers: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 2)),
        isKnockedOut: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberShadowFacet sets and clears layers alone', () {
    // Arrange
    const first = FiberShadowFacet(
      layers: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isKnockedOut: true,
    );

    // Act
    final changed = first.copyWith(
      layers: () => const FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 2)),
    );
    final cleared = first.copyWith(layers: () => null);

    // Assert
    expect(changed.layers, const FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 2)));
    expect(changed.isKnockedOut, first.isKnockedOut);
    expect(cleared.layers, isNull);
  });

  test('merge of FiberShadowFacet takes layers from the other when it sets it', () {
    // Arrange
    const first = FiberShadowFacet(
      layers: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isKnockedOut: true,
    );
    final other = const FiberShadowFacet().copyWith(
      layers: () => const FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 2)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.layers, const FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 2)));
    expect(merged.isKnockedOut, first.isKnockedOut);
  });

  test('copyWith of FiberShadowFacet sets and clears isKnockedOut alone', () {
    // Arrange
    const first = FiberShadowFacet(
      layers: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isKnockedOut: true,
    );

    // Act
    final changed = first.copyWith(isKnockedOut: () => false);
    final cleared = first.copyWith(isKnockedOut: () => null);

    // Assert
    expect(changed.isKnockedOut, false);
    expect(changed.layers, first.layers);
    expect(cleared.isKnockedOut, isNull);
  });

  test('merge of FiberShadowFacet takes isKnockedOut from the other when it sets it', () {
    // Arrange
    const first = FiberShadowFacet(
      layers: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isKnockedOut: true,
    );
    final other = const FiberShadowFacet().copyWith(isKnockedOut: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isKnockedOut, false);
    expect(merged.layers, first.layers);
  });

  test('merge of FiberShadowFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberShadowFacet(
      layers: FiberStates<FiberShadowLayers>.all(FiberShadowLayers(elevation: 1)),
      isKnockedOut: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
