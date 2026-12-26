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

import 'package:fiber_app/src/values/design/color/fill.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_side.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_sides.dart';
import 'package:fiber_app/src/widgets/facets/family/layout/table/column_width.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// How a table lays out its rows and its columns: their sizes, the stripes, the lines between the cells.
///
/// ```dart
/// TableFacet(
///   stripeFill: Fill.color(Theme.colors.background.secondary),
///   cellPadding: EdgeInsets.all(Theme.spacing.small),
///   isHeaderSticky: true,
/// );
/// ```
final class TableFacet with Parity {
  /// The width of each column, in order.
  final List<ColumnWidth>? columnWidths;

  /// The height of each row, as high as its content when null.
  final double? rowHeight;

  /// Whether the header stays at the top while the rows scroll.
  final bool? isHeaderSticky;

  /// What every other row is painted with.
  final Fill? stripeFill;

  /// The space inside each cell.
  final EdgeInsetsGeometry? cellPadding;

  /// The line between two rows.
  final StrokeSide? horizontalInnerBorder;

  /// The line between two columns.
  final StrokeSide? verticalInnerBorder;

  /// The border around the table.
  final StrokeSides? outerBorder;

  /// Whether the borders of neighboring cells merge into one line.
  final bool? isCollapsed;

  /// Each value left unset unless given.
  const TableFacet({
    this.columnWidths,
    this.rowHeight,
    this.isHeaderSticky,
    this.stripeFill,
    this.cellPadding,
    this.horizontalInnerBorder,
    this.verticalInnerBorder,
    this.outerBorder,
    this.isCollapsed,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  TableFacet copyWith({
    List<ColumnWidth>? Function()? columnWidths,
    double? Function()? rowHeight,
    bool? Function()? isHeaderSticky,
    Fill? Function()? stripeFill,
    EdgeInsetsGeometry? Function()? cellPadding,
    StrokeSide? Function()? horizontalInnerBorder,
    StrokeSide? Function()? verticalInnerBorder,
    StrokeSides? Function()? outerBorder,
    bool? Function()? isCollapsed,
  }) => TableFacet(
    columnWidths: columnWidths == null ? this.columnWidths : columnWidths(),
    rowHeight: rowHeight == null ? this.rowHeight : rowHeight(),
    isHeaderSticky: isHeaderSticky == null ? this.isHeaderSticky : isHeaderSticky(),
    stripeFill: stripeFill == null ? this.stripeFill : stripeFill(),
    cellPadding: cellPadding == null ? this.cellPadding : cellPadding(),
    horizontalInnerBorder: horizontalInnerBorder == null ? this.horizontalInnerBorder : horizontalInnerBorder(),
    verticalInnerBorder: verticalInnerBorder == null ? this.verticalInnerBorder : verticalInnerBorder(),
    outerBorder: outerBorder == null ? this.outerBorder : outerBorder(),
    isCollapsed: isCollapsed == null ? this.isCollapsed : isCollapsed(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  TableFacet merge(TableFacet? other) => other == null
      ? this
      : TableFacet(
          columnWidths: other.columnWidths ?? columnWidths,
          rowHeight: other.rowHeight ?? rowHeight,
          isHeaderSticky: other.isHeaderSticky ?? isHeaderSticky,
          stripeFill: other.stripeFill ?? stripeFill,
          cellPadding: other.cellPadding ?? cellPadding,
          horizontalInnerBorder: other.horizontalInnerBorder ?? horizontalInnerBorder,
          verticalInnerBorder: other.verticalInnerBorder ?? verticalInnerBorder,
          outerBorder: other.outerBorder ?? outerBorder,
          isCollapsed: other.isCollapsed ?? isCollapsed,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'columnWidths', value: columnWidths)
    ..value(name: 'rowHeight', value: rowHeight)
    ..value(name: 'isHeaderSticky', value: isHeaderSticky)
    ..value(name: 'stripeFill', value: stripeFill)
    ..value(name: 'cellPadding', value: cellPadding)
    ..value(name: 'horizontalInnerBorder', value: horizontalInnerBorder)
    ..value(name: 'verticalInnerBorder', value: verticalInnerBorder)
    ..value(name: 'outerBorder', value: outerBorder)
    ..value(name: 'isCollapsed', value: isCollapsed);
}
