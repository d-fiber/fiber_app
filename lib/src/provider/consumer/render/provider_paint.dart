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

import 'package:fiber_app/src/provider/consumer/render/render_binding_state.dart';
import 'package:fiber_app/src/provider/debug/hooks/render_debug_hooks.dart';
import 'package:fiber_app/src/provider/debug/overlay/rebuild_overlay_kind.dart';
import 'package:fiber_app/src/provider/select/provider_selector.dart';
import 'package:fiber_app/src/provider/select/snapshot/snapshot.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Paints with the current notifier, see [ProviderPaint.painter].
typedef ProviderPainterCallback<T> = void Function(
  T provider,
  Canvas canvas,
  Size size,
);

/// A canvas painted from the nearest `Provider<T>`, repainted without
/// rebuilding nor laying out again when the notifier changes.
///
/// Use it for a drawing that follows the state often, a progress bar, a
/// chart, a waveform: a `ProviderBuilder` around a `CustomPaint` would
/// rebuild the widget at each change. Give a [select] to repaint only when
/// the value it returns changes, compared like `ProviderBuilder.select`;
/// without it, every notify repaints.
///
/// ```dart
/// ProviderPaint<ProviderDownload>(
///   select: (p) => p.state.progress,
///   size: const Size(double.infinity, 4),
///   painter: (provider, canvas, size) {
///     canvas.drawRect(Offset.zero & size, Paint()..color = Colors.black12);
///     canvas.drawRect(
///       Offset.zero & Size(size.width * provider.state.progress, size.height),
///       Paint()..color = Colors.blue,
///     );
///   },
/// )
/// ```
///
/// Like `CustomPaint`, it is sized by [child] if there is one (then
/// [painter] paints below it), otherwise by [size] within the constraints.
final class ProviderPaint<T extends ChangeNotifier> extends StatefulWidget {
  /// Paints with the current notifier. Called at each repaint.
  final ProviderPainterCallback<T> painter;

  /// The value the drawing depends on: it repaints only when that value
  /// changes. `null` repaints on every notify.
  final ProviderSelector<T>? select;

  /// See `CustomPaint.size`.
  final Size size;

  /// See `CustomPaint.child`. Never rebuilt by a notify.
  final Widget? child;

  /// See `CustomPaint.isComplex`.
  final bool isComplex;

  /// See `CustomPaint.willChange`.
  final bool willChange;

  /// Whether the canvas keeps repainting while hidden, see
  /// `ProviderBuilder.updateWhenHidden`.
  final bool updateWhenHidden;

  /// A canvas painted by [painter] with the notifier `T`.
  const ProviderPaint({
    super.key,
    required this.painter,
    this.select,
    this.size = Size.zero,
    this.child,
    this.isComplex = false,
    this.willChange = false,
    this.updateWhenHidden = false,
  });

  @override
  State<ProviderPaint<T>> createState() => _ProviderPaintState<T>();
}

final class _ProviderPaintState<T extends ChangeNotifier>
    extends RenderBindingState<T, ProviderPaint<T>> {
  final _Repaint _repaint = _Repaint();

  /// A copy of the value the canvas shows, or will show at the next paint.
  Object? _snapshot = changedSnapshot;

  /// The notify version the canvas was last painted for, without select.
  int _paintedVersion = -1;

  /// Incremented when a build finds a state the canvas does not show yet,
  /// so that the new painter repaints even with the same
  /// [ProviderPaint.painter].
  int _generation = 0;

  @override
  RebuildOverlayKind get debugOverlayKind => RebuildOverlayKind.paint;

  @override
  bool get updateWhenHidden => widget.updateWhenHidden;

  @override
  void apply(T notifier) {
    if (widget.select case final select?) {
      final value = select(notifier);
      if (snapshotMatches(snapshot: _snapshot, value: value)) return;
      _snapshot = snapshotOf(value);
    }
    _paintedVersion = seenVersion;
    if (kDebugMode) {
      debugProviderRenderUpdate(notifier: notifier, state: this);
    }
    _repaint.repaint();
  }

  @override
  Widget buildRender({required T notifier, required int version}) {
    if (_refreshSnapshot(notifier: notifier, version: version)) {
      _generation++;
    }
    _paintedVersion = version;
    return CustomPaint(
      painter: _ProviderPainter<T>(
        notifier: notifier,
        callback: widget.painter,
        repaint: _repaint,
        generation: _generation,
        onPaint: _onPaint,
      ),
      size: widget.size,
      isComplex: widget.isComplex,
      willChange: widget.willChange,
      child: widget.child,
    );
  }

  @override
  void dispose() {
    super.dispose();
    _repaint.dispose();
  }

  /// Updates [_snapshot] for the state of [version], and returns whether the
  /// canvas does not show that state yet.
  bool _refreshSnapshot({required T notifier, required int version}) {
    final select = widget.select;
    if (select == null) {
      _snapshot = changedSnapshot;
      return _paintedVersion != version;
    }
    final previous = _snapshot;
    _snapshot = changedSnapshot;
    final value = select(notifier);
    final isStale = !snapshotMatches(snapshot: previous, value: value);
    _snapshot = snapshotOf(value);
    return isStale;
  }

  /// Records the value the canvas shows: the state may have changed without
  /// a notify since the last evaluation.
  void _onPaint(T notifier) {
    final select = widget.select;
    if (select == null) return;
    try {
      _snapshot = snapshotOf(select(notifier));
    } on Object {
      _snapshot = changedSnapshot;
    }
  }
}

/// The repaint signal of a [ProviderPaint], listened to by its painter.
final class _Repaint extends ChangeNotifier {
  void repaint() => notifyListeners();
}

final class _ProviderPainter<T> extends CustomPainter {
  final T notifier;
  final ProviderPainterCallback<T> callback;

  /// See `_ProviderPaintState._generation`.
  final int generation;

  /// See `_ProviderPaintState._onPaint`.
  final ValueChanged<T> onPaint;

  _ProviderPainter({
    required this.notifier,
    required this.callback,
    required Listenable repaint,
    required this.generation,
    required this.onPaint,
  }) : super(repaint: repaint);

  @override
  void paint(Canvas canvas, Size size) {
    onPaint(notifier);
    callback(notifier, canvas, size);
  }

  @override
  bool shouldRepaint(_ProviderPainter<T> oldDelegate) =>
      oldDelegate.generation != generation ||
      !identical(oldDelegate.callback, callback) ||
      !identical(oldDelegate.notifier, notifier);
}
