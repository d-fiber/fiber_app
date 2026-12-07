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

import 'package:fiber_app/src/provider/scope/create.dart';
import 'package:flutter/foundation.dart';

/// Where the notifier of a scope comes from: created by the scope, or given
/// by its owner.
@internal
@immutable
sealed class NotifierSource<P> {
  /// Lets the cases be constant.
  const NotifierSource();

  /// The property describing this source in the widget inspector.
  DiagnosticsNode toDiagnosticsNode();
}

/// A notifier created by [create], once, and disposed by the scope.
@internal
final class CreatedNotifier<P> extends NotifierSource<P> {
  /// Creates the notifier.
  final Create<P> create;

  /// Whether [create] waits for the first read instead of the first build.
  final bool isLazy;

  /// A notifier created at the first read when [isLazy], at the first build
  /// otherwise.
  const CreatedNotifier({required this.create, required this.isLazy});

  @override
  DiagnosticsNode toDiagnosticsNode() => FlagProperty(
    'create',
    value: true,
    ifTrue: isLazy ? 'created on first read' : 'created on first build',
  );
}

/// An existing notifier, never disposed by the scope: its owner does it.
@internal
final class GivenNotifier<P> extends NotifierSource<P> {
  /// The exposed notifier.
  final P value;

  /// The given [value].
  const GivenNotifier(this.value);

  @override
  DiagnosticsNode toDiagnosticsNode() => DiagnosticsProperty<P>('value', value);
}
