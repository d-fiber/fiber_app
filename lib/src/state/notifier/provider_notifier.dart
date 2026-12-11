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

import 'package:fiber_app/src/state/debug/support/debug_listeners.dart';
import 'package:fiber_app/src/state/debug/trace/stack_frames.dart';
import 'package:fiber_app/src/state/notifier/hooks/notifier_hook.dart';
import 'package:fiber_app/src/state/notifier/lifecycle/notify_after_dispose_warning.dart';
import 'package:fiber_app/src/state/notifier/lifecycle/report_lifecycle_error.dart';
import 'package:fiber_app/src/state/notifier/resources/notifier_resources.dart';
import 'package:fiber_app/src/state/notifier/resources/select_listener.dart';
import 'package:fiber_app/src/state/select/versioned.dart';
import 'package:fiber_log/write.dart' show LogGroups, LogWriter;
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The view model of one screen: it holds the [state] the view renders and
/// tells the view when it changed.
///
/// Use it for everything a screen shows or does. Subclass it, change the
/// fields of [state] in methods, and call [notifyListeners] after each
/// change the view should show. A `Provider` creates it above the screen,
/// and each `ProviderBuilder` below rebuilds when what it selects changed.
///
/// ```dart
/// final class CounterState {
///   int value = 0;
/// }
///
/// final class CounterProvider extends ProviderNotifier<CounterState> {
///   CounterProvider() : super(CounterState());
///
///   void increment() {
///     state.value++;
///     notifyListeners();
///   }
/// }
/// ```
///
/// Override the lifecycle methods to start and stop work with the screen:
/// [initState] to load data, [ready] to show a dialog once the screen is
/// drawn, [lifeCycle] when the app goes to background, [hidden] and
/// [visible] when another screen covers this one. They receive the
/// [BuildContext] of the widget that created the notifier, above the
/// `Scaffold` it builds: `Navigator.of`, `showDialog`, `Theme.of` and
/// `context.read` work, `Scaffold.of` does not. Check `context.mounted`
/// after an `await`, and keep the logic in methods without context so it
/// can be tested without a widget.
///
/// Subscriptions stored with `.store(this)` and listeners added with
/// [listenTo] are released by [dispose]. A `notifyListeners()` that arrives
/// after [dispose], from a late `await` or a forgotten timer, is ignored,
/// with a debug warning naming the calling line.
///
/// A provider is the only place of the app that writes logs, with [log]:
/// a view reports what the user did to its provider, which decides what is
/// worth a log entry.
abstract class ProviderNotifier<T> with ChangeNotifier {
  /// Whether a `notifyListeners()` received after [dispose] prints a
  /// warning in debug mode, once per calling line. `true` by default.
  static bool isDebugWarningNotifyAfterDispose = true;

  /// The state a view reads to render.
  final T state;
  final NotifierResources _resources = NotifierResources();
  bool _isDisposed = false;

  /// A notifier holding [state].
  ProviderNotifier(this.state) {
    assert(() {
      debugReportNotifierLifecycle(notifier: this, isCreated: true);
      return true;
    }());
  }

  /// Whether [dispose] was called.
  bool get isDisposed => _isDisposed;

  /// Writes the logs of this provider, the only part of the app that can.
  ///
  /// It offers only the groups of log messages of the app: each event is
  /// declared once in a `@LogMessages` group, with its severity, its text,
  /// its values and the tag of its feature, and `fiber build` writes the
  /// getter of the group. There is no free text to write, so an event keeps
  /// one wording and its values stay in the data of the entry:
  ///
  /// ```dart
  /// @LogMessages(tag: 'cart')
  /// abstract final class CartLogs {
  ///   @InfoLog('Cart paid: {items} items.')
  ///   void paid({required int items});
  /// }
  ///
  /// Future<void> pay() async {
  ///   await _cart.pay();
  ///   log.cart.paid(items: state.items.length);
  /// }
  /// ```
  ///
  /// The entries go to the logs the services opened in `main`; reading,
  /// sending and clearing them belongs to the services. A view does not log:
  /// it calls a method of its provider, which writes the entry.
  @protected
  LogGroups get log => const LogWriter();

  /// Tells the view that [state] changed, unless this notifier is disposed.
  ///
  /// After [dispose], the call is ignored instead of throwing, see
  /// [isDebugWarningNotifyAfterDispose].
  @override
  void notifyListeners() {
    if (_isDisposed) {
      assert(() {
        debugReportNotifyAfterDispose(notifier: this, stackTrace: StackTrace.current);
        return true;
      }());
      return;
    }
    super.notifyListeners();
  }

  /// Starts the work of this notifier, once, before the screen is first
  /// built.
  ///
  /// Start loads here rather than in the constructor: the constructor may
  /// run for a notifier that is thrown away. What is set synchronously here
  /// is already on the first frame.
  ///
  /// ```dart
  /// @override
  /// void initState(BuildContext context) {
  ///   state.title = 'Orders';
  ///   unawaited(load(context.read<ProviderAuth>().userId));
  /// }
  /// ```
  ///
  /// [context] can read other notifiers and the theme, but a dialog or a
  /// navigation cannot start during a build: use [ready] for them. Not
  /// called for a notifier given with `.value`, whose owner starts it. An
  /// exception is reported with [FlutterError.reportError] and the screen
  /// is still built. Does nothing by default.
  @protected
  void initState(BuildContext context) {}

  /// Reacts when the app goes to background or comes back, [lifecycle]
  /// being the new state.
  ///
  /// Use it to pause a timer or a stream in background and to refresh the
  /// data when the app comes back:
  ///
  /// ```dart
  /// @override
  /// void lifeCycle({required BuildContext context, required AppLifecycleState lifecycle}) {
  ///   if (lifecycle == AppLifecycleState.resumed) unawaited(load());
  /// }
  /// ```
  ///
  /// Called from [initState] until the notifier is disposed. Not called for
  /// a notifier given with `.value`. An exception is reported with
  /// [FlutterError.reportError]. Does nothing by default.
  @protected
  void lifeCycle({required BuildContext context, required AppLifecycleState lifecycle}) {}

  /// Reacts once, when the screen is first drawn.
  ///
  /// The place for what needs a screen on display, which [initState] runs
  /// too early for: a dialog, a snackbar, a navigation.
  ///
  /// ```dart
  /// @override
  /// void ready(BuildContext context) {
  ///   if (state.isFirstLaunch) {
  ///     unawaited(showDialog(context: context, builder: Onboarding.new));
  ///   }
  /// }
  /// ```
  ///
  /// Not called if the screen left before being drawn, nor for a notifier
  /// given with `.value`. Does nothing by default.
  @protected
  void ready(BuildContext context) {}

  /// Reacts when the screen is the top one again, after [hidden]: the screen
  /// pushed above it was popped.
  ///
  /// The place to refresh data the other screen may have changed, or to
  /// restart what [hidden] paused:
  ///
  /// ```dart
  /// @override
  /// void visible(BuildContext context) => unawaited(load());
  /// ```
  ///
  /// Not called for the first display: [initState] and [ready] cover it. A
  /// dialog or a bottom sheet does not hide the screen. Requires a
  /// `ProviderRouteObserver` in the `navigatorObservers` of the navigator;
  /// without it, neither [hidden] nor [visible] is called. Not called for a
  /// notifier given with `.value`. Does nothing by default.
  @protected
  void visible(BuildContext context) {}

  /// Reacts when the screen stops being the top one: another screen was
  /// pushed above it, or this one is being popped.
  ///
  /// The place to pause what only matters while the user sees the screen,
  /// a polling timer or a video:
  ///
  /// ```dart
  /// @override
  /// void hidden() => _poll?.cancel();
  /// ```
  ///
  /// Same conditions as [visible]. Does nothing by default.
  @protected
  void hidden() {}

  /// Calls [onChange] each time the value [select] reads from [source]
  /// changes.
  ///
  /// Use it when one view model depends on another one, for example a cart
  /// that reloads when the user changes:
  ///
  /// ```dart
  /// final class CartVM extends ProviderNotifier<CartState> {
  ///   final AuthVM auth;
  ///
  ///   CartVM(this.auth) : super(CartState()) {
  ///     listenTo(source: auth, select: (a) => a.state.userId, onChange: (id) => loadCart(id));
  ///   }
  /// }
  /// ```
  ///
  /// Values are compared like in `ProviderBuilder(select:)`: collections by
  /// content, a [Versioned] by its version. With
  /// [isFiredImmediately], [onChange] is also called now with the current
  /// value. The listener is removed when this notifier is disposed, or when
  /// the returned function is called. Two notifiers that keep changing each
  /// other are stopped after 100 rounds, with an assertion error in debug.
  @protected
  VoidCallback listenTo<S extends ChangeNotifier, V>({
    required S source,
    required void Function(V value) onChange,
    required V Function(S source) select,
    bool isFiredImmediately = false,
  }) {
    if (_isDisposed) return _doNothing;
    final listener = SelectListener<S, V>(owner: this, source: source, select: select, onChange: onChange);
    _resources.listeners.add(listener);
    listener.listen();
    if (isFiredImmediately) {
      onChange(listener.value);
    }
    return () => _resources.removeListener(listener);
  }

  /// Releases the [listenTo] listeners and the stored subscriptions, then
  /// disposes the notifier.
  @override
  void dispose() {
    final isDisposedBefore = _isDisposed;
    // First: a dispose refused during a notify leaves the notifier working,
    // so that the dispose made later releases it.
    super.dispose();
    _isDisposed = true;
    _resources.release();
    assert(() {
      if (!isDisposedBefore) {
        debugReportNotifierLifecycle(notifier: this, isCreated: false);
      }
      return true;
    }());
  }

  static void _doNothing() {}
}

/// The listeners added by `debugAddNotifierLifecycleListener`.
@internal
final DebugListeners<void Function(ProviderNotifier<Object?> notifier, bool isCreated)>
debugNotifierLifecycleListeners = DebugListeners();

/// The listeners added by `debugAddNotifyAfterDisposeListener`.
@internal
final DebugListeners<void Function(ProviderNotifier<Object?> notifier, String site)> debugNotifyAfterDisposeListeners =
    DebugListeners();

/// Tells the lifecycle listeners that [notifier] was created or disposed.
@internal
void debugReportNotifierLifecycle({required ProviderNotifier<Object?> notifier, required bool isCreated}) {
  debugNotifierLifecycleListeners.forEach((listener) => listener(notifier, isCreated));
}

/// Tells the listeners, and warns once per calling line, that [notifier]
/// received a `notifyListeners()` after it was disposed.
@internal
void debugReportNotifyAfterDispose({required ProviderNotifier<Object?> notifier, required StackTrace stackTrace}) {
  final isWarning = ProviderNotifier.isDebugWarningNotifyAfterDispose;
  if (!isWarning && debugNotifyAfterDisposeListeners.isEmpty) return;
  final site = debugNotifyCallSite(stackTrace);
  debugNotifyAfterDisposeListeners.forEach((listener) => listener(notifier, site));
  if (isWarning) {
    debugWarnNotifyAfterDisposeOnce(notifierType: notifier.runtimeType, site: site);
  }
}

/// What [notifier] registered and releases on dispose.
@internal
NotifierResources notifierResourcesOf(ProviderNotifier<Object?> notifier) => notifier._resources;

/// Calls [hook] on [notifier], reporting what it throws instead of letting
/// it break the build or the other notifiers.
@internal
void runNotifierHook({
  required ProviderNotifier<Object?> notifier,
  required BuildContext context,
  required NotifierHook hook,
}) {
  try {
    switch (hook) {
      case InitStateHook():
        notifier.initState(context);
      case LifeCycleHook(:final lifecycle):
        notifier.lifeCycle(context: context, lifecycle: lifecycle);
      case ReadyHook():
        notifier.ready(context);
      case VisibleHook():
        notifier.visible(context);
      case HiddenHook():
        notifier.hidden();
    }
  } on Object catch (error, stack) {
    reportLifecycleError(
      exception: error,
      stack: stack,
      context: 'while calling ${hook.describe()} of ${notifier.runtimeType}',
    );
  }
}
