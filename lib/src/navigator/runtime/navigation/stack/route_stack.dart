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

import 'package:fiber_app/src/navigator/runtime/navigation/stack/route_entry.dart';
import 'package:flutter/foundation.dart';

/// The screens of the router, the first one at the bottom.
@immutable
final class RouteStack {
  /// No screen, before the first location is read.
  static const RouteStack empty = RouteStack([]);

  /// The screens, bottom first.
  final List<RouteEntry> entries;

  /// The key of the locations in the state [toJson] saves.
  static const String _locationsKey = 'locations';

  /// A stack of [entries], never empty once the router runs.
  const RouteStack(this.entries);

  /// The screen on top, `null` for an empty stack.
  RouteEntry? get top => entries.lastOrNull;

  /// The screen under the top one, `null` when there is none.
  RouteEntry? get below =>
      entries.length < 2 ? null : entries[entries.length - 2];

  /// This stack with [entry] on top.
  RouteStack pushed(RouteEntry entry) => RouteStack([...entries, entry]);

  /// This stack with [entry] in place of the top one.
  RouteStack replacedTop(RouteEntry entry) =>
      RouteStack([...entries.take(entries.length - 1), entry]);

  /// This stack without [entry].
  RouteStack without(RouteEntry entry) => RouteStack([
    for (final other in entries)
      if (other != entry) other,
  ]);

  /// The locations of the stack, saved in the browser history so that back
  /// and forward rebuild the same stack ([locationsSavedIn]).
  Map<String, Object?> toJson() => {
    _locationsKey: [for (final entry in entries) '${entry.uri}'],
  };

  /// The locations a stack saved in [historyState] with [toJson], bottom
  /// first, `null` when [historyState] holds no saved stack, or an empty
  /// one.
  static List<String>? locationsSavedIn(Object? historyState) =>
      switch (historyState) {
        {_locationsKey: final List<Object?> locations}
            when locations.isNotEmpty =>
          [for (final location in locations) '$location'],
        _ => null,
      };

  @override
  String toString() => 'RouteStack(${entries.map((entry) => entry.uri)})';
}
