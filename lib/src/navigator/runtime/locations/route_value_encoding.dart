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

/// The values of the parameters of a view written as URL text, for the
/// code the builder generates.
///
/// A URL carries text, numbers, booleans, dates (ISO 8601), lengths of time
/// (microseconds), URIs and enums (by name). The functions of
/// `route_value_parsing.dart` read them back.
library;

import 'package:fiber_app/src/navigator/runtime/router/app_router_error.dart';

/// [value] as URL text: its name for an enum, ISO 8601 for a date, its
/// microseconds for a `Duration`, `null` for `null`.
String? encodeRouteValue(Object? value) => switch (value) {
  null => null,
  final Enum value => value.name,
  final DateTime value => value.toIso8601String(),
  final Duration value => '${value.inMicroseconds}',
  _ => '$value',
};

/// [value] as one segment of a path, escaped: `routeSegment('a b')` is
/// `a%20b`.
///
/// Throws an [UnwritablePathValueError] when the text of [value] is empty,
/// `.` or `..`: a URL drops such a segment, so the location would open
/// another screen.
String routeSegment(Object value) {
  final text = encodeRouteValue(value) ?? '';
  if (text.isEmpty || text == '.' || text == '..') {
    throw UnwritablePathValueError(text);
  }
  return Uri.encodeComponent(text);
}

/// The location of [path] with the [query] parameters that are not
/// `null`: `routeLocation(path: '/shop', query: {'tab': '2', 'q': null})` is `/shop?tab=2`.
String routeLocation({
  required String path,
  required Map<String, String?> query,
}) {
  final present = {
    for (final MapEntry(:key, :value) in query.entries)
      if (value != null) key: value,
  };
  return Uri(
    path: path,
    queryParameters: present.isEmpty ? null : present,
  ).toString();
}
