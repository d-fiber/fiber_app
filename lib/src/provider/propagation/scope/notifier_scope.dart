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

import 'package:fiber_app/src/provider/propagation/scope/notifier_scope_element.dart';
import 'package:fiber_app/src/provider/propagation/scope/notifier_source.dart';
import 'package:fiber_app/src/provider/propagation/scope/notifier_source_holder.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Exposes the notifier of a `ProviderStateNotifier` to the widgets below,
/// found by its exact type.
///
/// Its dependents are only told when the notifier is replaced by another
/// instance; a `notifyListeners()` never goes through this widget.
@internal
final class NotifierScope<P extends ChangeNotifier> extends InheritedWidget
    implements NotifierSourceHolder<P> {
  @override
  final NotifierSource<P> source;

  /// A scope exposing the notifier of [source].
  const NotifierScope({super.key, required this.source, required super.child});

  /// Whether this scope exposes a notifier of type [T] or of a subtype, for
  /// the error of a failed lookup.
  bool debugExposesSubtypeOf<T>() => <P>[] is List<T>;

  /// Whether this scope exposes a notifier of a supertype of [T], for the
  /// error of a failed lookup.
  bool debugExposesSupertypeOf<T>() => <T>[] is List<P>;

  /// The type of the exposed notifier, for the error of a failed lookup.
  Type get debugNotifierType => P;

  @override
  bool updateShouldNotify(NotifierScope<P> oldWidget) => false;

  @override
  NotifierScopeElement<P> createElement() => NotifierScopeElement<P>(this);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(source.toDiagnosticsNode());
  }
}
