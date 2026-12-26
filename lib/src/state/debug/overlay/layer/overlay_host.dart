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
import 'package:fiber_app/src/state/debug/hooks/consumer_debug_hooks.dart';
import 'package:fiber_app/src/state/debug/overlay/layer/provider_debug_overlay.dart';
import 'package:fiber_app/src/state/debug/overlay/layer/rebuild_overlay_layer.dart';
import 'package:fiber_app/src/state/debug/overlay/layer/render_rebuild_overlay.dart';
import 'package:fiber_app/src/state/debug/overlay/painting/overlay_entries.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:fiber_app/src/state/debug/support/provider_log_tag.dart';
import 'package:fiber_log/write.dart' show log;

bool _isFrameCallbackAdded = false;
bool _isSyncScheduled = false;
OverlayEntry? _autoEntry;
OverlayState? _autoOverlay;
bool _isMissingHostWarned = false;

/// Shows or hides the rebuild overlay. Called by the
/// `ProviderDebug.isRebuildOverlayShown` setter.
@internal
void debugRebuildOverlayToggled(bool isShown) {
  if (!kDebugMode) return;
  _isMissingHostWarned = false;
  if (isShown) {
    debugAdoptMountedConsumers();
  }
  ensureOverlayFrameCallback();
  final phase = SchedulerBinding.instance.schedulerPhase;
  if (phase == SchedulerPhase.idle || phase == SchedulerPhase.postFrameCallbacks) {
    _syncHost();
  } else {
    scheduleOverlaySync();
  }
  SchedulerBinding.instance.ensureVisualUpdate();
}

/// Checks after every frame whether the automatic overlay is still needed
/// and whether a badge moved, once the overlay was used.
@internal
void ensureOverlayFrameCallback() {
  if (_isFrameCallbackAdded) return;
  _isFrameCallbackAdded = true;
  SchedulerBinding.instance.addPersistentFrameCallback((_) {
    if (isDebugRebuildOverlayShown.value || _autoEntry != null) {
      scheduleOverlaySync();
    }
  });
}

/// Inserts or removes the automatic overlay after the current frame, then
/// repaints the overlay if a badge moved.
@internal
void scheduleOverlaySync() {
  if (_isSyncScheduled) return;
  _isSyncScheduled = true;
  SchedulerBinding.instance.addPostFrameCallback((_) {
    _isSyncScheduled = false;
    _syncHost();
    RenderRebuildOverlay.primary?.checkRepaint();
  }, debugLabel: 'provider rebuild overlay');
}

/// Inserts the automatic overlay in the root `Overlay` when it is needed
/// (shown, and no [ProviderDebugOverlay]), removes it otherwise.
void _syncHost() {
  final isWanted = isDebugRebuildOverlayShown.value && !RenderRebuildOverlay.hosts.any((host) => !host.isAuto);
  if (_autoEntry case final entry?) {
    final overlay = _autoOverlay;
    final isOverlayMounted = overlay != null && overlay.mounted;
    if (isWanted && isOverlayMounted) return;
    _autoEntry = null;
    _autoOverlay = null;
    if (isOverlayMounted) {
      entry
        ..remove()
        ..dispose();
    }
  }
  if (isWanted) {
    _insertAutoEntry();
  }
}

void _insertAutoEntry() {
  final root = _findRootOverlay();
  if (root == null) {
    _warnNoHost();
    return;
  }
  final entry = OverlayEntry(builder: (_) => const RebuildOverlayLayer(isAuto: true));
  _autoEntry = entry;
  _autoOverlay = root;
  root.insert(entry);
}

/// Warns once that there is no `Overlay` to show the badges in, only when
/// there is something to show: not while the app is torn down.
void _warnNoHost() {
  if (_isMissingHostWarned || RenderRebuildOverlay.hosts.isNotEmpty || debugOverlayTargets().isEmpty) return;
  _isMissingHostWarned = true;
  log.warning(
    message:
        'provider: showRebuildOverlay is on, but there is no Overlay '
        '(no MaterialApp / WidgetsApp / Navigator yet). Wrap the app in '
        'ProviderDebugOverlay(child: ...) to show the rebuild overlay.',
    tag: providerLogTag,
  );
}

/// The outermost `Overlay`, the one of the root `Navigator`.
OverlayState? _findRootOverlay() {
  OverlayState? found;
  void visit(Element element) {
    if (found != null) return;
    if (element case StatefulElement(:final OverlayState state)) {
      found = state;
      return;
    }
    element.visitChildren(visit);
  }

  WidgetsBinding.instance.rootElement?.visitChildren(visit);
  return found;
}
