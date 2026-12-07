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

/// The kinds of the events that provider, in `package:fiber_app`, posts to DevTools, with
/// the same names as the constants of `ProviderDebug`.
///
/// ```dart
/// ProviderEventKind.parse('provider:rebuild'); // ProviderEventKind.rebuild
/// ProviderEventKind.parse('Flutter.Frame'); // null
/// ```
enum ProviderEventKind {
  /// Posted at each build of a `ProviderBuilder`.
  rebuild('provider:rebuild'),

  /// Posted after a `notifyListeners()` that rebuilt no `ProviderBuilder`.
  uselessNotify('provider:useless_notify');

  /// The name of the kind as the app posts it, such as `provider:rebuild`.
  final String wireName;

  /// The kind posted as [wireName].
  const ProviderEventKind(this.wireName);

  /// The kind posted as [wireName], or null when it is not a `provider` event.
  static ProviderEventKind? parse(String? wireName) {
    for (final kind in values) {
      if (kind.wireName == wireName) return kind;
    }
    return null;
  }
}
