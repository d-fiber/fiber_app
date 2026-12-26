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

import 'package:fiber_app/src/widgets/facets/family/layout/grid/grid_track.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/responsive.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How a widget lays its children out in a grid, and how a child of a grid spans it.
///
/// The columns may follow the room, as a number per width or as a smallest width for each item:
///
/// ```dart
/// GridFacet(
///   columns: Responsive<int>(compact: 2, medium: 3, expanded: 4),
///   columnGap: Theme.spacing.medium,
///   rowGap: Theme.spacing.medium,
/// );
/// ```
final class GridFacet with Parity {
  /// The number of columns, per width.
  final Responsive<int>? columns;

  /// The smallest width of an item: as many columns as fit, in place of their number.
  final double? minItemWidth;

  /// The size of each column, in place of equal columns.
  final List<GridTrack>? columnTracks;

  /// The size of each row, in place of rows as high as their content.
  final List<GridTrack>? rowTracks;

  /// The space between two rows.
  final double? rowGap;

  /// The space between two columns.
  final double? columnGap;

  /// The named areas of the grid, one string per row and one name per cell, such as `header header`.
  final List<String>? areas;

  /// Whether each item sits right under the one above it, with no row lining them up.
  final bool? isMasonry;

  /// The width of each item divided by its height.
  final double? itemAspectRatio;

  /// The number of columns a child of a grid spans.
  final int? columnSpan;

  /// The number of rows a child of a grid spans.
  final int? rowSpan;

  /// The named area a child of a grid fills.
  final String? area;

  /// Each value left unset unless given.
  const GridFacet({
    this.columns,
    this.minItemWidth,
    this.columnTracks,
    this.rowTracks,
    this.rowGap,
    this.columnGap,
    this.areas,
    this.isMasonry,
    this.itemAspectRatio,
    this.columnSpan,
    this.rowSpan,
    this.area,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  GridFacet copyWith({
    Responsive<int>? Function()? columns,
    double? Function()? minItemWidth,
    List<GridTrack>? Function()? columnTracks,
    List<GridTrack>? Function()? rowTracks,
    double? Function()? rowGap,
    double? Function()? columnGap,
    List<String>? Function()? areas,
    bool? Function()? isMasonry,
    double? Function()? itemAspectRatio,
    int? Function()? columnSpan,
    int? Function()? rowSpan,
    String? Function()? area,
  }) => GridFacet(
    columns: columns == null ? this.columns : columns(),
    minItemWidth: minItemWidth == null ? this.minItemWidth : minItemWidth(),
    columnTracks: columnTracks == null ? this.columnTracks : columnTracks(),
    rowTracks: rowTracks == null ? this.rowTracks : rowTracks(),
    rowGap: rowGap == null ? this.rowGap : rowGap(),
    columnGap: columnGap == null ? this.columnGap : columnGap(),
    areas: areas == null ? this.areas : areas(),
    isMasonry: isMasonry == null ? this.isMasonry : isMasonry(),
    itemAspectRatio: itemAspectRatio == null ? this.itemAspectRatio : itemAspectRatio(),
    columnSpan: columnSpan == null ? this.columnSpan : columnSpan(),
    rowSpan: rowSpan == null ? this.rowSpan : rowSpan(),
    area: area == null ? this.area : area(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  GridFacet merge(GridFacet? other) => other == null
      ? this
      : GridFacet(
          columns: other.columns ?? columns,
          minItemWidth: other.minItemWidth ?? minItemWidth,
          columnTracks: other.columnTracks ?? columnTracks,
          rowTracks: other.rowTracks ?? rowTracks,
          rowGap: other.rowGap ?? rowGap,
          columnGap: other.columnGap ?? columnGap,
          areas: other.areas ?? areas,
          isMasonry: other.isMasonry ?? isMasonry,
          itemAspectRatio: other.itemAspectRatio ?? itemAspectRatio,
          columnSpan: other.columnSpan ?? columnSpan,
          rowSpan: other.rowSpan ?? rowSpan,
          area: other.area ?? area,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'columns', value: columns)
    ..value(name: 'minItemWidth', value: minItemWidth)
    ..value(name: 'columnTracks', value: columnTracks)
    ..value(name: 'rowTracks', value: rowTracks)
    ..value(name: 'rowGap', value: rowGap)
    ..value(name: 'columnGap', value: columnGap)
    ..value(name: 'areas', value: areas)
    ..value(name: 'isMasonry', value: isMasonry)
    ..value(name: 'itemAspectRatio', value: itemAspectRatio)
    ..value(name: 'columnSpan', value: columnSpan)
    ..value(name: 'rowSpan', value: rowSpan)
    ..value(name: 'area', value: area);
}
