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

import 'package:fiber_app/src/navigator/runtime/locations/route_folder.dart';
import 'package:fiber_app/src/navigator/runtime/matching/route_pattern.dart';
import 'package:flutter/foundation.dart';

/// A screen of the stack, or the location a navigation goes to: its URL,
/// its view, its pattern, its parameters.
///
/// The `AppRouter` gives each route it shows its state as
/// `RouteSettings.arguments`, so that a `NavigatorObserver`, such as the
/// one of the analytics or of the logs, reads the pattern and the
/// parameters of a screen from the route alone:
///
/// ```dart
/// final state = route.settings.arguments;
/// if (state is RouteState) {
///   print(state.pattern?.path); // /store/:storeId
/// }
/// ```
@immutable
final class RouteState {
  /// The full location: path and query.
  final Uri uri;

  /// The parameters of the path (`storeId` in `/store/:storeId`),
  /// decoded.
  final Map<String, String> pathParameters;

  /// The class of the screen, `null` when no view matches the location.
  final Type? view;

  /// The pattern of the route that matched, such as `/store/:storeId`,
  /// `null` when no route matches the location.
  final RoutePattern? pattern;

  /// The state of [uri], whose path gave [pathParameters], showing [view].
  const RouteState({
    required this.uri,
    required this.pathParameters,
    this.view,
    this.pattern,
  });

  /// The location as text: `/store/42?tab=2`.
  String get location => '$uri';

  /// The path parameter [name], empty when the path has none.
  String path(String name) => pathParameters[name] ?? '';

  /// The query parameter [name] (`tab` in `?tab=2`), `null` when absent or
  /// when its escapes are broken (`%E0`, which is not UTF-8). When the key
  /// is repeated, the last value wins.
  String? query(String name) {
    try {
      return uri.queryParameters[name];
    } on FormatException {
      return _tolerantQuery[name];
    }
  }

  /// The query parameters of [uri] whose escapes are sound, the others left
  /// out, without a parameter of empty name. When a key is repeated, the
  /// last value wins, as for [query].
  ///
  /// ```dart
  /// // /store/42?tab=2&q=%E0
  /// state.queryParameters; // {tab: 2}
  /// ```
  Map<String, String> get queryParameters {
    try {
      return uri.queryParameters;
    } on FormatException {
      return {
        for (final MapEntry(:key, :value) in _tolerantQuery.entries)
          if (key.isNotEmpty) key: value,
      };
    }
  }

  /// The query parameters whose escapes are sound, the others left out.
  Map<String, String> get _tolerantQuery => {
    for (final pair in uri.query.split('&'))
      if (_decodedPair(pair) case final decoded?) decoded.key: decoded.value,
  };

  /// The key and value of [pair] (`tab=2`), `null` when either has a broken
  /// escape.
  static MapEntry<String, String>? _decodedPair(String pair) {
    final equals = pair.indexOf('=');
    final key = equals < 0 ? pair : pair.substring(0, equals);
    final value = equals < 0 ? '' : pair.substring(equals + 1);
    try {
      return MapEntry(
        Uri.decodeQueryComponent(key),
        Uri.decodeQueryComponent(value),
      );
    } on FormatException {
      return null;
    }
  }

  /// Whether this screen is a [V]: `state.isOn<SignUpView>()`.
  bool isOn<V>() => view == V;

  /// Whether this location is [folder] or under it:
  /// `state.isIn(AppLocations.auth)` for every screen of `lib/auth/`.
  bool isIn(RouteFolder folder) =>
      uri.path == folder.path || uri.path.startsWith('${folder.path}/');

  @override
  String toString() => 'RouteState($uri${view == null ? '' : ', $view'})';
}
