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

import 'dart:math' as math;
import 'dart:ui' show FlutterView;

import 'package:fiber_app/src/provider/debug/explain/rebuild_reason.dart';
import 'package:fiber_app/src/provider/debug/overlay/render_update_color.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The height of a row of the legend, in logical pixels.
const _rowHeight = 12.0;

/// The width of the legend, in logical pixels.
const _width = 104.0;

/// The margin between the legend and the edges of the view.
const _margin = 4.0;

/// The title row, then one row per color.
const _title = 'rebuilds: tap for why';

/// A row of the legend: a [label] next to a dot of its [color].
@immutable
final class _LegendRow {
  /// What the color means, for example `select changed`.
  final String label;

  /// The color of the badges this row explains.
  final Color color;

  /// The row of [label], painted with [color].
  const _LegendRow({required this.label, required this.color});
}

final _rows = <_LegendRow>[
  _LegendRow(label: 'select changed', color: RebuildReason.selectChanged.color),
  _LegendRow(label: 'no select', color: RebuildReason.noSelect.color),
  _LegendRow(label: 'parent rebuilt', color: RebuildReason.parentRebuilt.color),
  _LegendRow(label: 'shown again', color: RebuildReason.shownAgain.color),
  _LegendRow(
    label: 'notifier changed',
    color: RebuildReason.notifierChanged.color,
  ),
  _LegendRow(label: 'first build', color: RebuildReason.firstBuild.color),
  _LegendRow(label: 'other', color: RebuildReason.other.color),
  const _LegendRow(label: 'opacity / paint', color: providerRenderUpdateColor),
];

/// The legend of the rebuild overlay, in the bottom left corner of the
/// view: what each color of the badges means. Tapping it prints the
/// explanations of all the visible badges.
@internal
final class OverlayLegend {
  /// The size of the overlay.
  final Size size;

  /// The view, whose padding the legend avoids. `null` means no padding.
  final FlutterView? view;

  /// The legend of an overlay of [size], in [view].
  const OverlayLegend({required this.size, required this.view});

  /// Where the legend is, in the local coordinates of the overlay.
  Rect get rect {
    final view = this.view;
    final padding = view == null
        ? EdgeInsets.zero
        : EdgeInsets.fromViewPadding(view.viewPadding, view.devicePixelRatio);
    final height = _rowHeight * (_rows.length + 1) + 6;
    return Rect.fromLTWH(
      padding.left + _margin,
      math.max(0, size.height - padding.bottom - _margin - height),
      _width,
      height,
    );
  }

  /// Paints the legend at [offset] and returns where it is, in local
  /// coordinates.
  Rect paint({required Canvas canvas, required Offset offset}) {
    final legend = rect;
    canvas.drawRRect(
      RRect.fromRectAndRadius(legend.shift(offset), const Radius.circular(6)),
      Paint()..color = const Color(0xCC212121),
    );
    var y = legend.top + offset.dy + 3;
    final x = legend.left + offset.dx + 5;
    _paintRow(canvas: canvas, topLeft: Offset(x, y), label: _title, dot: null);
    for (final row in _rows) {
      y += _rowHeight;
      _paintRow(
        canvas: canvas,
        topLeft: Offset(x, y),
        label: row.label,
        dot: row.color,
      );
    }
    return legend;
  }

  /// Paints a row at [topLeft]: a [dot] of its color if given, then
  /// [label].
  void _paintRow({
    required Canvas canvas,
    required Offset topLeft,
    required String label,
    required Color? dot,
  }) {
    if (dot != null) {
      canvas.drawCircle(
        topLeft + const Offset(4, _rowHeight / 2),
        3.5,
        Paint()..color = dot,
      );
    }
    final text = TextPainter(
      text: TextSpan(
        text: label,
        style: const TextStyle(
          color: Color(0xFFFFFFFF),
          fontSize: 9,
          height: 1,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
      ellipsis: '...',
    )..layout(maxWidth: _width - 20);
    final textLeft = dot == null ? topLeft.dx : topLeft.dx + 12;
    text
      ..paint(
        canvas,
        Offset(textLeft, topLeft.dy + (_rowHeight - text.height) / 2),
      )
      ..dispose();
  }
}
