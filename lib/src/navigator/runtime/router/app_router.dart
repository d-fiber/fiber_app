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

import 'dart:async';

import 'package:fiber_app/src/navigator/runtime/locations/route_folder.dart';
import 'package:fiber_app/src/navigator/runtime/locations/route_state.dart';
import 'package:fiber_app/src/navigator/runtime/matching/route_matcher.dart';
import 'package:fiber_app/src/navigator/runtime/navigation/navigation_intent.dart';
import 'package:fiber_app/src/navigator/runtime/navigation/resolution/route_redirector.dart';
import 'package:fiber_app/src/navigator/runtime/navigation/resolution/route_resolver.dart';
import 'package:fiber_app/src/navigator/runtime/navigation/stack/route_stack.dart';
import 'package:fiber_app/src/navigator/runtime/pages/entry_page.dart';
import 'package:fiber_app/src/navigator/runtime/platform/app_route_information_provider.dart';
import 'package:fiber_app/src/navigator/runtime/platform/app_route_parser.dart';
import 'package:fiber_app/src/navigator/runtime/platform/app_router_delegate.dart';
import 'package:fiber_app/src/navigator/runtime/router/app_router_error.dart';
import 'package:fiber_app/src/navigator/runtime/router/navigator_observer_registry.dart';
import 'package:fiber_app/src/navigator/runtime/routes/view_route.dart';
import 'package:fiber_app/src/navigator/runtime/transitions/navigator_transition.dart';
import 'package:fiber_observable/observable.dart';
import 'package:flutter/widgets.dart';

/// The router of the app: a stack of screens, opened by location.
///
/// Every screen has a URL, so a deep link, a page reload on the web, the
/// back and forward buttons of the browser and the Android back button
/// all open the right screen. Create it once with the generated `router`
/// function, give it to `MaterialApp.router`, and navigate with the typed
/// methods of `context.navigator`:
///
/// ```dart
/// final appRouter = router(
///   observers: [ProviderRouteObserver()],
///   refresh: session.isConnected,
///   redirect: (state) =>
///       session.isConnected.value || state.isIn(AppLocations.auth)
///       ? null
///       : AppLocations.auth.welcome(),
/// );
///
/// runApp(MaterialApp.router(routerConfig: appRouter));
///
/// context.navigator.shop.product(id: const ProductId('42'));
/// ```
///
/// Away from the widgets, in a provider or a service, call [push], [go]
/// or [pop] on the router itself with a location of `AppLocations`.
///
/// Where the user is comes as observables: read `value` for now, and
/// listen to `stream` to follow the changes. Each stream starts with the
/// value now, then hears only about real changes, once per burst of
/// changes (a `reset` that closes five screens is one change), and ends
/// when the router is disposed:
///
/// ```dart
/// appRouter.current.value?.isOn<CartView>();
/// appRouter.current.stream.listen((screen) => print(screen?.location));
/// appRouter.isIn(AppLocations.shop).stream.listen(showShopBadge);
/// ```
final class AppRouter implements RouterConfig<RouteStack> {
  /// The observers every router gives its [Navigator], before its own
  /// `observers`: each router creates its own instances from the
  /// factories.
  ///
  /// A router reads them each time it builds its [Navigator], not when it
  /// is created, so a router created in `main` gets the observers a
  /// startup adds afterwards, as long as it adds them before the app
  /// shows:
  ///
  /// ```dart
  /// final appRouter = router();
  /// AppRouter.defaultObservers.add(AnalytikaNavigatorObserver.new);
  /// runApp(MaterialApp.router(routerConfig: appRouter));
  /// ```
  static final NavigatorObserverRegistry defaultObservers =
      NavigatorObserverRegistry();

  /// The animation of the screens that set none.
  final NavigatorTransition transition;

  /// The screen on top, `null` before the first one.
  ///
  /// Each screen of the stack is its own entry: pushing `/item/2` on top of
  /// `/item/2` changes it, although the location stays the same, while
  /// the browser back button that brings back a screen still open keeps
  /// it. Compare two screens with `identical`, or by their `location`
  /// when only the URL matters.
  ///
  /// ```dart
  /// appRouter.current.stream.listen((screen) => log(screen?.location));
  /// ```
  late final Observable<RouteState?> current = _follow<RouteState?>(
    read: () => _stack.top?.state,
    same: identical,
  );

  /// The screen under the current one, `null` when there is none: where
  /// the user comes from. It changes like [current], one entry at a time.
  late final Observable<RouteState?> previous = _follow<RouteState?>(
    read: () => _stack.below?.state,
    same: identical,
  );

  /// Every screen of the stack, the bottom one first, as a list that
  /// cannot be changed.
  ///
  /// It changes when a screen opens, closes or is replaced, even by
  /// another one at the same location:
  ///
  /// ```dart
  /// appRouter.stack.stream.listen((screens) => print(screens.length));
  /// ```
  late final Observable<List<RouteState>> stack = _follow<List<RouteState>>(
    read: () =>
        List.unmodifiable([for (final entry in _stack.entries) entry.state]),
    same: _sameScreens,
  );

  /// The location of the screen on top, `null` before the first one.
  ///
  /// Unlike [current], it changes only when the URL does: a second
  /// `/item/2` pushed on the first keeps it.
  late final Observable<Uri?> location = _follow<Uri?>(
    read: () => _stack.top?.uri,
  );

  /// Whether [pop] has something to close: a screen under the current one,
  /// or a dialog or a sheet above it.
  ///
  /// ```dart
  /// if (appRouter.canPop.value) appRouter.pop();
  /// ```
  late final Observable<bool> canPop = _follow<bool>(
    read: () => _stack.entries.length > 1 || (_navigator?.canPop() ?? false),
  );

  /// Whether a single screen is open, so that the back button leaves the
  /// app. A dialog shown above it does not count: see [canPop].
  late final Observable<bool> isRoot = _follow<bool>(
    read: () => _stack.entries.length == 1,
  );

  /// The number of screens in the stack, dialogs not counted.
  late final Observable<int> depth = _follow<int>(
    read: () => _stack.entries.length,
  );

  final StreamController<void> _changes = StreamController<void>.broadcast(
    sync: true,
  );
  final Map<Type, Observable<bool>> _isOn = {};
  final Map<Type, Observable<bool>> _contains = {};
  final Map<String, Observable<bool>> _isIn = {};
  StreamSubscription<Object?>? _refresh;
  bool _isDisposed = false;
  late final RouteRedirector _redirector;
  late final AppRouteInformationProvider _provider;
  late final AppRouterDelegate _delegate;
  late final AppRouteParser _parser;
  @override
  final BackButtonDispatcher backButtonDispatcher = RootBackButtonDispatcher();

  /// A router of [routes], starting on [initialLocation] unless the
  /// platform opens another location.
  ///
  /// [observers] watch its [Navigator], after a new observer from each
  /// factory of [defaultObservers], read when the navigator builds. [transition] animates the screens
  /// that set none. [redirect] runs before each navigation, and again each
  /// time [refresh] changes (a sign in, a sign out): the first value of its
  /// stream, the value now, is skipped. [notFound] builds the screen of a
  /// location no route matches.
  AppRouter({
    required List<ViewRoute> routes,
    String initialLocation = '/',
    List<NavigatorObserver> observers = const [],
    RouteViewBuilder? notFound,
    this.transition = NavigatorTransition.system,
    RouteRedirect? redirect,
    Observable<Object?>? refresh,
  }) {
    final matcher = RouteMatcher(routes);
    _redirector = RouteRedirector(matcher: matcher, redirect: redirect);
    final opened = WidgetsFlutterBinding.ensureInitialized()
        .platformDispatcher
        .defaultRouteName;
    _provider = AppRouteInformationProvider(
      Uri.parse(opened == '/' ? initialLocation : opened),
    );
    _delegate = AppRouterDelegate(
      scope: (navigator) => _AppRouterScope(router: this, child: navigator),
      defaults: defaultObservers,
      observers: [...observers, _RouteChangesObserver(_announceChange)],
    )..addListener(_announceChange);
    _parser = AppRouteParser(
      resolver: RouteResolver(
        matcher: matcher,
        transition: transition,
        notFound: notFound,
      ),
      redirector: _redirector,
      current: () => _delegate.currentConfiguration,
    );
    _refresh = refresh?.stream.skip(1).listen((_) => _redirectAgain());
  }

  /// The router above [context].
  ///
  /// Throws a [MissingAppRouterError] when the app was not built with
  /// `MaterialApp.router` (or `WidgetsApp.router`) and this router.
  static AppRouter of(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<_AppRouterScope>();
    if (scope == null) {
      throw MissingAppRouterError();
    }
    return scope.router;
  }

  @override
  RouteInformationProvider get routeInformationProvider => _provider;

  @override
  RouteInformationParser<RouteStack> get routeInformationParser => _parser;

  @override
  RouterDelegate<RouteStack> get routerDelegate => _delegate;

  RouteStack get _stack => _delegate.currentConfiguration;

  NavigatorState? get _navigator => _delegate.navigatorKey.currentState;

  /// Whether a listener still follows one of the observables of this
  /// router, for the tests that check that a cancelled listener lets go.
  @visibleForTesting
  bool get hasObservers => _changes.hasListener;

  /// Whether the screen on top is a [V].
  ///
  /// The same observable comes back for the same [V], so calling it in a
  /// `build` costs nothing:
  ///
  /// ```dart
  /// final onCart = appRouter.isOn<CartView>().value;
  /// ```
  Observable<bool> isOn<V>() => _isOn.putIfAbsent(
    V,
    () => _follow<bool>(read: () => _stack.top?.state.view == V),
  );

  /// Whether a [V] is somewhere in the stack, one observable per [V] like
  /// [isOn].
  Observable<bool> contains<V>() => _contains.putIfAbsent(
    V,
    () => _follow<bool>(
      read: () => _stack.entries.any((entry) => entry.state.view == V),
    ),
  );

  /// Whether the screen on top is [folder] or under it, one observable per
  /// folder like [isOn]:
  ///
  /// ```dart
  /// appRouter.isIn(AppLocations.shop).stream.listen(showCartButton);
  /// ```
  Observable<bool> isIn(RouteFolder folder) => _isIn.putIfAbsent(
    folder.path,
    () => _follow<bool>(read: () => _stack.top?.state.isIn(folder) ?? false),
  );

  /// Opens [location] on top of the current screen, and completes with
  /// the result it is closed with ([pop]), `null` when closed otherwise.
  /// [transition] wins over the animation of the screen.
  Future<T?> push<T extends Object?>({
    required String location,
    NavigatorTransition? transition,
  }) => _navigateAwaiting<T>(
    location: location,
    intent: PushIntent(base: _stack, transition: transition),
  );

  /// Opens [location] in place of the current screen, like [push].
  Future<T?> replace<T extends Object?>({
    required String location,
    NavigatorTransition? transition,
  }) => _navigateAwaiting<T>(
    location: location,
    intent: ReplaceIntent(base: _stack, transition: transition),
  );

  /// Opens [location] alone: every other screen is closed.
  void go({required String location, NavigatorTransition? transition}) {
    _checkNotDisposed();
    _provider.navigate(uri: Uri.parse(location), intent: GoIntent(transition));
  }

  /// Closes the current screen, giving [result] to the [push] that opened
  /// it. A dialog or a sheet shown above the screens closes first.
  ///
  /// Does nothing on the first screen: the app keeps at least one. A
  /// screen pushed in the same frame, not shown yet, is the one closed.
  void pop<T extends Object?>([T? result]) {
    _checkNotDisposed();
    final navigator = _navigator;
    if (navigator != null && _hasRouteAboveScreens(navigator)) {
      navigator.pop(result);
      return;
    }
    _delegate.removeTop(result);
  }

  /// Closes the screens on top of the last [V] of the stack, and any dialog
  /// above them. Closes every screen but the first when the stack has no
  /// [V].
  void popUntil<V>() {
    _closeRoutesAboveScreens();
    final index = _stack.entries.lastIndexWhere(
      (entry) => entry.state.view == V,
    );
    _delegate.keep(index + 1);
  }

  /// Closes every screen but the first, and any dialog above them.
  void popToRoot() {
    _closeRoutesAboveScreens();
    _delegate.keep(1);
  }

  /// Stops the router: the streams of its observables end, `refresh` is no
  /// longer followed, and a navigation throws a [DisposedAppRouterError].
  void dispose() {
    _isDisposed = true;
    unawaited(_refresh?.cancel());
    unawaited(_changes.close());
    _delegate
      ..removeListener(_announceChange)
      ..dispose();
    _provider.dispose();
  }

  /// An observable of what [read] gives, read again once after each burst
  /// of changes of the stack, and heard only when [same] (`==` by default)
  /// tells it changed.
  Observable<T> _follow<T>({
    required T Function() read,
    ObservableEquality<T>? same,
  }) => ComputedObservable<T>(
    read: read,
    changes: () => _changes.stream,
    same: same,
  );

  /// Tells the observables that the stack, or a dialog above it, may have
  /// changed.
  void _announceChange() {
    if (_changes.isClosed) return;
    _changes.add(null);
  }

  /// Opens [location] as [intent] asks, and completes with the result of
  /// its screen.
  Future<T?> _navigateAwaiting<T extends Object?>({
    required String location,
    required AwaitedIntent intent,
  }) {
    _checkNotDisposed();
    _provider.navigate(uri: Uri.parse(location), intent: intent);
    return intent.result<T>();
  }

  /// Throws a [DisposedAppRouterError] once [dispose] was called.
  void _checkNotDisposed() {
    if (_isDisposed) {
      throw DisposedAppRouterError();
    }
  }

  /// Whether a route that is not a screen of the stack, such as a dialog,
  /// is on top of [navigator].
  static bool _hasRouteAboveScreens(NavigatorState navigator) {
    Route<Object?>? top;
    navigator.popUntil((route) {
      top = route;
      return true;
    });
    return top != null && top?.settings is! EntryPage;
  }

  /// Whether [previous] and [next] hold the same entries, in the same
  /// order. Each entry has a state of its own, so comparing the states by
  /// identity tells two screens at the same location apart.
  static bool _sameScreens(List<RouteState> previous, List<RouteState> next) {
    if (previous.length != next.length) return false;
    for (var index = 0; index < previous.length; index++) {
      if (!identical(previous[index], next[index])) return false;
    }
    return true;
  }

  /// Closes the dialogs and sheets shown above the screens.
  void _closeRoutesAboveScreens() {
    _checkNotDisposed();
    _navigator?.popUntil((route) => route.settings is EntryPage);
  }

  /// Runs the redirect again on the current screen, when `refresh`
  /// changes.
  void _redirectAgain() {
    if (_isDisposed) return;
    if (current.value case final state?
        when _redirector.targetOf(state.uri) != null) {
      go(location: '${state.uri}');
    }
  }
}

/// Makes the router reachable from the screens, for [AppRouter.of].
final class _AppRouterScope extends InheritedWidget {
  /// The router of the screens below.
  final AppRouter router;

  /// Gives [router] to the screens of [child].
  const _AppRouterScope({required this.router, required super.child});

  @override
  bool updateShouldNotify(_AppRouterScope oldWidget) =>
      router != oldWidget.router;
}

/// Tells the router about the routes that are not screens of the stack,
/// such as a dialog, which change [AppRouter.canPop].
final class _RouteChangesObserver extends NavigatorObserver {
  final VoidCallback _onChange;

  _RouteChangesObserver(this._onChange);

  @override
  void didPush(Route<Object?> route, Route<Object?>? previousRoute) =>
      _onChange();

  @override
  void didPop(Route<Object?> route, Route<Object?>? previousRoute) =>
      _onChange();

  @override
  void didRemove(Route<Object?> route, Route<Object?>? previousRoute) =>
      _onChange();

  @override
  void didReplace({Route<Object?>? newRoute, Route<Object?>? oldRoute}) =>
      _onChange();
}
