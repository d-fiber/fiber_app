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
import 'package:fiber_app/src/state/debug/records/widgets/debug_build.dart';
import 'package:fiber_app/src/state/debug/registry/debug_registry.dart';
import 'package:fiber_app/src/state/debug/support/visit_element_tree.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Called by `ProviderBuilder` right before it calls its builder.
@internal
void debugProviderConsumerBuild(DebugBuild build) {
  if (!kDebugMode || !debugRegistry.isEnabled) return;
  debugRegistry.onBuild(build);
}

/// Called by `ProviderBuilder` when an evaluation after notifies finds the
/// same selected value.
@internal
void debugProviderConsumerSkip(State state) {
  if (!kDebugMode || !debugRegistry.isEnabled) return;
  if (debugRegistry.consumerRecords[state] case final record?) {
    debugRegistry.onSkip(record);
  }
}

/// Called by `ProviderBuilder` when it is marked dirty only to check its
/// select during its build, because an ancestor `ProviderBuilder` is dirty.
///
/// Until that build, it does not make the pending notifies useful.
@internal
void debugProviderConsumerCheckOnBuild(State state) {
  if (!kDebugMode || !debugRegistry.isEnabled) return;
  debugRegistry.consumerRecords[state]?.isCheckingOnBuild = true;
}

/// Called by `ProviderBuilder` when it is shown again (tickers enabled)
/// after notifies made while it was hidden.
@internal
void debugProviderConsumerShown(State state) {
  if (!kDebugMode || !debugRegistry.isEnabled) return;
  debugRegistry.consumerRecords[state]?.isShown = true;
}

/// Called by `ProviderBuilder.dispose`.
@internal
void debugProviderConsumerDispose(State state) {
  if (!kDebugMode) return;
  debugRegistry.onDispose(state);
}

/// Tracks the `ProviderBuilder`, `ProviderOpacity` and `ProviderPaint`
/// widgets already in the tree, so that the rebuild overlay shows their
/// badges at 0.
@internal
void debugAdoptMountedConsumers() {
  if (!kDebugMode || !debugRegistry.isEnabled) return;
  visitElementTree((element) {
    if (element case StatefulElement(:final state)) {
      if (state case final DebugTrackedState tracked) {
        _adopt(state: state, tracked: tracked);
      }
    }
  });
  debugOverlayChanges.changed();
}

/// Tracks [state], a consumer built before the tracking was enabled.
void _adopt({required State state, required DebugTrackedState tracked}) {
  switch (tracked.debugOverlayKind) {
    case RebuildOverlayKind.builder:
      debugRegistry.adoptConsumer(state: state, debugLabel: tracked.debugLabel, child: tracked.debugChild);
    case RebuildOverlayKind.opacity || RebuildOverlayKind.paint:
      debugRegistry.renderRecord(state: state, kind: tracked.debugOverlayKind);
  }
}
