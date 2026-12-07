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

import 'package:fiber_app/src/provider/propagation/lookup/notifier_lookup.dart';
import 'package:fiber_app/src/provider/propagation/scope/notifier_scope_element.dart';
import 'package:flutter/widgets.dart';

/// Reads a notifier exposed above a [BuildContext], without listening to it.
extension ProviderReadExtension on BuildContext {
  /// The nearest notifier [T] exposed by a `Provider`, a
  /// `ProviderStateNotifier` or a `ProviderMultiN` above this context.
  ///
  /// Use it where you need the notifier but not to show its state: a
  /// callback, `initState`, or the `create` of a notifier that depends on
  /// another one.
  ///
  /// ```dart
  /// onPressed: () => context.read<CartVM>().buy(),
  /// create: (context) => CartVM(context.read<AuthVM>()),
  /// ```
  ///
  /// Not allowed while this context builds, since the widget would not
  /// rebuild when the notifier changes: build with `ProviderBuilder`
  /// instead. A `create` may read during a build.
  ///
  /// Throws a [FlutterError] naming the likely cause when no notifier of [T]
  /// is found. The lookup is by exact type: write the type of the notifier,
  /// not a supertype.
  T read<T extends ChangeNotifier>() {
    assert(
      debugIsCreatingNotifier || !_debugIsBuilding(this),
      'context.read<$T>() was called while $widget was building. '
      'context.read does not rebuild the widget when the $T is replaced, '
      'so the widget could show a stale value. Use the Provider given to '
      'the builder of Provider or ProviderBuilder<$T>, or call '
      'context.read<$T>() in a callback (onPressed...) or in initState.',
    );
    return findNotifier<T>(this);
  }
}

/// Whether [context] is building: its `build`, or the builder of a
/// `LayoutBuilder`.
bool _debugIsBuilding(BuildContext context) {
  if (context is! Element) return false;
  if (context.debugDoingBuild) return true;
  return context.widget is ConstrainedLayoutBuilder &&
      (context.owner?.debugBuilding ?? false);
}
