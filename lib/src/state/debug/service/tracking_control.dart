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

import 'package:fiber_app/src/state/debug/control/debug_settings.dart';
import 'package:fiber_app/src/state/debug/overlay/layer/overlay_host.dart';
import 'package:fiber_app/src/state/debug/overlay/painting/overlay_entries.dart';
import 'package:fiber_app/src/state/debug/overlay/painting/rebuild_overlay_entry.dart';
import 'package:fiber_app/src/state/debug/records/overlay/debug_overlay_changes.dart';
import 'package:fiber_app/src/state/debug/registry/debug_registry.dart';
import 'package:fiber_app/src/state/debug/stats/provider_stats.dart';
import 'package:flutter/foundation.dart';

/// Starts tracking builds and notifies, see `ProviderDebug.enable`. Does
/// nothing outside debug mode.
@internal
void debugEnableTracking({bool? isWarningOnUselessNotify, bool? isExplainingRebuilds}) {
  if (!kDebugMode) return;
  if (isWarningOnUselessNotify != null) {
    isDebugWarningOnUselessNotify = isWarningOnUselessNotify;
  }
  if (isExplainingRebuilds != null) {
    isDebugExplainingRebuilds = isExplainingRebuilds;
  }
  debugRegistry.isEnabled = true;
}

/// Stops tracking and hides the rebuild overlay, see `ProviderDebug.disable`.
@internal
void debugDisableTracking() {
  if (!kDebugMode) return;
  debugSetShowRebuildOverlay(false);
  debugRegistry.disable();
  debugOverlayChanges.changed();
}

/// Resets all the counters, see `ProviderDebug.reset`.
@internal
void debugResetTracking() {
  if (!kDebugMode) return;
  debugRegistry.reset();
  debugOverlayChanges.changed();
}

/// Writes `ProviderDebug.isExplainingRebuilds`, enabling the tracking when [isEnabled]
/// is `true`.
@internal
void debugSetExplainRebuilds(bool isEnabled) {
  if (!kDebugMode) return;
  isDebugExplainingRebuilds = isEnabled;
  if (isEnabled) {
    debugEnableTracking();
  }
}

/// Writes `ProviderDebug.isRebuildOverlayShown`, enabling the tracking when
/// [isShown] is `true`, and shows or hides the overlay.
@internal
void debugSetShowRebuildOverlay(bool isShown) {
  if (!kDebugMode) return;
  if (isShown) {
    debugEnableTracking();
  }
  if (isShown == isDebugRebuildOverlayShown.value) return;
  isDebugRebuildOverlayShown.value = isShown;
  debugRebuildOverlayToggled(isShown);
}

/// The badges of the rebuild overlay, see
/// `ProviderDebug.rebuildOverlayEntries`. Empty outside debug mode.
@internal
List<RebuildOverlayEntry> debugProviderOverlayEntries() {
  if (!kDebugMode) return const [];
  return debugRebuildOverlayEntries();
}

/// A snapshot of the current stats, see `ProviderDebug.stats`.
@internal
ProviderStats debugProviderStats() {
  if (!kDebugMode) {
    return const ProviderStats(isEnabled: false, consumers: [], notifiers: []);
  }
  return debugRegistry.snapshot();
}
