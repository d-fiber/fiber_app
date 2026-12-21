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

import 'package:fiber_app/src/state/scope/provider_state_notifier.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// One notifier of a `ProviderMultiN`: how it is created, and the scope
/// that owns it.
///
/// ```dart
/// final slot = ProviderMultiSlot<CartVM>((_) => CartVM());
/// slot.wrap(child); // a ProviderStateNotifier<CartVM> around child
/// ```
@internal
final class ProviderMultiSlot<P extends ChangeNotifier> {
  /// Creates the notifier, once, when the scope first builds, from the
  /// context of the scope, below the notifiers created before it.
  final P Function(BuildContext context) create;

  /// The slot of the notifier that [create] makes, once.
  const ProviderMultiSlot(this.create);

  /// The type the notifier is read with, `context.read<P>()`.
  Type get type => P;

  /// The scope that creates the notifier, owns it and exposes it to
  /// [child].
  Widget wrap(Widget child) => ProviderStateNotifier<P>(create: create, child: child);
}
