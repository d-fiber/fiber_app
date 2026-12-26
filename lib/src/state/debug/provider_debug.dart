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

import 'package:fiber_app/src/state/debug/control/debug_protocol.dart';
import 'package:fiber_app/src/state/debug/control/debug_settings.dart';
import 'package:fiber_app/src/state/debug/overlay/painting/rebuild_overlay_entry.dart';
import 'package:fiber_app/src/state/debug/records/overlay/render_update_color.dart';
import 'package:fiber_app/src/state/debug/registry/debug_registry.dart';
import 'package:fiber_app/src/state/debug/service/service_extensions.dart';
import 'package:fiber_app/src/state/debug/service/tracking_control.dart';
import 'package:fiber_app/src/state/debug/stats/notifier_stats.dart';
import 'package:fiber_app/src/state/debug/stats/provider_stats.dart';
import 'package:fiber_app/src/state/debug/stats/rebuild_explanation.dart';
import 'package:fiber_app/src/state/debug/stats/rebuild_reason.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

export 'package:fiber_app/src/state/debug/control/debug_protocol.dart' show debugProviderPostEvent;
export 'package:fiber_app/src/state/debug/service/service_extensions.dart'
    show debugExplainRebuildsExtension, debugRebuildOverlayExtension;

// The DevTools extension evaluates expressions in this library by its URI,
// so this class must stay declared in this file.

/// The debug tooling of `provider`: rebuild counters per
/// `ProviderBuilder`, explanations of each rebuild, a rebuild overlay, and
/// the detection of useless `notifyListeners()`.
///
/// Use it when a screen feels slow or rebuilds too much. A screen built
/// once only rebuilds the parts wrapped in `ProviderBuilder`, as long as
/// each one selects what it shows. This tooling shows where that is not the
/// case: a builder without `select` that rebuilds on every notify, a select
/// that always changes, a notify that rebuilt nothing.
///
/// It is off by default and does nothing outside debug mode, so it costs
/// nothing in profile and release builds. Turn it on with [enable], in
/// `main()` or in a test `setUp`:
///
/// ```dart
/// ProviderDebug.enable(isWarningOnUselessNotify: true);
/// // ... use the app ...
/// debugPrint(ProviderDebug.report());
/// ```
///
/// A notify is useless when no `ProviderBuilder` listening to that notifier
/// rebuilt because of it: every builder uses `select` and saw the same
/// value, or there is no builder at all. Builders hidden from the screen
/// (see `ProviderBuilder.isUpdatingWhenHidden`) never make a notify useless.
///
/// DevTools reads the same stats through [statsExtension].
// ignore: avoid_classes_with_only_static_members, the public entry point
abstract final class ProviderDebug {
  /// The service extension returning [toJson].
  static const statsExtension = providerStatsExtension;

  /// The service extension resetting the stats, see [reset].
  static const resetExtension = providerResetExtension;

  /// The service extension enabling or disabling the tracking. It takes an
  /// `enabled` parameter, `'true'` or `'false'`.
  static const setEnabledExtension = providerSetEnabledExtension;

  /// The service extension showing or hiding the rebuild overlay (see
  /// [isRebuildOverlayShown]) and returning its badges.
  ///
  /// It takes an optional `enabled` parameter, `'true'` or `'false'`, and
  /// returns `{"enabled": bool, "entries": [RebuildOverlayEntry.toJson(),
  /// ...]}`.
  static const overlayExtension = providerOverlayExtension;

  /// The service extension reading and writing [isExplainingRebuilds] and
  /// [isExplainingFirstBuilds].
  ///
  /// It takes optional `enabled` and `explainFirstBuilds` parameters,
  /// `'true'` or `'false'`, and returns `{"enabled": bool,
  /// "explainFirstBuilds": bool, "tracking": bool}`, where `tracking` is
  /// [isEnabled].
  static const explainRebuildsExtension = providerExplainRebuildsExtension;

  /// The service extension reading and writing [isWarningOnUselessNotify].
  ///
  /// It takes an optional `enabled` parameter, `'true'` or `'false'`, and
  /// returns `{"enabled": bool, "tracking": bool}`. Enabling it also enables
  /// the tracking (see [enable]): without it, no notify is judged.
  static const warnOnUselessNotifyExtension = providerWarnOnUselessNotifyExtension;

  /// The event DevTools receives for each useless notify.
  static const uselessNotifyEvent = providerUselessNotifyEvent;

  /// The event DevTools receives for each tracked build of a
  /// `ProviderBuilder`, with the [RebuildExplanation.toJson] payload.
  static const rebuildEvent = providerRebuildEvent;

  /// The color of the flashes of the `ProviderOpacity` and `ProviderPaint`
  /// updates in the rebuild overlay. Builders use [RebuildReason.color].
  static const Color renderUpdateColor = providerRenderUpdateColor;

  /// Whether [isExplainingRebuilds] also prints the first build of each
  /// `ProviderBuilder`. `false` by default: a screen would print one line
  /// per builder when it opens.
  static bool get isExplainingFirstBuilds => isDebugExplainingFirstBuilds;

  static set isExplainingFirstBuilds(bool value) => isDebugExplainingFirstBuilds = value;

  /// Whether a `debugPrint` warning is emitted for each useless notify.
  /// `false` by default.
  static bool get isWarningOnUselessNotify => isDebugWarningOnUselessNotify;

  static set isWarningOnUselessNotify(bool value) => isDebugWarningOnUselessNotify = value;

  /// Whether each rebuild of a `ProviderBuilder` is explained with
  /// `debugPrint`, to answer "why did this rebuild?":
  ///
  /// ```
  /// provider: [cart] rebuilt: select[1] false → true, after CartVM.toggle (cart_vm.dart:42:5)
  /// ```
  ///
  /// Setting it to `true` also enables the tracking (see [enable]): the
  /// builders already in the tree are explained from their next build.
  /// Setting it back to `false` only stops the printing. The first builds
  /// are not printed unless [isExplainingFirstBuilds] is `true`. Does nothing
  /// outside debug mode.
  static bool get isExplainingRebuilds => isDebugExplainingRebuilds;

  static set isExplainingRebuilds(bool value) {
    if (!kDebugMode) return;
    if (value) {
      debugEnsureProviderServiceExtensions();
    }
    debugSetExplainRebuilds(value);
  }

  /// Whether the rebuild overlay is painted over the app.
  ///
  /// The overlay shows a badge on each visible `ProviderBuilder` with its
  /// number of builds, and on each `ProviderOpacity` and `ProviderPaint`
  /// with its number of updates. The target flashes in the color of the
  /// last [RebuildReason], and the background of its badge heats up with
  /// the rebuild rate. Tapping a badge prints its last explanation with
  /// `debugPrint`; tapping the legend prints all of them.
  ///
  /// It can be toggled at any time, also from DevTools. Setting it to
  /// `true` also enables the tracking (see [enable]), and the widgets
  /// already on screen start with a badge at 0. It appears over the app
  /// without any setup; wrap a subtree in a `ProviderDebugOverlay` to choose
  /// where it is painted. The app never rebuilds nor repaints because of it.
  ///
  /// ```dart
  /// ProviderDebug.isRebuildOverlayShown = true;
  /// ```
  ///
  /// [disable] hides it. Does nothing outside debug mode.
  static bool get isRebuildOverlayShown => isDebugRebuildOverlayShown.value;

  static set isRebuildOverlayShown(bool value) {
    if (!kDebugMode) return;
    if (value) {
      debugEnsureProviderServiceExtensions();
    }
    debugSetShowRebuildOverlay(value);
  }

  /// Notifies when [isRebuildOverlayShown] changes, from DevTools for example,
  /// for a debug switch in the app.
  static ValueListenable<bool> get isRebuildOverlayShownListenable => isDebugRebuildOverlayShown;

  /// The badges of the rebuild overlay: one per mounted `ProviderBuilder`,
  /// `ProviderOpacity` and `ProviderPaint` known to the tracking, with its
  /// count, color, rate and rectangle (`null` when hidden: under an opaque
  /// route, `Offstage`, scrolled out...).
  ///
  /// Available even while the overlay is hidden. Empty outside debug mode.
  static List<RebuildOverlayEntry> get rebuildOverlayEntries {
    if (!kDebugMode) return const [];
    return debugProviderOverlayEntries();
  }

  /// The most recent rebuild explanations, at most 500, oldest first.
  ///
  /// Cleared by [reset]. Empty while the tracking is disabled.
  static List<RebuildExplanation> get rebuildLog {
    if (!kDebugMode) return const [];
    return List.unmodifiable(debugRegistry.rebuildLog.entries);
  }

  /// Whether the tracking is enabled. Always `false` outside debug mode.
  static bool get isEnabled => debugRegistry.isEnabled;

  /// A snapshot of the current stats.
  ///
  /// A notify may only be counted after the next frame: in a test, read it
  /// after `tester.pump()`.
  static ProviderStats get stats => debugProviderStats();

  /// Starts tracking builds and notifies. Does nothing outside debug mode.
  ///
  /// The builders are tracked from their next build. [isWarningOnUselessNotify]
  /// and [isExplainingRebuilds], when given, set the settings of the same name.
  static void enable({bool? isWarningOnUselessNotify, bool? isExplainingRebuilds}) {
    if (!kDebugMode) return;
    debugEnsureProviderServiceExtensions();
    debugEnableTracking(isWarningOnUselessNotify: isWarningOnUselessNotify, isExplainingRebuilds: isExplainingRebuilds);
  }

  /// Stops tracking and hides the rebuild overlay.
  ///
  /// The stats collected so far are kept until [reset].
  static void disable() {
    if (!kDebugMode) return;
    debugDisableTracking();
  }

  /// Resets all the counters. The builders and notifiers still in use stay
  /// tracked.
  static void reset() {
    if (!kDebugMode) return;
    debugResetTracking();
  }

  /// The stats of [notifier], or `null` if no tracked `ProviderBuilder`
  /// ever listened to it (or [reset] forgot it).
  static NotifierStats? statsFor(ChangeNotifier notifier) {
    if (!kDebugMode) return null;
    final record = debugRegistry.notifierRecords[notifier];
    return record != null && record.isSeenByConsumer ? record.snapshot() : null;
  }

  /// [stats] as a JSON-compatible map, the payload of [statsExtension].
  static Map<String, Object?> toJson() => stats.toJson();

  /// A human-readable summary of [stats].
  static String report() => stats.report();
}
