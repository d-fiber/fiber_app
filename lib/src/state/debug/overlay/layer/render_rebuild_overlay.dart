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
import 'package:fiber_app/src/state/debug/overlay/painting/overlay_badge.dart';
import 'package:fiber_app/src/state/debug/overlay/painting/overlay_entries.dart';
import 'package:fiber_app/src/state/debug/overlay/painting/overlay_geometry.dart';
import 'package:fiber_app/src/state/debug/overlay/painting/overlay_legend.dart';
import 'package:fiber_app/src/state/debug/overlay/painting/overlay_painter.dart';
import 'package:fiber_app/src/state/debug/overlay/painting/overlay_region.dart';
import 'package:fiber_app/src/state/debug/overlay/painting/overlay_visible_target.dart';
import 'package:fiber_app/src/state/debug/records/overlay/debug_overlay_changes.dart';
import 'package:fiber_app/src/state/debug/records/overlay/overlay_events.dart';
import 'package:fiber_app/src/state/debug/registry/debug_registry.dart';
import 'package:fiber_app/src/state/debug/support/provider_log_tag.dart';
import 'package:fiber_log/write.dart' show log;
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';

/// Paints the badges of the rebuild overlay above its child, or alone in an
/// `OverlayEntry`.
///
/// One render object paints every badge and repaints only itself, so the
/// overlay never makes the app rebuild or repaint.
@internal
final class RenderRebuildOverlay extends RenderProxyBox {
  /// The mounted overlays, in attach order.
  static final List<RenderRebuildOverlay> hosts = [];

  /// Whether it was inserted in the root `Overlay` because no
  /// `ProviderDebugOverlay` is mounted.
  final bool isAuto;
  FlutterView? _view;

  /// What the last paint showed: the hit regions in local coordinates,
  /// topmost last.
  List<OverlayBadge> _badges = const [];

  /// Where the legend was painted, in local coordinates.
  Rect? _legend;

  /// The targets and their rectangles at the last paint, to detect moves.
  List<Object> _painted = const [];

  /// The region under the pointer that went down, until it goes up.
  OverlayRegion? _pressed;

  /// An overlay painted in [_view].
  RenderRebuildOverlay({required this.isAuto, this._view});

  /// The overlay that paints: a `ProviderDebugOverlay` first, otherwise
  /// the automatic one. Several would paint the same badges.
  static RenderRebuildOverlay? get primary {
    for (final host in hosts) {
      if (!host.isAuto) return host;
    }
    return hosts.isEmpty ? null : hosts.first;
  }

  /// The view whose padding the legend avoids.
  FlutterView? get view => _view;

  set view(FlutterView? value) {
    if (identical(value, _view)) return;
    _view = value;
    markNeedsPaint();
  }

  /// Whether this overlay paints the badges.
  bool get isActive => isDebugRebuildOverlayShown.value && debugRegistry.isEnabled && identical(primary, this);

  /// The badges painted by the last paint, in local coordinates.
  @visibleForTesting
  List<OverlayBadge> get debugBadges => _badges;

  /// The legend painted by the last paint, in local coordinates.
  @visibleForTesting
  Rect? get debugLegend => _legend;

  @override
  bool get isRepaintBoundary => true;

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    hosts.add(this);
    debugOverlayChanges.addListener(_onChanged);
    isDebugRebuildOverlayShown.addListener(_onToggled);
  }

  @override
  void detach() {
    hosts.remove(this);
    debugOverlayChanges.removeListener(_onChanged);
    isDebugRebuildOverlayShown.removeListener(_onToggled);
    _forgetPaint();
    super.detach();
  }

  @override
  void performLayout() {
    if (child == null) {
      size = constraints.biggest;
    } else {
      super.performLayout();
    }
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) =>
      child == null ? constraints.biggest : super.computeDryLayout(constraints);

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (isActive && _regionAt(position) != null) {
      result.add(BoxHitTestEntry(this, position));
      return true;
    }
    return super.hitTest(result, position: position);
  }

  @override
  bool hitTestSelf(Offset position) => false;

  @override
  void handleEvent(PointerEvent event, BoxHitTestEntry entry) {
    switch (event) {
      case PointerDownEvent():
        _pressed = _regionAt(event.localPosition);
      case PointerUpEvent():
        final pressed = _pressed;
        _pressed = null;
        if (pressed != null && _regionAt(event.localPosition) == pressed) {
          log.info(
            message: 'provider: ${pressed.describe(badges: _badges, now: debugOverlayNow())}',
            tag: providerLogTag,
          );
        }
      case PointerCancelEvent():
        _pressed = null;
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    super.paint(context, offset);
    if (!isActive) {
      _forgetPaint();
      return;
    }
    final canvas = context.canvas;
    final now = debugOverlayNow();
    final targets = _visibleTargets();
    canvas
      ..save()
      ..clipRect((Offset.zero & size).shift(offset));
    final painter = OverlayPainter(canvas: canvas, offset: offset, size: size, now: now);
    // Flashes first, below all the badges.
    painter.paintFlashes(targets);
    final badges = painter.paintBadges(targets);
    _legend = OverlayLegend(size: size, view: _view).paint(canvas: canvas, offset: offset);
    canvas.restore();
    _badges = badges;
    _painted = _signature(targets);
  }

  /// After a frame: repaints if a badge moved or is still fading.
  void checkRepaint() {
    if (!attached || !isActive) return;
    final now = debugOverlayNow();
    final targets = _visibleTargets();
    final isAnimating = targets.any((visible) => overlayAgeOf(target: visible.target, now: now) < overlayRateWindow);
    if (isAnimating || !listEquals(_signature(targets), _painted)) {
      markNeedsPaint();
    }
  }

  /// Forgets what the last paint showed: nothing is painted any more.
  void _forgetPaint() {
    _badges = const [];
    _painted = const [];
    _legend = null;
  }

  /// Repaints after a tracked build or update.
  void _onChanged() {
    if (owner case final owner? when isActive && !owner.debugDoingPaint) {
      markNeedsPaint();
    }
  }

  /// Repaints when the overlay is shown or hidden.
  void _onToggled() {
    if (attached) {
      markNeedsPaint();
    }
  }

  /// The region at [position]: the legend, else the topmost badge there.
  OverlayRegion? _regionAt(Offset position) {
    final legend = _legend;
    if (legend != null && legend.contains(position)) return const LegendRegion();
    for (final badge in _badges.reversed) {
      if (badge.rect.contains(position)) return BadgeRegion(badge.target);
    }
    return null;
  }

  /// The visible targets and their rectangles in local coordinates.
  List<OverlayVisibleTarget> _visibleTargets() {
    final inverse = overlayInverseRootTransform(this);
    if (inverse == null) return const [];
    final root = overlayRenderRoot(this);
    return [
      for (final target in debugOverlayTargets())
        if (overlayGlobalRect(target: target, root: root) case final rect?)
          OverlayVisibleTarget(target: target, rect: MatrixUtils.transformRect(inverse, rect)),
    ];
  }

  /// The targets and their rectangles, flat, to compare two paints.
  List<Object> _signature(List<OverlayVisibleTarget> targets) => [
    for (final visible in targets) ...[visible.target, visible.rect],
  ];
}
