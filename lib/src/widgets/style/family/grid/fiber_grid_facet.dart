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

import 'package:fiber_app/src/widgets/style/context/fiber_responsive.dart';
import 'package:fiber_app/src/widgets/style/family/grid/fiber_grid_track.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How a widget lays its children out in a grid, and how a child of a grid spans it.
///
/// The columns may follow the room, as a number per width or as a smallest width for each item:
///
/// ```dart
/// FiberGridFacet(
///   columns: FiberResponsive<int>(compact: 2, medium: 3, expanded: 4),
///   columnGap: Theme.spacing.medium,
///   rowGap: Theme.spacing.medium,
/// );
/// ```
final class FiberGridFacet with Parity {
  /// The number of columns, per width.
  final FiberResponsive<int>? columns;

  /// The smallest width of an item: as many columns as fit, in place of their number.
  final double? minItemWidth;

  /// The size of each column, in place of equal columns.
  final List<FiberGridTrack>? columnTracks;

  /// The size of each row, in place of rows as high as their content.
  final List<FiberGridTrack>? rowTracks;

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
  const FiberGridFacet({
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
  FiberGridFacet copyWith({
    FiberResponsive<int>? Function()? columns,
    double? Function()? minItemWidth,
    List<FiberGridTrack>? Function()? columnTracks,
    List<FiberGridTrack>? Function()? rowTracks,
    double? Function()? rowGap,
    double? Function()? columnGap,
    List<String>? Function()? areas,
    bool? Function()? isMasonry,
    double? Function()? itemAspectRatio,
    int? Function()? columnSpan,
    int? Function()? rowSpan,
    String? Function()? area,
  }) => FiberGridFacet(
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
  FiberGridFacet merge(FiberGridFacet? other) => other == null
      ? this
      : FiberGridFacet(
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
    ..value('columns', columns)
    ..value('minItemWidth', minItemWidth)
    ..value('columnTracks', columnTracks)
    ..value('rowTracks', rowTracks)
    ..value('rowGap', rowGap)
    ..value('columnGap', columnGap)
    ..value('areas', areas)
    ..value('isMasonry', isMasonry)
    ..value('itemAspectRatio', itemAspectRatio)
    ..value('columnSpan', columnSpan)
    ..value('rowSpan', rowSpan)
    ..value('area', area);
}
