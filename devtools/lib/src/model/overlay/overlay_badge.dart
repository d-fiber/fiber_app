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

import 'dart:ui' show Color;

import 'package:fiber_provider_devtools/src/model/overlay/overlay_badge_kind.dart';
import 'package:fiber_provider_devtools/src/model/reasons/rebuild_reason_kind.dart';
import 'package:fiber_provider_devtools/src/protocol/json/hex_color.dart';
import 'package:fiber_provider_devtools/src/protocol/json/lenient_json.dart';

/// One badge of the on-device rebuild overlay.
final class OverlayBadge {
  /// The id of the tracked widget.
  final int id;

  /// What the badge counts.
  final OverlayBadgeKind kind;

  /// The label written on the badge.
  final String label;

  /// How many builds or updates the badge counted.
  final int count;

  /// How many builds or updates happened during the last second.
  final double rate;

  /// The color of the badge, or `null` when the runtime sent none.
  final Color? color;

  /// The reason of the last build, or `null` when the badge has none.
  final RebuildReasonKind? lastReason;

  /// Whether the widget is painted on screen.
  final bool isVisible;

  /// The badge [id] of [kind], counting [count] builds at [rate] per second.
  const OverlayBadge({
    required this.id,
    required this.kind,
    required this.label,
    required this.count,
    required this.rate,
    this.color,
    this.lastReason,
    this.isVisible = false,
  });

  /// The badge described by [json]. It is [isVisible] when [json] has a
  /// `rect`.
  factory OverlayBadge.fromJson(Map<String, Object?> json) => OverlayBadge(
    id: lenientInt(value: json['id']),
    kind: OverlayBadgeKind.parse(lenientString(json['kind'])),
    label: lenientString(json['label']) ?? '?',
    count: lenientInt(value: json['count']),
    rate: lenientDouble(json['rate']),
    color: parseHexColor(lenientString(json['color'])),
    lastReason: json['lastReason'] == null
        ? null
        : RebuildReasonKind.parse(lenientString(json['lastReason'])),
    isVisible: json['rect'] is Map,
  );
}
