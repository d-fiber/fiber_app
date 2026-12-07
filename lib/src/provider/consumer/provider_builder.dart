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

import 'package:fiber_app/src/provider/debug/hooks/consumer_debug_hooks.dart';
import 'package:fiber_app/src/provider/debug/hooks/debug_build.dart';
import 'package:fiber_app/src/provider/debug/hooks/debug_tracked_state.dart';
import 'package:fiber_app/src/provider/debug/overlay/rebuild_overlay_kind.dart';
import 'package:fiber_app/src/provider/debug/service/service_extensions.dart';
import 'package:fiber_app/src/provider/propagation/dispatch/dispatcher.dart';
import 'package:fiber_app/src/provider/propagation/dispatch/dispatcher_member.dart';
import 'package:fiber_app/src/provider/propagation/lookup/notifier_lookup.dart';
import 'package:fiber_app/src/provider/select/provider_selector.dart';
import 'package:fiber_app/src/provider/select/snapshot/snapshot.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Builds the part of the screen of [ProviderBuilder.builder] with the
/// notifier.
typedef ProviderBuilderCallback<T> = Widget Function(T provider);

/// Builds the part of the screen of [ProviderBuilder.childBuilder] with the
/// notifier, around a [child] built once by the caller.
typedef ProviderChildBuilderCallback<T> = Widget Function(
  T provider,
  Widget child,
);

/// The part of a screen that rebuilds when its notifier changes.
///
/// A screen built by `Provider` is built once. Wrap in a `ProviderBuilder`
/// each part that shows the state, and give it a [select] so that it
/// rebuilds only when what it shows changed: the rest of the screen is left
/// untouched.
///
/// ```dart
/// // Rebuilds on every notifyListeners():
/// ProviderBuilder<ProviderMyView>(
///   builder: (p) => Text(p.state.title),
/// )
///
/// // Rebuilds only when the title changes:
/// ProviderBuilder<ProviderMyView>(
///   select: (p) => p.state.title,
///   builder: (p) => Text(p.state.title),
/// )
/// ```
///
/// [select] can return a list, a set or a map, compared by content, so a
/// change made in place (`state.items.add`) is seen, and several values at
/// once: `(p) => [p.state.a, p.state.b]`. Do not return one of your own
/// mutable objects, which is the same instance before and after a change:
/// return its fields, or make it a `Versioned`.
///
/// Several notifies in a row cause at most one rebuild per frame, and a
/// screen that is not visible (covered by another route, an inactive tab)
/// catches up when it is shown again, see [updateWhenHidden].
///
/// In a list, use one `ProviderBuilder` per row, each selecting what its
/// row shows, so a change rebuilds only the rows it touches:
///
/// ```dart
/// ProviderBuilder<ProviderTodo>(
///   select: (p) => p.state.todos.length,
///   builder: (p) => ListView.builder(
///     itemCount: p.state.todos.length,
///     itemBuilder: (context, i) => ProviderBuilder<ProviderTodo>(
///       select: (p) => [p.state.todos[i].title, p.state.todos[i].done],
///       builder: (p) => TodoTile(p.state.todos[i]),
///     ),
///   ),
/// )
/// ```
final class ProviderBuilder<T extends ChangeNotifier> extends StatefulWidget {
  /// Builds the observed part of the screen with the current notifier.
  ///
  /// `null` with [ProviderBuilder.child], which uses [childBuilder].
  final ProviderBuilderCallback<T>? builder;

  /// The `builder` of [ProviderBuilder.child], `null` with the default
  /// constructor.
  final ProviderChildBuilderCallback<T>? childBuilder;

  /// The widget passed back to [childBuilder], `null` with the default
  /// constructor.
  final Widget? child;

  /// The value this builder depends on: it rebuilds only when that value
  /// changes. `null` rebuilds on every notify.
  final ProviderSelector<T>? select;

  /// The name of this builder in the `ProviderDebug` reports, in debug
  /// mode only. `null` uses the widget type and its creation location.
  final String? debugLabel;

  /// Whether this builder keeps rebuilding while it is not visible.
  ///
  /// By default (`false`), a builder on a screen covered by another route
  /// or in an inactive tab waits: when it is shown again, it rebuilds once
  /// if what it selects changed meanwhile. Set it to `true` for a part that
  /// must stay current while hidden, such as one that starts an animation.
  final bool updateWhenHidden;

  /// A builder of the part of the screen that follows the notifier `T`.
  const ProviderBuilder({
    super.key,
    required ProviderBuilderCallback<T> this.builder,
    this.select,
    this.debugLabel,
    this.updateWhenHidden = false,
  }) : childBuilder = null,
       child = null;

  /// Like the default constructor, with a [child] built once by the caller
  /// and passed back to [builder] at each rebuild: the [child] subtree is
  /// not rebuilt when only this `ProviderBuilder` rebuilds.
  ///
  /// ```dart
  /// ProviderBuilder<ProviderPlayer>.child(
  ///   select: (p) => p.state.highlighted,
  ///   child: const ExpensiveCover(),
  ///   builder: (provider, child) => DecoratedBox(
  ///     decoration: BoxDecoration(
  ///       border: provider.state.highlighted ? Border.all() : null,
  ///     ),
  ///     child: child,
  ///   ),
  /// )
  /// ```
  const ProviderBuilder.child({
    super.key,
    required ProviderChildBuilderCallback<T> builder,
    required Widget this.child,
    this.select,
    this.debugLabel,
    this.updateWhenHidden = false,
  }) : childBuilder = builder,
       builder = null;

  @override
  State<ProviderBuilder<T>> createState() => _ProviderBuilderState<T>();
}

final class _ProviderBuilderState<T extends ChangeNotifier>
    extends State<ProviderBuilder<T>>
    implements DispatcherMember, DebugTrackedState {
  /// The notifier of the last build.
  T? _notifier;
  Dispatcher? _dispatcher;

  /// The notify version the last build or evaluation saw.
  int _seenVersion = -1;

  /// A copy of the value selected by the last successful build.
  Object? _snapshot = changedSnapshot;

  /// The widget returned by the last build.
  Widget? _lastChild;

  /// Whether [build] checks the selected value before rebuilding, because
  /// this state was marked dirty only since an ancestor builder was.
  bool _shouldCheckOnBuild = false;

  /// The nearest `ProviderBuilder` above, whatever its notifier.
  _ProviderBuilderState<ChangeNotifier>? _parentBuilder;
  ValueListenable<TickerModeData>? _tickerMode;

  bool get _isHidden =>
      !widget.updateWhenHidden && _tickerMode?.value.enabled == false;

  @override
  RebuildOverlayKind get debugOverlayKind => RebuildOverlayKind.builder;

  @override
  String? get debugLabel => widget.debugLabel;

  @override
  Widget? get debugChild => widget.child;

  @override
  void initState() {
    super.initState();
    if (kDebugMode) {
      debugEnsureProviderServiceExtensions();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _shouldCheckOnBuild = false;
  }

  @override
  void didUpdateWidget(ProviderBuilder<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    _shouldCheckOnBuild = false;
  }

  @override
  void reassemble() {
    super.reassemble();
    _shouldCheckOnBuild = false;
  }

  @override
  void activate() {
    super.activate();
    // Moved with a GlobalKey: maybe under another TickerMode or builder.
    _locate();
  }

  @override
  bool evaluate(int version) {
    if (!mounted || _seenVersion == version) return false;
    if (_isDirty(context)) return false;
    if (_isHidden) return true;
    final notifier = _notifier;
    final select = widget.select;
    if (notifier == null) return false;
    if (select == null) {
      setState(() {});
      return false;
    }
    if (_isAncestorDirty()) {
      _shouldCheckOnBuild = true;
      if (kDebugMode) {
        debugProviderConsumerCheckOnBuild(this);
      }
      setState(() {});
      return false;
    }
    if (_isUnchanged(notifier: notifier, select: select)) {
      _seenVersion = version;
      if (kDebugMode) {
        debugProviderConsumerSkip(this);
      }
      return false;
    }
    setState(() {});
    return false;
  }

  @override
  Widget build(BuildContext context) {
    if (_tickerMode == null) {
      _locate();
    }
    final notifier = lookUpNotifier<T>(context);
    final version = _attach(notifier).version;
    final select = widget.select;
    if (_shouldCheckOnBuild) {
      _shouldCheckOnBuild = false;
      final last = _lastChild;
      if (select != null &&
          last != null &&
          _isUnchanged(notifier: notifier, select: select)) {
        _seenVersion = version;
        if (kDebugMode) {
          debugProviderConsumerSkip(this);
        }
        return last;
      }
    }
    final debugPreviousSnapshot = _snapshot;
    // If select or builder throws, the next notify rebuilds.
    _snapshot = changedSnapshot;
    _seenVersion = -1;
    // Captured before select and builder: a notify they make is newer.
    final snapshot = select == null
        ? changedSnapshot
        : snapshotOf(select(notifier));
    if (kDebugMode) {
      debugProviderConsumerBuild(
        DebugBuild(
          state: this,
          notifier: notifier,
          hasSelect: select != null,
          debugLabel: widget.debugLabel,
          child: widget.child,
          isFirstBuild: _lastChild == null,
          previousSnapshot: debugPreviousSnapshot,
          snapshot: snapshot,
        ),
      );
    }
    final child = _callBuilder(notifier);
    _snapshot = snapshot;
    _seenVersion = version;
    _lastChild = child;
    return child;
  }

  @override
  void dispose() {
    if (kDebugMode) {
      debugProviderConsumerDispose(this);
    }
    _dispatcher?.remove(this);
    _dispatcher = null;
    _notifier = null;
    _tickerMode?.removeListener(_onTickerModeChanged);
    _tickerMode = null;
    super.dispose();
  }

  void _locate() {
    final tickerMode = TickerMode.getValuesNotifier(context);
    if (!identical(tickerMode, _tickerMode)) {
      _tickerMode?.removeListener(_onTickerModeChanged);
      _tickerMode = tickerMode..addListener(_onTickerModeChanged);
    }
    _parentBuilder = context
        .findAncestorStateOfType<_ProviderBuilderState<ChangeNotifier>>();
  }

  // TickerMode notifies while an ancestor builds, so setState is allowed.
  void _onTickerModeChanged() {
    final dispatcher = _dispatcher;
    if (!mounted || _isHidden || dispatcher == null) return;
    if (kDebugMode && _seenVersion != dispatcher.version) {
      debugProviderConsumerShown(this);
    }
    evaluate(dispatcher.version);
  }

  Dispatcher _attach(T notifier) {
    final current = _dispatcher;
    if (current != null && identical(notifier, _notifier)) return current;
    current?.remove(this);
    _notifier = notifier;
    return _dispatcher = Dispatcher.of(notifier)..add(this);
  }

  bool _isUnchanged({
    required T notifier,
    required ProviderSelector<T> select,
  }) {
    try {
      return snapshotMatches(snapshot: _snapshot, value: select(notifier));
    } on Object {
      // build() runs select again and reports the error.
      return false;
    }
  }

  /// Whether a `ProviderBuilder` above is going to rebuild.
  bool _isAncestorDirty() {
    for (
      var ancestor = _parentBuilder;
      ancestor != null;
      ancestor = ancestor._parentBuilder
    ) {
      if (ancestor.mounted && _isDirty(ancestor.context)) return true;
    }
    return false;
  }

  Widget _callBuilder(T notifier) => switch (widget) {
    ProviderBuilder(:final builder?) => builder(notifier),
    ProviderBuilder(:final childBuilder!, :final child!) => childBuilder(
      notifier,
      child,
    ),
  };
}

/// Whether the element of [context] is marked to rebuild.
bool _isDirty(BuildContext context) => switch (context) {
  Element(:final dirty) => dirty,
  _ => false,
};
