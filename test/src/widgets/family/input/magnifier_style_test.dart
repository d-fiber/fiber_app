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
  test('two MagnifierStyle with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );

    // Act
    const second = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const MagnifierStyle(
        size: Size(2, 2),
        zoom: 2,
        shape: PillShape(),
        border: StrokeSide(width: 2),
        shadow: ShadowLayers(elevation: 2),
        offset: Offset(2, 2),
      ),
      isNot(first),
    );
  });

  test('copyWith of MagnifierStyle sets and clears size alone', () {
    // Arrange
    const first = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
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

  test('merge of MagnifierStyle takes size from the other when it sets it', () {
    // Arrange
    const first = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );
    final other = const MagnifierStyle().copyWith(size: () => const Size(2, 2));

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

  test('copyWith of MagnifierStyle sets and clears zoom alone', () {
    // Arrange
    const first = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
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

  test('merge of MagnifierStyle takes zoom from the other when it sets it', () {
    // Arrange
    const first = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );
    final other = const MagnifierStyle().copyWith(zoom: () => 2);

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

  test('copyWith of MagnifierStyle sets and clears shape alone', () {
    // Arrange
    const first = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );

    // Act
    final changed = first.copyWith(shape: () => const PillShape());
    final cleared = first.copyWith(shape: () => null);

    // Assert
    expect(changed.shape, const PillShape());
    expect(changed.size, first.size);
    expect(changed.zoom, first.zoom);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.offset, first.offset);
    expect(cleared.shape, isNull);
  });

  test('merge of MagnifierStyle takes shape from the other when it sets it', () {
    // Arrange
    const first = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );
    final other = const MagnifierStyle().copyWith(shape: () => const PillShape());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shape, const PillShape());
    expect(merged.size, first.size);
    expect(merged.zoom, first.zoom);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.offset, first.offset);
  });

  test('copyWith of MagnifierStyle sets and clears border alone', () {
    // Arrange
    const first = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );

    // Act
    final changed = first.copyWith(border: () => const StrokeSide(width: 2));
    final cleared = first.copyWith(border: () => null);

    // Assert
    expect(changed.border, const StrokeSide(width: 2));
    expect(changed.size, first.size);
    expect(changed.zoom, first.zoom);
    expect(changed.shape, first.shape);
    expect(changed.shadow, first.shadow);
    expect(changed.offset, first.offset);
    expect(cleared.border, isNull);
  });

  test('merge of MagnifierStyle takes border from the other when it sets it', () {
    // Arrange
    const first = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );
    final other = const MagnifierStyle().copyWith(border: () => const StrokeSide(width: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.border, const StrokeSide(width: 2));
    expect(merged.size, first.size);
    expect(merged.zoom, first.zoom);
    expect(merged.shape, first.shape);
    expect(merged.shadow, first.shadow);
    expect(merged.offset, first.offset);
  });

  test('copyWith of MagnifierStyle sets and clears shadow alone', () {
    // Arrange
    const first = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );

    // Act
    final changed = first.copyWith(shadow: () => const ShadowLayers(elevation: 2));
    final cleared = first.copyWith(shadow: () => null);

    // Assert
    expect(changed.shadow, const ShadowLayers(elevation: 2));
    expect(changed.size, first.size);
    expect(changed.zoom, first.zoom);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.offset, first.offset);
    expect(cleared.shadow, isNull);
  });

  test('merge of MagnifierStyle takes shadow from the other when it sets it', () {
    // Arrange
    const first = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );
    final other = const MagnifierStyle().copyWith(shadow: () => const ShadowLayers(elevation: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shadow, const ShadowLayers(elevation: 2));
    expect(merged.size, first.size);
    expect(merged.zoom, first.zoom);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.offset, first.offset);
  });

  test('copyWith of MagnifierStyle sets and clears offset alone', () {
    // Arrange
    const first = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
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

  test('merge of MagnifierStyle takes offset from the other when it sets it', () {
    // Arrange
    const first = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
      offset: Offset(1, 1),
    );
    final other = const MagnifierStyle().copyWith(offset: () => const Offset(2, 2));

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

  test('merge of MagnifierStyle keeps every value when the other is null or sets none', () {
    // Arrange
    const first = MagnifierStyle(
      size: Size(1, 1),
      zoom: 1,
      shape: RectangleShape(),
      border: StrokeSide(width: 1),
      shadow: ShadowLayers(elevation: 1),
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
