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
  test('two FiberShadowLayers with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberShadowLayers(
      layers: <FiberShadowLayer>[FiberShadowLayer(blurRadius: 1)],
      elevation: 1,
      elevationColor: Color(0xFF000001),
    );

    // Act
    const second = FiberShadowLayers(
      layers: <FiberShadowLayer>[FiberShadowLayer(blurRadius: 1)],
      elevation: 1,
      elevationColor: Color(0xFF000001),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberShadowLayers(
        layers: <FiberShadowLayer>[FiberShadowLayer(blurRadius: 2)],
        elevation: 2,
        elevationColor: Color(0xFF000002),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberShadowLayers sets and clears layers alone', () {
    // Arrange
    const first = FiberShadowLayers(
      layers: <FiberShadowLayer>[FiberShadowLayer(blurRadius: 1)],
      elevation: 1,
      elevationColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(layers: () => const <FiberShadowLayer>[FiberShadowLayer(blurRadius: 2)]);
    final cleared = first.copyWith(layers: () => null);

    // Assert
    expect(changed.layers, const <FiberShadowLayer>[FiberShadowLayer(blurRadius: 2)]);
    expect(changed.elevation, first.elevation);
    expect(changed.elevationColor, first.elevationColor);
    expect(cleared.layers, isNull);
  });

  test('merge of FiberShadowLayers takes layers from the other when it sets it', () {
    // Arrange
    const first = FiberShadowLayers(
      layers: <FiberShadowLayer>[FiberShadowLayer(blurRadius: 1)],
      elevation: 1,
      elevationColor: Color(0xFF000001),
    );
    final other = const FiberShadowLayers().copyWith(
      layers: () => const <FiberShadowLayer>[FiberShadowLayer(blurRadius: 2)],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.layers, const <FiberShadowLayer>[FiberShadowLayer(blurRadius: 2)]);
    expect(merged.elevation, first.elevation);
    expect(merged.elevationColor, first.elevationColor);
  });

  test('copyWith of FiberShadowLayers sets and clears elevation alone', () {
    // Arrange
    const first = FiberShadowLayers(
      layers: <FiberShadowLayer>[FiberShadowLayer(blurRadius: 1)],
      elevation: 1,
      elevationColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(elevation: () => 2);
    final cleared = first.copyWith(elevation: () => null);

    // Assert
    expect(changed.elevation, 2);
    expect(changed.layers, first.layers);
    expect(changed.elevationColor, first.elevationColor);
    expect(cleared.elevation, isNull);
  });

  test('merge of FiberShadowLayers takes elevation from the other when it sets it', () {
    // Arrange
    const first = FiberShadowLayers(
      layers: <FiberShadowLayer>[FiberShadowLayer(blurRadius: 1)],
      elevation: 1,
      elevationColor: Color(0xFF000001),
    );
    final other = const FiberShadowLayers().copyWith(elevation: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.elevation, 2);
    expect(merged.layers, first.layers);
    expect(merged.elevationColor, first.elevationColor);
  });

  test('copyWith of FiberShadowLayers sets and clears elevationColor alone', () {
    // Arrange
    const first = FiberShadowLayers(
      layers: <FiberShadowLayer>[FiberShadowLayer(blurRadius: 1)],
      elevation: 1,
      elevationColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(elevationColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(elevationColor: () => null);

    // Assert
    expect(changed.elevationColor, const Color(0xFF000002));
    expect(changed.layers, first.layers);
    expect(changed.elevation, first.elevation);
    expect(cleared.elevationColor, isNull);
  });

  test('merge of FiberShadowLayers takes elevationColor from the other when it sets it', () {
    // Arrange
    const first = FiberShadowLayers(
      layers: <FiberShadowLayer>[FiberShadowLayer(blurRadius: 1)],
      elevation: 1,
      elevationColor: Color(0xFF000001),
    );
    final other = const FiberShadowLayers().copyWith(elevationColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.elevationColor, const Color(0xFF000002));
    expect(merged.layers, first.layers);
    expect(merged.elevation, first.elevation);
  });

  test('merge of FiberShadowLayers keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberShadowLayers(
      layers: <FiberShadowLayer>[FiberShadowLayer(blurRadius: 1)],
      elevation: 1,
      elevationColor: Color(0xFF000001),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
