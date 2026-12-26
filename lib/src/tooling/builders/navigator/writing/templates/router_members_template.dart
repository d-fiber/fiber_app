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

/// The members `AppNavigator` holds for the router, besides the views and
/// the folders of the root: the modes of the next navigation, where the
/// user is, and closing screens.
///
/// A view or a folder at the root cannot take their names
/// ([routerMemberNames]).
const String routerMembersTemplate = '''
  /// The next screen opens in place of the current one:
  /// `context.navigator.replace.auth.signIn()`.
  AppNavigator get replace => AppNavigator._(_nav.withMode(RouteMode.replace));

  /// The next screen opens alone, every other one closed:
  /// `context.navigator.reset.app()`.
  AppNavigator get reset => AppNavigator._(_nav.withMode(RouteMode.reset));

  /// The next screen comes in with [transition], whatever its
  /// `@NavigatorView` says:
  /// `context.navigator.transition(NavigatorTransition.fade).search()`.
  AppNavigator transition(NavigatorTransition transition) =>
      AppNavigator._(_nav.withTransition(transition));

  /// The screen on top: `.value` now, `.stream` for each new screen.
  Observable<RouteState?> get current => _nav.router.current;

  /// The screen under the current one: where the user comes from.
  Observable<RouteState?> get previous => _nav.router.previous;

  /// Every screen of the stack, the bottom one first.
  Observable<List<RouteState>> get stack => _nav.router.stack;

  /// The number of screens in the stack.
  Observable<int> get depth => _nav.router.depth;

  /// Whether a single screen is open.
  Observable<bool> get isRoot => _nav.router.isRoot;

  /// Whether [pop] has a screen, or a dialog, to close.
  Observable<bool> get isPoppable => _nav.router.isPoppable;

  /// Whether the screen on top is a [V]:
  /// `context.navigator.isOn<CartView>().value`.
  Observable<bool> isOn<V>() => _nav.router.isOn<V>();

  /// Whether a [V] is somewhere in the stack.
  Observable<bool> contains<V>() => _nav.router.contains<V>();

  /// Whether the screen on top is in [folder]:
  /// `context.navigator.isIn(AppLocations.shop).value`.
  Observable<bool> isIn(RouteFolder folder) => _nav.router.isIn(folder);

  /// Closes the screens on top of the last [V].
  void popUntil<V>() => _nav.router.popUntil<V>();

  /// Closes every screen but the first.
  void popToRoot() => _nav.router.popToRoot();

  /// Closes the current screen, giving [result] to the method that opened
  /// it.
  void pop<T extends Object?>([T? result]) => _nav.router.pop(result);
''';

/// The names of the members of [routerMembersTemplate].
const List<String> routerMemberNames = [
  'replace',
  'reset',
  'transition',
  'current',
  'previous',
  'stack',
  'depth',
  'isRoot',
  'isOn',
  'contains',
  'isIn',
  'popUntil',
  'popToRoot',
  'pop',
  'isPoppable',
];
