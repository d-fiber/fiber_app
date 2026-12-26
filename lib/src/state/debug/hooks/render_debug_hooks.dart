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

import 'package:fiber_app/src/state/debug/records/overlay/debug_overlay_changes.dart';
import 'package:fiber_app/src/state/debug/records/overlay/debug_tracked_state.dart';
import 'package:fiber_app/src/state/debug/records/overlay/rebuild_overlay_kind.dart';
import 'package:fiber_app/src/state/debug/registry/debug_registry.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Called by `ProviderOpacity` and `ProviderPaint` when an evaluation after
/// notifies applies a new value to their render object, without rebuild:
/// the pending notifies of [notifier] count as useful.
///
/// [state] is the `ProviderOpacity` or `ProviderPaint` state, counted for
/// the rebuild overlay.
@internal
void debugProviderRenderUpdate({required ChangeNotifier notifier, State? state}) {
  if (!kDebugMode || !debugRegistry.isEnabled) return;
  debugRegistry.onRenderUpdate(notifier);
  if (state != null) {
    final kind = switch (state) {
      DebugTrackedState(:final debugOverlayKind) => debugOverlayKind,
      _ => RebuildOverlayKind.paint,
    };
    debugRegistry.renderRecord(state: state, kind: kind).onEvent();
    debugOverlayChanges.changed();
  }
}

/// Called by `ProviderOpacity.dispose` and `ProviderPaint.dispose`.
@internal
void debugProviderRenderDispose(State state) {
  if (!kDebugMode) return;
  final record = debugRegistry.renderRecords[state];
  if (record != null) {
    record.state = null;
    debugRegistry.renderTargets.remove(record);
    debugOverlayChanges.changed();
  }
}
