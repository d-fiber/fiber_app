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

part of '../navigation_intent.dart';

/// A stack saved in the browser history (back and forward): the screens
/// still open at the same place are kept alive, the others are built
/// again.
@internal
final class RestoreIntent extends NavigationIntent {
  /// The locations of the saved stack, bottom first.
  final List<String> locations;

  /// Rebuilds the stack of [locations].
  const RestoreIntent(this.locations);

  @override
  RouteStack stackFor({required Uri uri, required RouteResolver resolver, required RouteStack current}) {
    final entries = <RouteEntry>[];
    var isStillOpen = true;
    for (var index = 0; index < locations.length; index++) {
      final location = locations[index];
      isStillOpen = isStillOpen && index < current.entries.length && '${current.entries[index].uri}' == location;
      entries.add(isStillOpen ? current.entries[index] : _resolve(uri: Uri.parse(location), resolver: resolver));
    }
    return RouteStack(entries);
  }
}
