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

import 'package:fiber_analytika/analytika.dart';
import 'package:fiber_provider/provider.dart';

/// Gives every `ProviderNotifier` of a Fiber app the analytics, with nothing
/// to declare, as a service has them.
///
/// The logs need nothing either: a ViewModel writes `logan.info(...)` as a
/// service does.
///
/// ```dart
/// final class CartViewModel extends ProviderNotifier<CartState> {
///   CartViewModel() : super(CartState());
///
///   void pay() {
///     logan.info(message: 'Cart paid.', tag: AppTags.payment);
///     analytika.track(const CartPaid(items: 3));
///   }
/// }
/// ```
extension ProviderNotifierWritersExtension on ProviderNotifier<Object?> {
  /// Records the events of this ViewModel to the analytics of the app: the
  /// custom events, the errors shown and the retries.
  ///
  /// Nothing is recorded while the user has not granted the consent.
  AnalytikaWriter get analytika => const AnalytikaWriter();
}
