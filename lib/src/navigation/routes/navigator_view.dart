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

import 'package:fiber_app/src/navigation/transitions/navigator_transition.dart';

/// Marks a widget as a screen of the app: the builder of `navigator`
/// turns it into a route and a typed method on `context.navigator`.
///
/// The parameters of its unnamed constructor become the parameters of the
/// method, and each one goes in the URL: in the path when it is required
/// and not nullable, in the query otherwise. So a parameter is a `String`,
/// `int`, `double`, `num`, `bool`, `DateTime`, `Duration`, `Uri` or enum,
/// or an extension type over one of them (`extension type StoreId(String
/// value)`). The build stops on any other type (an object, a list, a
/// callback): pass the id of the object instead, and load it in the
/// screen, through its ViewModel or a service.
///
/// A generated method with one parameter takes it positionally
/// (`context.navigator.store.map(storeId)`), with two or more by name.
///
/// The folder of the file gives its place in `context.navigator` and the
/// start of its path. A view named like its folder is the main view of
/// that folder: `lib/store/store_view.dart` with `name: 'store'` opens
/// with `context.navigator.store(...)` at `/store`, the other views of the
/// folder with `context.navigator.store.map(...)` at `/store/map`.
///
/// ```dart
/// // lib/store/store_view.dart
/// @NavigatorView(name: 'store')
/// final class StoreView extends StatelessWidget {
///   const StoreView({super.key, required this.storeId, this.tab});
///
///   final StoreId storeId;  // path: /store/:storeId
///   final int? tab;         // query: ?tab=2
///   ...
/// }
///
/// context.navigator.store(storeId: StoreId('42'), tab: 2);
/// ```
final class NavigatorView {
  /// The name of this screen, in snake_case: lowercase letters and digits,
  /// in words joined by one underscore, starting with a letter, like the
  /// name of a job. The method that opens it is the same name in
  /// lowerCamelCase, and its segment of the path the same name in
  /// kebab-case: `cart_review` opens with `context.navigator.cartReview()`
  /// at `/cart-review`. The build stops on any other name, and
  /// `dart run fiber_app:fix` rewrites a name written in camelCase.
  final String name;

  /// Whether the app starts on this screen when its URL says nothing else.
  /// One view at most.
  final bool isInitial;

  /// How the screen comes in and goes out: [NavigatorTransition.system],
  /// [NavigatorTransition.fade], [NavigatorTransition.none],
  /// [NavigatorTransition.material], [NavigatorTransition.cupertino], or
  /// [NavigatorTransition.custom] with a top-level or static `builder`.
  /// The one of the router when `null`.
  final NavigatorTransition? transition;

  /// Whether the back swipe of iOS closes this screen. `false` for a screen
  /// the user must not leave by a gesture (a sign in, a payment).
  final bool isGesturePopAllowed;

  /// A screen called [name] in `context.navigator`.
  const NavigatorView({required this.name, this.isInitial = false, this.transition, this.isGesturePopAllowed = true});
}
