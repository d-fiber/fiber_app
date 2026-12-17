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
  test('two FiberGridFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Act
    const second = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberGridFacet(
        columns: FiberResponsive<int>.all(2),
        minItemWidth: 2,
        columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.auto)],
        rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.auto)],
        rowGap: 2,
        columnGap: 2,
        areas: <String>['b'],
        isMasonry: false,
        itemAspectRatio: 2,
        columnSpan: 2,
        rowSpan: 2,
        area: 'b',
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberGridFacet sets and clears columns alone', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Act
    final changed = first.copyWith(columns: () => const FiberResponsive<int>.all(2));
    final cleared = first.copyWith(columns: () => null);

    // Assert
    expect(changed.columns, const FiberResponsive<int>.all(2));
    expect(changed.minItemWidth, first.minItemWidth);
    expect(changed.columnTracks, first.columnTracks);
    expect(changed.rowTracks, first.rowTracks);
    expect(changed.rowGap, first.rowGap);
    expect(changed.columnGap, first.columnGap);
    expect(changed.areas, first.areas);
    expect(changed.isMasonry, first.isMasonry);
    expect(changed.itemAspectRatio, first.itemAspectRatio);
    expect(changed.columnSpan, first.columnSpan);
    expect(changed.rowSpan, first.rowSpan);
    expect(changed.area, first.area);
    expect(cleared.columns, isNull);
  });

  test('merge of FiberGridFacet takes columns from the other when it sets it', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );
    final other = const FiberGridFacet().copyWith(columns: () => const FiberResponsive<int>.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.columns, const FiberResponsive<int>.all(2));
    expect(merged.minItemWidth, first.minItemWidth);
    expect(merged.columnTracks, first.columnTracks);
    expect(merged.rowTracks, first.rowTracks);
    expect(merged.rowGap, first.rowGap);
    expect(merged.columnGap, first.columnGap);
    expect(merged.areas, first.areas);
    expect(merged.isMasonry, first.isMasonry);
    expect(merged.itemAspectRatio, first.itemAspectRatio);
    expect(merged.columnSpan, first.columnSpan);
    expect(merged.rowSpan, first.rowSpan);
    expect(merged.area, first.area);
  });

  test('copyWith of FiberGridFacet sets and clears minItemWidth alone', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Act
    final changed = first.copyWith(minItemWidth: () => 2);
    final cleared = first.copyWith(minItemWidth: () => null);

    // Assert
    expect(changed.minItemWidth, 2);
    expect(changed.columns, first.columns);
    expect(changed.columnTracks, first.columnTracks);
    expect(changed.rowTracks, first.rowTracks);
    expect(changed.rowGap, first.rowGap);
    expect(changed.columnGap, first.columnGap);
    expect(changed.areas, first.areas);
    expect(changed.isMasonry, first.isMasonry);
    expect(changed.itemAspectRatio, first.itemAspectRatio);
    expect(changed.columnSpan, first.columnSpan);
    expect(changed.rowSpan, first.rowSpan);
    expect(changed.area, first.area);
    expect(cleared.minItemWidth, isNull);
  });

  test('merge of FiberGridFacet takes minItemWidth from the other when it sets it', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );
    final other = const FiberGridFacet().copyWith(minItemWidth: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.minItemWidth, 2);
    expect(merged.columns, first.columns);
    expect(merged.columnTracks, first.columnTracks);
    expect(merged.rowTracks, first.rowTracks);
    expect(merged.rowGap, first.rowGap);
    expect(merged.columnGap, first.columnGap);
    expect(merged.areas, first.areas);
    expect(merged.isMasonry, first.isMasonry);
    expect(merged.itemAspectRatio, first.itemAspectRatio);
    expect(merged.columnSpan, first.columnSpan);
    expect(merged.rowSpan, first.rowSpan);
    expect(merged.area, first.area);
  });

  test('copyWith of FiberGridFacet sets and clears columnTracks alone', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Act
    final changed = first.copyWith(
      columnTracks: () => const <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.auto)],
    );
    final cleared = first.copyWith(columnTracks: () => null);

    // Assert
    expect(changed.columnTracks, const <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.auto)]);
    expect(changed.columns, first.columns);
    expect(changed.minItemWidth, first.minItemWidth);
    expect(changed.rowTracks, first.rowTracks);
    expect(changed.rowGap, first.rowGap);
    expect(changed.columnGap, first.columnGap);
    expect(changed.areas, first.areas);
    expect(changed.isMasonry, first.isMasonry);
    expect(changed.itemAspectRatio, first.itemAspectRatio);
    expect(changed.columnSpan, first.columnSpan);
    expect(changed.rowSpan, first.rowSpan);
    expect(changed.area, first.area);
    expect(cleared.columnTracks, isNull);
  });

  test('merge of FiberGridFacet takes columnTracks from the other when it sets it', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );
    final other = const FiberGridFacet().copyWith(
      columnTracks: () => const <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.auto)],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.columnTracks, const <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.auto)]);
    expect(merged.columns, first.columns);
    expect(merged.minItemWidth, first.minItemWidth);
    expect(merged.rowTracks, first.rowTracks);
    expect(merged.rowGap, first.rowGap);
    expect(merged.columnGap, first.columnGap);
    expect(merged.areas, first.areas);
    expect(merged.isMasonry, first.isMasonry);
    expect(merged.itemAspectRatio, first.itemAspectRatio);
    expect(merged.columnSpan, first.columnSpan);
    expect(merged.rowSpan, first.rowSpan);
    expect(merged.area, first.area);
  });

  test('copyWith of FiberGridFacet sets and clears rowTracks alone', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Act
    final changed = first.copyWith(
      rowTracks: () => const <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.auto)],
    );
    final cleared = first.copyWith(rowTracks: () => null);

    // Assert
    expect(changed.rowTracks, const <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.auto)]);
    expect(changed.columns, first.columns);
    expect(changed.minItemWidth, first.minItemWidth);
    expect(changed.columnTracks, first.columnTracks);
    expect(changed.rowGap, first.rowGap);
    expect(changed.columnGap, first.columnGap);
    expect(changed.areas, first.areas);
    expect(changed.isMasonry, first.isMasonry);
    expect(changed.itemAspectRatio, first.itemAspectRatio);
    expect(changed.columnSpan, first.columnSpan);
    expect(changed.rowSpan, first.rowSpan);
    expect(changed.area, first.area);
    expect(cleared.rowTracks, isNull);
  });

  test('merge of FiberGridFacet takes rowTracks from the other when it sets it', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );
    final other = const FiberGridFacet().copyWith(
      rowTracks: () => const <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.auto)],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.rowTracks, const <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.auto)]);
    expect(merged.columns, first.columns);
    expect(merged.minItemWidth, first.minItemWidth);
    expect(merged.columnTracks, first.columnTracks);
    expect(merged.rowGap, first.rowGap);
    expect(merged.columnGap, first.columnGap);
    expect(merged.areas, first.areas);
    expect(merged.isMasonry, first.isMasonry);
    expect(merged.itemAspectRatio, first.itemAspectRatio);
    expect(merged.columnSpan, first.columnSpan);
    expect(merged.rowSpan, first.rowSpan);
    expect(merged.area, first.area);
  });

  test('copyWith of FiberGridFacet sets and clears rowGap alone', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Act
    final changed = first.copyWith(rowGap: () => 2);
    final cleared = first.copyWith(rowGap: () => null);

    // Assert
    expect(changed.rowGap, 2);
    expect(changed.columns, first.columns);
    expect(changed.minItemWidth, first.minItemWidth);
    expect(changed.columnTracks, first.columnTracks);
    expect(changed.rowTracks, first.rowTracks);
    expect(changed.columnGap, first.columnGap);
    expect(changed.areas, first.areas);
    expect(changed.isMasonry, first.isMasonry);
    expect(changed.itemAspectRatio, first.itemAspectRatio);
    expect(changed.columnSpan, first.columnSpan);
    expect(changed.rowSpan, first.rowSpan);
    expect(changed.area, first.area);
    expect(cleared.rowGap, isNull);
  });

  test('merge of FiberGridFacet takes rowGap from the other when it sets it', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );
    final other = const FiberGridFacet().copyWith(rowGap: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.rowGap, 2);
    expect(merged.columns, first.columns);
    expect(merged.minItemWidth, first.minItemWidth);
    expect(merged.columnTracks, first.columnTracks);
    expect(merged.rowTracks, first.rowTracks);
    expect(merged.columnGap, first.columnGap);
    expect(merged.areas, first.areas);
    expect(merged.isMasonry, first.isMasonry);
    expect(merged.itemAspectRatio, first.itemAspectRatio);
    expect(merged.columnSpan, first.columnSpan);
    expect(merged.rowSpan, first.rowSpan);
    expect(merged.area, first.area);
  });

  test('copyWith of FiberGridFacet sets and clears columnGap alone', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Act
    final changed = first.copyWith(columnGap: () => 2);
    final cleared = first.copyWith(columnGap: () => null);

    // Assert
    expect(changed.columnGap, 2);
    expect(changed.columns, first.columns);
    expect(changed.minItemWidth, first.minItemWidth);
    expect(changed.columnTracks, first.columnTracks);
    expect(changed.rowTracks, first.rowTracks);
    expect(changed.rowGap, first.rowGap);
    expect(changed.areas, first.areas);
    expect(changed.isMasonry, first.isMasonry);
    expect(changed.itemAspectRatio, first.itemAspectRatio);
    expect(changed.columnSpan, first.columnSpan);
    expect(changed.rowSpan, first.rowSpan);
    expect(changed.area, first.area);
    expect(cleared.columnGap, isNull);
  });

  test('merge of FiberGridFacet takes columnGap from the other when it sets it', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );
    final other = const FiberGridFacet().copyWith(columnGap: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.columnGap, 2);
    expect(merged.columns, first.columns);
    expect(merged.minItemWidth, first.minItemWidth);
    expect(merged.columnTracks, first.columnTracks);
    expect(merged.rowTracks, first.rowTracks);
    expect(merged.rowGap, first.rowGap);
    expect(merged.areas, first.areas);
    expect(merged.isMasonry, first.isMasonry);
    expect(merged.itemAspectRatio, first.itemAspectRatio);
    expect(merged.columnSpan, first.columnSpan);
    expect(merged.rowSpan, first.rowSpan);
    expect(merged.area, first.area);
  });

  test('copyWith of FiberGridFacet sets and clears areas alone', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Act
    final changed = first.copyWith(areas: () => const <String>['b']);
    final cleared = first.copyWith(areas: () => null);

    // Assert
    expect(changed.areas, const <String>['b']);
    expect(changed.columns, first.columns);
    expect(changed.minItemWidth, first.minItemWidth);
    expect(changed.columnTracks, first.columnTracks);
    expect(changed.rowTracks, first.rowTracks);
    expect(changed.rowGap, first.rowGap);
    expect(changed.columnGap, first.columnGap);
    expect(changed.isMasonry, first.isMasonry);
    expect(changed.itemAspectRatio, first.itemAspectRatio);
    expect(changed.columnSpan, first.columnSpan);
    expect(changed.rowSpan, first.rowSpan);
    expect(changed.area, first.area);
    expect(cleared.areas, isNull);
  });

  test('merge of FiberGridFacet takes areas from the other when it sets it', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );
    final other = const FiberGridFacet().copyWith(areas: () => const <String>['b']);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.areas, const <String>['b']);
    expect(merged.columns, first.columns);
    expect(merged.minItemWidth, first.minItemWidth);
    expect(merged.columnTracks, first.columnTracks);
    expect(merged.rowTracks, first.rowTracks);
    expect(merged.rowGap, first.rowGap);
    expect(merged.columnGap, first.columnGap);
    expect(merged.isMasonry, first.isMasonry);
    expect(merged.itemAspectRatio, first.itemAspectRatio);
    expect(merged.columnSpan, first.columnSpan);
    expect(merged.rowSpan, first.rowSpan);
    expect(merged.area, first.area);
  });

  test('copyWith of FiberGridFacet sets and clears isMasonry alone', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Act
    final changed = first.copyWith(isMasonry: () => false);
    final cleared = first.copyWith(isMasonry: () => null);

    // Assert
    expect(changed.isMasonry, false);
    expect(changed.columns, first.columns);
    expect(changed.minItemWidth, first.minItemWidth);
    expect(changed.columnTracks, first.columnTracks);
    expect(changed.rowTracks, first.rowTracks);
    expect(changed.rowGap, first.rowGap);
    expect(changed.columnGap, first.columnGap);
    expect(changed.areas, first.areas);
    expect(changed.itemAspectRatio, first.itemAspectRatio);
    expect(changed.columnSpan, first.columnSpan);
    expect(changed.rowSpan, first.rowSpan);
    expect(changed.area, first.area);
    expect(cleared.isMasonry, isNull);
  });

  test('merge of FiberGridFacet takes isMasonry from the other when it sets it', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );
    final other = const FiberGridFacet().copyWith(isMasonry: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isMasonry, false);
    expect(merged.columns, first.columns);
    expect(merged.minItemWidth, first.minItemWidth);
    expect(merged.columnTracks, first.columnTracks);
    expect(merged.rowTracks, first.rowTracks);
    expect(merged.rowGap, first.rowGap);
    expect(merged.columnGap, first.columnGap);
    expect(merged.areas, first.areas);
    expect(merged.itemAspectRatio, first.itemAspectRatio);
    expect(merged.columnSpan, first.columnSpan);
    expect(merged.rowSpan, first.rowSpan);
    expect(merged.area, first.area);
  });

  test('copyWith of FiberGridFacet sets and clears itemAspectRatio alone', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Act
    final changed = first.copyWith(itemAspectRatio: () => 2);
    final cleared = first.copyWith(itemAspectRatio: () => null);

    // Assert
    expect(changed.itemAspectRatio, 2);
    expect(changed.columns, first.columns);
    expect(changed.minItemWidth, first.minItemWidth);
    expect(changed.columnTracks, first.columnTracks);
    expect(changed.rowTracks, first.rowTracks);
    expect(changed.rowGap, first.rowGap);
    expect(changed.columnGap, first.columnGap);
    expect(changed.areas, first.areas);
    expect(changed.isMasonry, first.isMasonry);
    expect(changed.columnSpan, first.columnSpan);
    expect(changed.rowSpan, first.rowSpan);
    expect(changed.area, first.area);
    expect(cleared.itemAspectRatio, isNull);
  });

  test('merge of FiberGridFacet takes itemAspectRatio from the other when it sets it', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );
    final other = const FiberGridFacet().copyWith(itemAspectRatio: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.itemAspectRatio, 2);
    expect(merged.columns, first.columns);
    expect(merged.minItemWidth, first.minItemWidth);
    expect(merged.columnTracks, first.columnTracks);
    expect(merged.rowTracks, first.rowTracks);
    expect(merged.rowGap, first.rowGap);
    expect(merged.columnGap, first.columnGap);
    expect(merged.areas, first.areas);
    expect(merged.isMasonry, first.isMasonry);
    expect(merged.columnSpan, first.columnSpan);
    expect(merged.rowSpan, first.rowSpan);
    expect(merged.area, first.area);
  });

  test('copyWith of FiberGridFacet sets and clears columnSpan alone', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Act
    final changed = first.copyWith(columnSpan: () => 2);
    final cleared = first.copyWith(columnSpan: () => null);

    // Assert
    expect(changed.columnSpan, 2);
    expect(changed.columns, first.columns);
    expect(changed.minItemWidth, first.minItemWidth);
    expect(changed.columnTracks, first.columnTracks);
    expect(changed.rowTracks, first.rowTracks);
    expect(changed.rowGap, first.rowGap);
    expect(changed.columnGap, first.columnGap);
    expect(changed.areas, first.areas);
    expect(changed.isMasonry, first.isMasonry);
    expect(changed.itemAspectRatio, first.itemAspectRatio);
    expect(changed.rowSpan, first.rowSpan);
    expect(changed.area, first.area);
    expect(cleared.columnSpan, isNull);
  });

  test('merge of FiberGridFacet takes columnSpan from the other when it sets it', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );
    final other = const FiberGridFacet().copyWith(columnSpan: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.columnSpan, 2);
    expect(merged.columns, first.columns);
    expect(merged.minItemWidth, first.minItemWidth);
    expect(merged.columnTracks, first.columnTracks);
    expect(merged.rowTracks, first.rowTracks);
    expect(merged.rowGap, first.rowGap);
    expect(merged.columnGap, first.columnGap);
    expect(merged.areas, first.areas);
    expect(merged.isMasonry, first.isMasonry);
    expect(merged.itemAspectRatio, first.itemAspectRatio);
    expect(merged.rowSpan, first.rowSpan);
    expect(merged.area, first.area);
  });

  test('copyWith of FiberGridFacet sets and clears rowSpan alone', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Act
    final changed = first.copyWith(rowSpan: () => 2);
    final cleared = first.copyWith(rowSpan: () => null);

    // Assert
    expect(changed.rowSpan, 2);
    expect(changed.columns, first.columns);
    expect(changed.minItemWidth, first.minItemWidth);
    expect(changed.columnTracks, first.columnTracks);
    expect(changed.rowTracks, first.rowTracks);
    expect(changed.rowGap, first.rowGap);
    expect(changed.columnGap, first.columnGap);
    expect(changed.areas, first.areas);
    expect(changed.isMasonry, first.isMasonry);
    expect(changed.itemAspectRatio, first.itemAspectRatio);
    expect(changed.columnSpan, first.columnSpan);
    expect(changed.area, first.area);
    expect(cleared.rowSpan, isNull);
  });

  test('merge of FiberGridFacet takes rowSpan from the other when it sets it', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );
    final other = const FiberGridFacet().copyWith(rowSpan: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.rowSpan, 2);
    expect(merged.columns, first.columns);
    expect(merged.minItemWidth, first.minItemWidth);
    expect(merged.columnTracks, first.columnTracks);
    expect(merged.rowTracks, first.rowTracks);
    expect(merged.rowGap, first.rowGap);
    expect(merged.columnGap, first.columnGap);
    expect(merged.areas, first.areas);
    expect(merged.isMasonry, first.isMasonry);
    expect(merged.itemAspectRatio, first.itemAspectRatio);
    expect(merged.columnSpan, first.columnSpan);
    expect(merged.area, first.area);
  });

  test('copyWith of FiberGridFacet sets and clears area alone', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Act
    final changed = first.copyWith(area: () => 'b');
    final cleared = first.copyWith(area: () => null);

    // Assert
    expect(changed.area, 'b');
    expect(changed.columns, first.columns);
    expect(changed.minItemWidth, first.minItemWidth);
    expect(changed.columnTracks, first.columnTracks);
    expect(changed.rowTracks, first.rowTracks);
    expect(changed.rowGap, first.rowGap);
    expect(changed.columnGap, first.columnGap);
    expect(changed.areas, first.areas);
    expect(changed.isMasonry, first.isMasonry);
    expect(changed.itemAspectRatio, first.itemAspectRatio);
    expect(changed.columnSpan, first.columnSpan);
    expect(changed.rowSpan, first.rowSpan);
    expect(cleared.area, isNull);
  });

  test('merge of FiberGridFacet takes area from the other when it sets it', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );
    final other = const FiberGridFacet().copyWith(area: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.area, 'b');
    expect(merged.columns, first.columns);
    expect(merged.minItemWidth, first.minItemWidth);
    expect(merged.columnTracks, first.columnTracks);
    expect(merged.rowTracks, first.rowTracks);
    expect(merged.rowGap, first.rowGap);
    expect(merged.columnGap, first.columnGap);
    expect(merged.areas, first.areas);
    expect(merged.isMasonry, first.isMasonry);
    expect(merged.itemAspectRatio, first.itemAspectRatio);
    expect(merged.columnSpan, first.columnSpan);
    expect(merged.rowSpan, first.rowSpan);
  });

  test('merge of FiberGridFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberGridFacet(
      columns: FiberResponsive<int>.all(1),
      minItemWidth: 1,
      columnTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowTracks: <FiberGridTrack>[FiberGridTrack(kind: FiberGridTrackKind.fixed)],
      rowGap: 1,
      columnGap: 1,
      areas: <String>['a'],
      isMasonry: true,
      itemAspectRatio: 1,
      columnSpan: 1,
      rowSpan: 1,
      area: 'a',
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
