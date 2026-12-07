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

import 'package:fiber_app/src/provider/debug/overlay/overlay_entries.dart';
import 'package:fiber_app/src/provider/debug/overlay/paint/overlay_badge.dart';
import 'package:fiber_app/src/provider/debug/overlay/paint/overlay_visible_target.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';

/// The most times a badge is shifted to avoid the badges painted before it.
const _maxBadgeShifts = 12;

/// The style of the count in a badge.
const _badgeTextStyle = TextStyle(
  color: Color(0xFFFFFFFF),
  fontSize: 10,
  height: 1,
  fontWeight: FontWeight.w600,
);

/// Paints the flashes and the badges of the rebuild overlay on [canvas],
/// for an overlay of [size] painted at [offset], as of [now].
@internal
final class OverlayPainter {
  /// Where the overlay paints.
  final Canvas canvas;

  /// The offset of the overlay on [canvas].
  final Offset offset;

  /// The size of the overlay, which the badges stay inside.
  final Size size;

  /// The frame time the flashes and the rates are computed at.
  final Duration now;

  /// A painter on [canvas] for one paint of the overlay.
  const OverlayPainter({
    required this.canvas,
    required this.offset,
    required this.size,
    required this.now,
  });

  /// Paints a fading flash over each target updated less than
  /// [overlayFlashDuration] ago.
  void paintFlashes(List<OverlayVisibleTarget> targets) {
    for (final OverlayVisibleTarget(:target, :rect) in targets) {
      final age = overlayAgeOf(target: target, now: now);
      if (age >= overlayFlashDuration) continue;
      final fading =
          1 - age.inMicroseconds / overlayFlashDuration.inMicroseconds;
      final color = target.color;
      final shifted = rect.shift(offset);
      canvas
        ..drawRect(
          shifted,
          Paint()..color = color.withValues(alpha: 0.25 * fading),
        )
        ..drawRect(
          shifted.deflate(1),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2
            ..color = color.withValues(alpha: fading),
        );
    }
  }

  /// Paints a badge in the top right corner of each target, and returns the
  /// badges with their rectangles in local coordinates.
  List<OverlayBadge> paintBadges(List<OverlayVisibleTarget> targets) {
    final badges = <OverlayBadge>[];
    for (final OverlayVisibleTarget(:target, :rect) in targets) {
      final text = TextPainter(
        text: TextSpan(text: target.badgeText, style: _badgeTextStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      final badge = _placeBadge(
        rect: rect,
        badgeSize: Size(text.width + 8, text.height + 4),
        placed: badges,
      );
      final shape = RRect.fromRectAndRadius(
        badge.shift(offset),
        const Radius.circular(4),
      );
      canvas
        ..drawRRect(
          shape,
          Paint()
            ..color = overlayHeatColor(overlayRateOf(target: target, now: now)),
        )
        ..drawRRect(
          shape,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5
            ..color = target.color,
        );
      text
        ..paint(canvas, badge.topLeft + offset + const Offset(4, 2))
        ..dispose();
      badges.add(OverlayBadge(rect: badge, target: target));
    }
    return badges;
  }

  /// Where a badge of [badgeSize] goes for a target at [rect], in the top
  /// right corner, shifted to avoid the [placed] badges.
  ///
  /// Nested targets often share a corner: the badge is shifted left, then
  /// down when there is no room on the left.
  Rect _placeBadge({
    required Rect rect,
    required Size badgeSize,
    required List<OverlayBadge> placed,
  }) {
    final Size(:width, :height) = badgeSize;
    var badge = Rect.fromLTWH(
      clampDouble(rect.right - width, 0, math.max(0, size.width - width)),
      clampDouble(rect.top, 0, math.max(0, size.height - height)),
      width,
      height,
    );
    for (
      var i = 0;
      i < _maxBadgeShifts && placed.any((b) => b.rect.overlaps(badge));
      i++
    ) {
      final left = badge.left - width - 2;
      badge = left >= 0
          ? badge.shift(Offset(left - badge.left, 0))
          : badge.shift(Offset(0, height + 2));
    }
    return badge;
  }
}
