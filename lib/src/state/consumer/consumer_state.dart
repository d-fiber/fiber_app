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

import 'package:fiber_app/src/state/debug/records/overlay/debug_tracked_state.dart';
import 'package:fiber_app/src/state/debug/support/build_context_dirty.dart';
import 'package:fiber_app/src/state/propagation/dispatch/dispatcher.dart';
import 'package:fiber_app/src/state/propagation/dispatch/dispatcher_member.dart';
import 'package:fiber_app/src/state/propagation/lookup/notifier_lookup.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The state of a widget that follows a notifier through its [Dispatcher]:
/// `ProviderBuilder`, `ProviderOpacity` and `ProviderPaint`.
///
/// It finds the notifier at each build, joins its dispatcher, follows the
/// [TickerMode] above to wait while hidden, and leaves both on dispose. A
/// subclass builds with [buildWith] and reacts to the notifies in
/// [evaluateChange]:
///
/// ```dart
/// @override
/// Widget buildWith({required T notifier, required int version}) => ...;
///
/// @override
/// void evaluateChange({required T notifier, required int version}) => setState(() {});
/// ```
@internal
abstract base class ConsumerState<T extends ChangeNotifier, W extends StatefulWidget> extends State<W>
    implements DispatcherMember, DebugTrackedState {
  /// The notifier of the last build.
  T? _notifier;
  Dispatcher? _dispatcher;
  ValueListenable<TickerModeData>? _tickerMode;

  /// The notify version the last build or evaluation saw, -1 while a build
  /// is in progress or after one that failed.
  @protected
  int seenVersion = -1;

  /// Whether this widget keeps following the notifier while hidden, see
  /// `ProviderBuilder.isUpdatingWhenHidden`.
  bool get isUpdatingWhenHidden;

  /// Whether this widget is hidden and waits to be shown before following
  /// the notifier again.
  @protected
  bool get isHidden => !isUpdatingWhenHidden && _tickerMode?.value.enabled == false;

  @override
  String? get debugLabel => null;

  @override
  Widget? get debugChild => null;

  /// Builds with [notifier], [version] being the notify version of its
  /// state.
  @protected
  Widget buildWith({required T notifier, required int version});

  /// Reacts to the notifies up to [version], once this widget is mounted,
  /// shown, not already dirty, and did not see [version] yet.
  @protected
  void evaluateChange({required T notifier, required int version});

  /// Finds what this widget depends on above it: the [TickerMode], and
  /// what a subclass adds. Called at the first build and when the widget
  /// moved with a `GlobalKey`.
  @protected
  @mustCallSuper
  void locate() {
    final tickerMode = TickerMode.getValuesNotifier(context);
    if (!identical(tickerMode, _tickerMode)) {
      _tickerMode?.removeListener(_onTickerModeChanged);
      _tickerMode = tickerMode..addListener(_onTickerModeChanged);
    }
  }

  /// Called when this widget is shown again, before it catches up;
  /// [isNotifyMissed] tells whether notifies came while it was hidden.
  @protected
  void didShow({required bool isNotifyMissed}) {}

  @override
  void activate() {
    super.activate();
    // Moved with a GlobalKey: maybe under another TickerMode.
    locate();
  }

  @override
  bool evaluate(int version) {
    if (!mounted || seenVersion == version) return false;
    if (context.isMarkedDirty) return false;
    if (isHidden) return true;
    final notifier = _notifier;
    if (notifier == null) return false;
    evaluateChange(notifier: notifier, version: version);
    return false;
  }

  @override
  Widget build(BuildContext context) {
    if (_tickerMode == null) {
      locate();
    }
    final notifier = lookUpNotifier<T>(context);
    return buildWith(notifier: notifier, version: _attach(notifier).version);
  }

  @override
  void dispose() {
    _dispatcher?.remove(this);
    _dispatcher = null;
    _notifier = null;
    _tickerMode?.removeListener(_onTickerModeChanged);
    _tickerMode = null;
    super.dispose();
  }

  // TickerMode notifies while an ancestor builds, so setState is allowed.
  void _onTickerModeChanged() {
    final dispatcher = _dispatcher;
    if (!mounted || isHidden || dispatcher == null) return;
    didShow(isNotifyMissed: seenVersion != dispatcher.version);
    evaluate(dispatcher.version);
  }

  /// The dispatcher of [notifier], joined if this widget follows another
  /// one.
  Dispatcher _attach(T notifier) {
    final current = _dispatcher;
    if (current != null && identical(notifier, _notifier)) return current;
    current?.remove(this);
    _notifier = notifier;
    return _dispatcher = Dispatcher.of(notifier)..add(this);
  }
}
