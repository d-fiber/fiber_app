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

import 'package:fiber_app/src/provider/debug/overlay/debug_overlay_target.dart';
import 'package:fiber_app/src/provider/debug/overlay/overlay_entries.dart';
import 'package:fiber_app/src/provider/debug/overlay/paint/overlay_badge.dart';
import 'package:flutter/foundation.dart';

/// A part of the rebuild overlay that reacts to a tap: the legend or a
/// badge.
@internal
@immutable
sealed class OverlayRegion {
  const OverlayRegion();

  /// What a tap on this region prints, given the [badges] of the last paint
  /// and the frame time [now].
  String describe({required List<OverlayBadge> badges, required Duration now});
}

/// The legend: a tap lists every visible badge.
@internal
final class LegendRegion extends OverlayRegion {
  /// The legend of the overlay.
  const LegendRegion();

  @override
  String describe({required List<OverlayBadge> badges, required Duration now}) {
    final visible = [
      for (final badge in badges)
        overlayEntryOf(target: badge.target, now: now),
    ];
    final details = visible.isEmpty
        ? ''
        : ':\n  ${visible.map((entry) => entry.describe()).join('\n  ')}';
    return 'rebuild overlay, ${visible.length} visible badge(s)$details';
  }
}

/// The badge of [target]: a tap describes that target.
@internal
final class BadgeRegion extends OverlayRegion {
  /// The target the badge counts the rebuilds of.
  final DebugOverlayTarget target;

  /// The badge of [target].
  const BadgeRegion(this.target);

  @override
  String describe({
    required List<OverlayBadge> badges,
    required Duration now,
  }) => overlayEntryOf(target: target, now: now).describe();

  @override
  bool operator ==(Object other) =>
      other is BadgeRegion && identical(other.target, target);

  @override
  int get hashCode => identityHashCode(target);
}
