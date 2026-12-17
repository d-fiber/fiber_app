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
  test('two FiberMagnifierStyle with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );

    // Act
    const second = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberMagnifierStyle(
        size: Size(2, 2),
        zoom: 2,
        shape: FiberPillShape(),
        border: FiberBorderSide(width: 2),
        shadow: FiberShadowLayers(elevation: 2),
        offset: Offset(2, 2),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberMagnifierStyle sets and clears size alone', () {
    // Arrange
    const first = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );

    // Act
    final changed = first.copyWith(size: () => const Size(2, 2));
    final cleared = first.copyWith(size: () => null);

    // Assert
    expect(changed.size, const Size(2, 2));
    expect(changed.zoom, first.zoom);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.offset, first.offset);
    expect(cleared.size, isNull);
  });

  test('merge of FiberMagnifierStyle takes size from the other when it sets it', () {
    // Arrange
    const first = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );
    final other = const FiberMagnifierStyle().copyWith(size: () => const Size(2, 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.size, const Size(2, 2));
    expect(merged.zoom, first.zoom);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.offset, first.offset);
  });

  test('copyWith of FiberMagnifierStyle sets and clears zoom alone', () {
    // Arrange
    const first = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );

    // Act
    final changed = first.copyWith(zoom: () => 2);
    final cleared = first.copyWith(zoom: () => null);

    // Assert
    expect(changed.zoom, 2);
    expect(changed.size, first.size);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.offset, first.offset);
    expect(cleared.zoom, isNull);
  });

  test('merge of FiberMagnifierStyle takes zoom from the other when it sets it', () {
    // Arrange
    const first = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );
    final other = const FiberMagnifierStyle().copyWith(zoom: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.zoom, 2);
    expect(merged.size, first.size);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.offset, first.offset);
  });

  test('copyWith of FiberMagnifierStyle sets and clears shape alone', () {
    // Arrange
    const first = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );

    // Act
    final changed = first.copyWith(shape: () => const FiberPillShape());
    final cleared = first.copyWith(shape: () => null);

    // Assert
    expect(changed.shape, const FiberPillShape());
    expect(changed.size, first.size);
    expect(changed.zoom, first.zoom);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.offset, first.offset);
    expect(cleared.shape, isNull);
  });

  test('merge of FiberMagnifierStyle takes shape from the other when it sets it', () {
    // Arrange
    const first = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );
    final other = const FiberMagnifierStyle().copyWith(shape: () => const FiberPillShape());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shape, const FiberPillShape());
    expect(merged.size, first.size);
    expect(merged.zoom, first.zoom);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.offset, first.offset);
  });

  test('copyWith of FiberMagnifierStyle sets and clears border alone', () {
    // Arrange
    const first = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );

    // Act
    final changed = first.copyWith(border: () => const FiberBorderSide(width: 2));
    final cleared = first.copyWith(border: () => null);

    // Assert
    expect(changed.border, const FiberBorderSide(width: 2));
    expect(changed.size, first.size);
    expect(changed.zoom, first.zoom);
    expect(changed.shape, first.shape);
    expect(changed.shadow, first.shadow);
    expect(changed.offset, first.offset);
    expect(cleared.border, isNull);
  });

  test('merge of FiberMagnifierStyle takes border from the other when it sets it', () {
    // Arrange
    const first = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );
    final other = const FiberMagnifierStyle().copyWith(border: () => const FiberBorderSide(width: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.border, const FiberBorderSide(width: 2));
    expect(merged.size, first.size);
    expect(merged.zoom, first.zoom);
    expect(merged.shape, first.shape);
    expect(merged.shadow, first.shadow);
    expect(merged.offset, first.offset);
  });

  test('copyWith of FiberMagnifierStyle sets and clears shadow alone', () {
    // Arrange
    const first = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );

    // Act
    final changed = first.copyWith(shadow: () => const FiberShadowLayers(elevation: 2));
    final cleared = first.copyWith(shadow: () => null);

    // Assert
    expect(changed.shadow, const FiberShadowLayers(elevation: 2));
    expect(changed.size, first.size);
    expect(changed.zoom, first.zoom);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.offset, first.offset);
    expect(cleared.shadow, isNull);
  });

  test('merge of FiberMagnifierStyle takes shadow from the other when it sets it', () {
    // Arrange
    const first = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );
    final other = const FiberMagnifierStyle().copyWith(shadow: () => const FiberShadowLayers(elevation: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shadow, const FiberShadowLayers(elevation: 2));
    expect(merged.size, first.size);
    expect(merged.zoom, first.zoom);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.offset, first.offset);
  });

  test('copyWith of FiberMagnifierStyle sets and clears offset alone', () {
    // Arrange
    const first = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );

    // Act
    final changed = first.copyWith(offset: () => const Offset(2, 2));
    final cleared = first.copyWith(offset: () => null);

    // Assert
    expect(changed.offset, const Offset(2, 2));
    expect(changed.size, first.size);
    expect(changed.zoom, first.zoom);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(cleared.offset, isNull);
  });

  test('merge of FiberMagnifierStyle takes offset from the other when it sets it', () {
    // Arrange
    const first = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );
    final other = const FiberMagnifierStyle().copyWith(offset: () => const Offset(2, 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.offset, const Offset(2, 2));
    expect(merged.size, first.size);
    expect(merged.zoom, first.zoom);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
  });

  test('merge of FiberMagnifierStyle keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberMagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
