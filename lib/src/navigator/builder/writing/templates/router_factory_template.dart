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

/// The `router` function and the `context.navigator` extension, the same
/// in every app.
const String routerFactoryTemplate = '''
/// A router of every generated route, starting on [appInitialLocation].
///
/// [redirect] runs before each navigation, and again each time [refresh]
/// changes, such as `session.isConnected`: return
/// `AppLocations.auth.welcome()` to send the user there, `null` to let the
/// navigation through.
AppRouter router({
  List<NavigatorObserver> observers = const [],
  NavigatorTransition transition = NavigatorTransition.system,
  RouteRedirect? redirect,
  Observable<Object?>? refresh,
  RouteViewBuilder? notFound,
}) => AppRouter(
  routes: _appRoutes,
  initialLocation: appInitialLocation,
  observers: observers,
  transition: transition,
  redirect: redirect,
  refresh: refresh,
  notFound: notFound,
);

/// The screens of the app, from any widget under the router.
extension AppRouterContextExtension on BuildContext {
  /// Opens a screen (`context.navigator.settings()`), tells where the user
  /// is (`context.navigator.current.value`).
  AppNavigator get navigator =>
      AppNavigator._(RouteNavigation(router: AppRouter.of(this)));
}''';
