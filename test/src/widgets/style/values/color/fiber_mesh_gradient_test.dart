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
  test('two FiberMeshGradient with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberMeshGradient(
      columns: 1,
      rows: 1,
      points: <Offset>[Offset(1, 1)],
      colors: <Color>[Color(0xFF000001)],
    );

    // Act
    const second = FiberMeshGradient(
      columns: 1,
      rows: 1,
      points: <Offset>[Offset(1, 1)],
      colors: <Color>[Color(0xFF000001)],
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberMeshGradient(columns: 2, rows: 2, points: <Offset>[Offset(2, 2)], colors: <Color>[Color(0xFF000002)]),
      isNot(first),
    );
  });

  test('copyWith of FiberMeshGradient changes columns alone', () {
    // Arrange
    const first = FiberMeshGradient(
      columns: 1,
      rows: 1,
      points: <Offset>[Offset(1, 1)],
      colors: <Color>[Color(0xFF000001)],
    );

    // Act
    final changed = first.copyWith(columns: 2);

    // Assert
    expect(changed.columns, 2);
    expect(changed.rows, first.rows);
    expect(changed.points, first.points);
    expect(changed.colors, first.colors);
  });

  test('copyWith of FiberMeshGradient changes rows alone', () {
    // Arrange
    const first = FiberMeshGradient(
      columns: 1,
      rows: 1,
      points: <Offset>[Offset(1, 1)],
      colors: <Color>[Color(0xFF000001)],
    );

    // Act
    final changed = first.copyWith(rows: 2);

    // Assert
    expect(changed.rows, 2);
    expect(changed.columns, first.columns);
    expect(changed.points, first.points);
    expect(changed.colors, first.colors);
  });

  test('copyWith of FiberMeshGradient changes points alone', () {
    // Arrange
    const first = FiberMeshGradient(
      columns: 1,
      rows: 1,
      points: <Offset>[Offset(1, 1)],
      colors: <Color>[Color(0xFF000001)],
    );

    // Act
    final changed = first.copyWith(points: const <Offset>[Offset(2, 2)]);

    // Assert
    expect(changed.points, const <Offset>[Offset(2, 2)]);
    expect(changed.columns, first.columns);
    expect(changed.rows, first.rows);
    expect(changed.colors, first.colors);
  });

  test('copyWith of FiberMeshGradient changes colors alone', () {
    // Arrange
    const first = FiberMeshGradient(
      columns: 1,
      rows: 1,
      points: <Offset>[Offset(1, 1)],
      colors: <Color>[Color(0xFF000001)],
    );

    // Act
    final changed = first.copyWith(colors: const <Color>[Color(0xFF000002)]);

    // Assert
    expect(changed.colors, const <Color>[Color(0xFF000002)]);
    expect(changed.columns, first.columns);
    expect(changed.rows, first.rows);
    expect(changed.points, first.points);
  });

  test('merge of FiberMeshGradient keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberMeshGradient(
      columns: 1,
      rows: 1,
      points: <Offset>[Offset(1, 1)],
      colors: <Color>[Color(0xFF000001)],
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
