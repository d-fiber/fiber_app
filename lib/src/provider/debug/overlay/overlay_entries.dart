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
import 'package:fiber_app/src/provider/debug/overlay/overlay_events.dart';
import 'package:fiber_app/src/provider/debug/overlay/paint/overlay_geometry.dart';
import 'package:fiber_app/src/provider/debug/overlay/rebuild_overlay_entry.dart';
import 'package:fiber_app/src/provider/debug/registry/debug_registry.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// How long a target flashes after a build or update.
@internal
const overlayFlashDuration = Duration(milliseconds: 600);

/// The window of [RebuildOverlayEntry.rate].
@internal
const overlayRateWindow = Duration(seconds: 1);

/// The age of a target that was never built nor updated.
const _neverAge = Duration(days: 1);

/// The badge background at 0 rebuilds per second.
const _cold = Color(0xE6263238);

/// The badge background at half [RebuildOverlayEntry.hotRate].
const _warm = Color(0xEEEF6C00);

/// The badge background at [RebuildOverlayEntry.hotRate] and above.
const _hot = Color(0xEED50000);

/// The mounted widgets tracked for the rebuild overlay. Empty outside debug
/// mode.
@internal
Iterable<DebugOverlayTarget> debugOverlayTargets() {
  if (!kDebugMode) return const [];
  return debugRegistry.mountedTargets;
}

/// See `ProviderDebug.rebuildOverlayEntries`.
@internal
List<RebuildOverlayEntry> debugRebuildOverlayEntries() {
  final now = debugOverlayNow();
  return [
    for (final target in debugOverlayTargets())
      overlayEntryOf(
        target: target,
        now: now,
        rect: overlayGlobalRect(target: target, root: null),
      ),
  ];
}

/// The badge of [target] at [now], painted at [rect].
@internal
RebuildOverlayEntry overlayEntryOf({
  required DebugOverlayTarget target,
  required Duration now,
  Rect? rect,
}) {
  final rate = overlayRateOf(target: target, now: now);
  return RebuildOverlayEntry(
    id: target.id,
    kind: target.kind,
    label: target.label,
    count: target.count,
    rate: rate,
    color: target.color,
    heatColor: overlayHeatColor(rate),
    lastReason: target.lastRebuild?.reason,
    lastRebuild: target.lastRebuild,
    rect: rect,
  );
}

/// The time since the last build or update of [target], a day if none.
@internal
Duration overlayAgeOf({
  required DebugOverlayTarget target,
  required Duration now,
}) {
  final last = target.lastEventTime;
  return last == null ? _neverAge : now - last;
}

/// The builds or updates of [target] per second, over [overlayRateWindow].
@internal
double overlayRateOf({
  required DebugOverlayTarget target,
  required Duration now,
}) =>
    target.eventsSince(now - overlayRateWindow) /
    (overlayRateWindow.inMicroseconds / Duration.microsecondsPerSecond);

/// The background of a badge: dark at 0 rebuilds per second, orange at half
/// [RebuildOverlayEntry.hotRate], red above.
@internal
Color overlayHeatColor(double rate) {
  final t = clampDouble(rate / RebuildOverlayEntry.hotRate, 0, 1);
  final color = t < 0.5
      ? Color.lerp(_cold, _warm, t * 2)
      : Color.lerp(_warm, _hot, (t - 0.5) * 2);
  return color ?? _cold;
}
