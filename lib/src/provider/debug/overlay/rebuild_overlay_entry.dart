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

import 'package:fiber_app/src/provider/debug/explain/rebuild_explanation.dart';
import 'package:fiber_app/src/provider/debug/explain/rebuild_reason.dart';
import 'package:fiber_app/src/provider/debug/overlay/rebuild_overlay_kind.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// One badge of the rebuild overlay, see
/// `ProviderDebug.rebuildOverlayEntries`.
@immutable
final class RebuildOverlayEntry {
  /// The rebuilds per second, over the last second, at which the badge is
  /// the hottest (red).
  static const hotRate = 10.0;

  /// The `ConsumerStats.id` of a builder. The opacity and paint widgets are
  /// numbered separately.
  final int id;

  /// The kind of widget the badge is drawn on.
  final RebuildOverlayKind kind;

  /// The `ConsumerStats.label` of a builder, or the type and creation
  /// location of the widget.
  final String label;

  /// The builds of a builder, or the updates of an opacity or paint widget,
  /// since the tracking was enabled or reset.
  final int count;

  /// The builds or updates during the last second.
  final double rate;

  /// The color of the flash: [RebuildReason.color] of [lastReason], or
  /// `ProviderDebug.renderUpdateColor`.
  final Color color;

  /// The background of the badge, from dark at 0 per second to red at
  /// [hotRate].
  final Color heatColor;

  /// The reason of the last build, for builders only.
  final RebuildReason? lastReason;

  /// The explanation of the last build, for builders only.
  final RebuildExplanation? lastRebuild;

  /// Where the widget is painted, in global logical coordinates clipped by
  /// its ancestors, or `null` if it is not painted (hidden, offstage,
  /// scrolled out, not laid out).
  final Rect? rect;

  /// The badge of the widget number [id] of [kind].
  const RebuildOverlayEntry({
    required this.id,
    required this.kind,
    required this.label,
    required this.count,
    required this.rate,
    required this.color,
    required this.heatColor,
    this.lastReason,
    this.lastRebuild,
    this.rect,
  });

  /// Whether the widget is painted, see [rect].
  bool get visible => rect != null;

  /// What tapping the badge prints: `[cart] 3 builds, 1.0/s, last: ...`.
  String describe() {
    final what = switch (kind) {
      RebuildOverlayKind.builder => '$count builds',
      RebuildOverlayKind.opacity => '$count opacity updates',
      RebuildOverlayKind.paint => '$count repaints',
    };
    final last = switch (lastRebuild) {
      final last? => ', last: ${last.message}',
      null => '',
    };
    return '[$label] $what, ${rate.toStringAsFixed(rate < 10 ? 1 : 0)}/s'
        '$last';
  }

  /// This badge as a JSON-compatible map, for DevTools.
  Map<String, Object?> toJson() => {
    'id': id,
    'kind': kind.name,
    'label': label,
    'count': count,
    'rate': rate,
    'color': _hex(color),
    'heatColor': _hex(heatColor),
    'lastReason': lastReason?.name,
    'lastRebuild': lastRebuild?.toJson(),
    'rect': switch (rect) {
      final r? => {
        'left': r.left,
        'top': r.top,
        'width': r.width,
        'height': r.height,
      },
      null => null,
    },
  };

  static String _hex(Color color) =>
      '#${color.toARGB32().toRadixString(16).padLeft(8, '0')}';

  @override
  String toString() => describe();
}
