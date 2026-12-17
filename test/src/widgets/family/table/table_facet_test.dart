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
  test('two TableFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );

    // Act
    const second = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const TableFacet(
        columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.flex)],
        rowHeight: 2,
        isHeaderSticky: false,
        stripeFill: Fill.none(),
        cellPadding: EdgeInsets.all(2),
        horizontalInnerBorder: StrokeSide(width: 2),
        verticalInnerBorder: StrokeSide(width: 2),
        outerBorder: StrokeSides.all(StrokeSide(width: 2)),
        isCollapsed: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of TableFacet sets and clears columnWidths alone', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );

    // Act
    final changed = first.copyWith(columnWidths: () => const <ColumnWidth>[ColumnWidth(kind: TableColumnKind.flex)]);
    final cleared = first.copyWith(columnWidths: () => null);

    // Assert
    expect(changed.columnWidths, const <ColumnWidth>[ColumnWidth(kind: TableColumnKind.flex)]);
    expect(changed.rowHeight, first.rowHeight);
    expect(changed.isHeaderSticky, first.isHeaderSticky);
    expect(changed.stripeFill, first.stripeFill);
    expect(changed.cellPadding, first.cellPadding);
    expect(changed.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(changed.verticalInnerBorder, first.verticalInnerBorder);
    expect(changed.outerBorder, first.outerBorder);
    expect(changed.isCollapsed, first.isCollapsed);
    expect(cleared.columnWidths, isNull);
  });

  test('merge of TableFacet takes columnWidths from the other when it sets it', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );
    final other = const TableFacet().copyWith(
      columnWidths: () => const <ColumnWidth>[ColumnWidth(kind: TableColumnKind.flex)],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.columnWidths, const <ColumnWidth>[ColumnWidth(kind: TableColumnKind.flex)]);
    expect(merged.rowHeight, first.rowHeight);
    expect(merged.isHeaderSticky, first.isHeaderSticky);
    expect(merged.stripeFill, first.stripeFill);
    expect(merged.cellPadding, first.cellPadding);
    expect(merged.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(merged.verticalInnerBorder, first.verticalInnerBorder);
    expect(merged.outerBorder, first.outerBorder);
    expect(merged.isCollapsed, first.isCollapsed);
  });

  test('copyWith of TableFacet sets and clears rowHeight alone', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );

    // Act
    final changed = first.copyWith(rowHeight: () => 2);
    final cleared = first.copyWith(rowHeight: () => null);

    // Assert
    expect(changed.rowHeight, 2);
    expect(changed.columnWidths, first.columnWidths);
    expect(changed.isHeaderSticky, first.isHeaderSticky);
    expect(changed.stripeFill, first.stripeFill);
    expect(changed.cellPadding, first.cellPadding);
    expect(changed.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(changed.verticalInnerBorder, first.verticalInnerBorder);
    expect(changed.outerBorder, first.outerBorder);
    expect(changed.isCollapsed, first.isCollapsed);
    expect(cleared.rowHeight, isNull);
  });

  test('merge of TableFacet takes rowHeight from the other when it sets it', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );
    final other = const TableFacet().copyWith(rowHeight: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.rowHeight, 2);
    expect(merged.columnWidths, first.columnWidths);
    expect(merged.isHeaderSticky, first.isHeaderSticky);
    expect(merged.stripeFill, first.stripeFill);
    expect(merged.cellPadding, first.cellPadding);
    expect(merged.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(merged.verticalInnerBorder, first.verticalInnerBorder);
    expect(merged.outerBorder, first.outerBorder);
    expect(merged.isCollapsed, first.isCollapsed);
  });

  test('copyWith of TableFacet sets and clears isHeaderSticky alone', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );

    // Act
    final changed = first.copyWith(isHeaderSticky: () => false);
    final cleared = first.copyWith(isHeaderSticky: () => null);

    // Assert
    expect(changed.isHeaderSticky, false);
    expect(changed.columnWidths, first.columnWidths);
    expect(changed.rowHeight, first.rowHeight);
    expect(changed.stripeFill, first.stripeFill);
    expect(changed.cellPadding, first.cellPadding);
    expect(changed.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(changed.verticalInnerBorder, first.verticalInnerBorder);
    expect(changed.outerBorder, first.outerBorder);
    expect(changed.isCollapsed, first.isCollapsed);
    expect(cleared.isHeaderSticky, isNull);
  });

  test('merge of TableFacet takes isHeaderSticky from the other when it sets it', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );
    final other = const TableFacet().copyWith(isHeaderSticky: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isHeaderSticky, false);
    expect(merged.columnWidths, first.columnWidths);
    expect(merged.rowHeight, first.rowHeight);
    expect(merged.stripeFill, first.stripeFill);
    expect(merged.cellPadding, first.cellPadding);
    expect(merged.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(merged.verticalInnerBorder, first.verticalInnerBorder);
    expect(merged.outerBorder, first.outerBorder);
    expect(merged.isCollapsed, first.isCollapsed);
  });

  test('copyWith of TableFacet sets and clears stripeFill alone', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );

    // Act
    final changed = first.copyWith(stripeFill: () => const Fill.none());
    final cleared = first.copyWith(stripeFill: () => null);

    // Assert
    expect(changed.stripeFill, const Fill.none());
    expect(changed.columnWidths, first.columnWidths);
    expect(changed.rowHeight, first.rowHeight);
    expect(changed.isHeaderSticky, first.isHeaderSticky);
    expect(changed.cellPadding, first.cellPadding);
    expect(changed.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(changed.verticalInnerBorder, first.verticalInnerBorder);
    expect(changed.outerBorder, first.outerBorder);
    expect(changed.isCollapsed, first.isCollapsed);
    expect(cleared.stripeFill, isNull);
  });

  test('merge of TableFacet takes stripeFill from the other when it sets it', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );
    final other = const TableFacet().copyWith(stripeFill: () => const Fill.none());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.stripeFill, const Fill.none());
    expect(merged.columnWidths, first.columnWidths);
    expect(merged.rowHeight, first.rowHeight);
    expect(merged.isHeaderSticky, first.isHeaderSticky);
    expect(merged.cellPadding, first.cellPadding);
    expect(merged.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(merged.verticalInnerBorder, first.verticalInnerBorder);
    expect(merged.outerBorder, first.outerBorder);
    expect(merged.isCollapsed, first.isCollapsed);
  });

  test('copyWith of TableFacet sets and clears cellPadding alone', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );

    // Act
    final changed = first.copyWith(cellPadding: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(cellPadding: () => null);

    // Assert
    expect(changed.cellPadding, const EdgeInsets.all(2));
    expect(changed.columnWidths, first.columnWidths);
    expect(changed.rowHeight, first.rowHeight);
    expect(changed.isHeaderSticky, first.isHeaderSticky);
    expect(changed.stripeFill, first.stripeFill);
    expect(changed.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(changed.verticalInnerBorder, first.verticalInnerBorder);
    expect(changed.outerBorder, first.outerBorder);
    expect(changed.isCollapsed, first.isCollapsed);
    expect(cleared.cellPadding, isNull);
  });

  test('merge of TableFacet takes cellPadding from the other when it sets it', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );
    final other = const TableFacet().copyWith(cellPadding: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.cellPadding, const EdgeInsets.all(2));
    expect(merged.columnWidths, first.columnWidths);
    expect(merged.rowHeight, first.rowHeight);
    expect(merged.isHeaderSticky, first.isHeaderSticky);
    expect(merged.stripeFill, first.stripeFill);
    expect(merged.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(merged.verticalInnerBorder, first.verticalInnerBorder);
    expect(merged.outerBorder, first.outerBorder);
    expect(merged.isCollapsed, first.isCollapsed);
  });

  test('copyWith of TableFacet sets and clears horizontalInnerBorder alone', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );

    // Act
    final changed = first.copyWith(horizontalInnerBorder: () => const StrokeSide(width: 2));
    final cleared = first.copyWith(horizontalInnerBorder: () => null);

    // Assert
    expect(changed.horizontalInnerBorder, const StrokeSide(width: 2));
    expect(changed.columnWidths, first.columnWidths);
    expect(changed.rowHeight, first.rowHeight);
    expect(changed.isHeaderSticky, first.isHeaderSticky);
    expect(changed.stripeFill, first.stripeFill);
    expect(changed.cellPadding, first.cellPadding);
    expect(changed.verticalInnerBorder, first.verticalInnerBorder);
    expect(changed.outerBorder, first.outerBorder);
    expect(changed.isCollapsed, first.isCollapsed);
    expect(cleared.horizontalInnerBorder, isNull);
  });

  test('merge of TableFacet takes horizontalInnerBorder from the other when it sets it', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );
    final other = const TableFacet().copyWith(horizontalInnerBorder: () => const StrokeSide(width: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.horizontalInnerBorder, const StrokeSide(width: 2));
    expect(merged.columnWidths, first.columnWidths);
    expect(merged.rowHeight, first.rowHeight);
    expect(merged.isHeaderSticky, first.isHeaderSticky);
    expect(merged.stripeFill, first.stripeFill);
    expect(merged.cellPadding, first.cellPadding);
    expect(merged.verticalInnerBorder, first.verticalInnerBorder);
    expect(merged.outerBorder, first.outerBorder);
    expect(merged.isCollapsed, first.isCollapsed);
  });

  test('copyWith of TableFacet sets and clears verticalInnerBorder alone', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );

    // Act
    final changed = first.copyWith(verticalInnerBorder: () => const StrokeSide(width: 2));
    final cleared = first.copyWith(verticalInnerBorder: () => null);

    // Assert
    expect(changed.verticalInnerBorder, const StrokeSide(width: 2));
    expect(changed.columnWidths, first.columnWidths);
    expect(changed.rowHeight, first.rowHeight);
    expect(changed.isHeaderSticky, first.isHeaderSticky);
    expect(changed.stripeFill, first.stripeFill);
    expect(changed.cellPadding, first.cellPadding);
    expect(changed.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(changed.outerBorder, first.outerBorder);
    expect(changed.isCollapsed, first.isCollapsed);
    expect(cleared.verticalInnerBorder, isNull);
  });

  test('merge of TableFacet takes verticalInnerBorder from the other when it sets it', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );
    final other = const TableFacet().copyWith(verticalInnerBorder: () => const StrokeSide(width: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.verticalInnerBorder, const StrokeSide(width: 2));
    expect(merged.columnWidths, first.columnWidths);
    expect(merged.rowHeight, first.rowHeight);
    expect(merged.isHeaderSticky, first.isHeaderSticky);
    expect(merged.stripeFill, first.stripeFill);
    expect(merged.cellPadding, first.cellPadding);
    expect(merged.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(merged.outerBorder, first.outerBorder);
    expect(merged.isCollapsed, first.isCollapsed);
  });

  test('copyWith of TableFacet sets and clears outerBorder alone', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );

    // Act
    final changed = first.copyWith(outerBorder: () => const StrokeSides.all(StrokeSide(width: 2)));
    final cleared = first.copyWith(outerBorder: () => null);

    // Assert
    expect(changed.outerBorder, const StrokeSides.all(StrokeSide(width: 2)));
    expect(changed.columnWidths, first.columnWidths);
    expect(changed.rowHeight, first.rowHeight);
    expect(changed.isHeaderSticky, first.isHeaderSticky);
    expect(changed.stripeFill, first.stripeFill);
    expect(changed.cellPadding, first.cellPadding);
    expect(changed.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(changed.verticalInnerBorder, first.verticalInnerBorder);
    expect(changed.isCollapsed, first.isCollapsed);
    expect(cleared.outerBorder, isNull);
  });

  test('merge of TableFacet takes outerBorder from the other when it sets it', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );
    final other = const TableFacet().copyWith(outerBorder: () => const StrokeSides.all(StrokeSide(width: 2)));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.outerBorder, const StrokeSides.all(StrokeSide(width: 2)));
    expect(merged.columnWidths, first.columnWidths);
    expect(merged.rowHeight, first.rowHeight);
    expect(merged.isHeaderSticky, first.isHeaderSticky);
    expect(merged.stripeFill, first.stripeFill);
    expect(merged.cellPadding, first.cellPadding);
    expect(merged.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(merged.verticalInnerBorder, first.verticalInnerBorder);
    expect(merged.isCollapsed, first.isCollapsed);
  });

  test('copyWith of TableFacet sets and clears isCollapsed alone', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );

    // Act
    final changed = first.copyWith(isCollapsed: () => false);
    final cleared = first.copyWith(isCollapsed: () => null);

    // Assert
    expect(changed.isCollapsed, false);
    expect(changed.columnWidths, first.columnWidths);
    expect(changed.rowHeight, first.rowHeight);
    expect(changed.isHeaderSticky, first.isHeaderSticky);
    expect(changed.stripeFill, first.stripeFill);
    expect(changed.cellPadding, first.cellPadding);
    expect(changed.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(changed.verticalInnerBorder, first.verticalInnerBorder);
    expect(changed.outerBorder, first.outerBorder);
    expect(cleared.isCollapsed, isNull);
  });

  test('merge of TableFacet takes isCollapsed from the other when it sets it', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );
    final other = const TableFacet().copyWith(isCollapsed: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isCollapsed, false);
    expect(merged.columnWidths, first.columnWidths);
    expect(merged.rowHeight, first.rowHeight);
    expect(merged.isHeaderSticky, first.isHeaderSticky);
    expect(merged.stripeFill, first.stripeFill);
    expect(merged.cellPadding, first.cellPadding);
    expect(merged.horizontalInnerBorder, first.horizontalInnerBorder);
    expect(merged.verticalInnerBorder, first.verticalInnerBorder);
    expect(merged.outerBorder, first.outerBorder);
  });

  test('merge of TableFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = TableFacet(
      columnWidths: <ColumnWidth>[ColumnWidth(kind: TableColumnKind.fixed)],
      rowHeight: 1,
      isHeaderSticky: true,
      stripeFill: Fill.color(Color(0xFF000001)),
      cellPadding: EdgeInsets.all(1),
      horizontalInnerBorder: StrokeSide(width: 1),
      verticalInnerBorder: StrokeSide(width: 1),
      outerBorder: StrokeSides.all(StrokeSide(width: 1)),
      isCollapsed: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
