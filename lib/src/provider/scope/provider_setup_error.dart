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

/// A mistake in how the app sets up a `Provider`, a `ProviderStateNotifier`
/// or a `ProviderMultiN`, thrown when the widget builds or the notifier is
/// created.
///
/// Each case names the type involved and says how to fix the setup.
/// Catching it does not help: the app has to change. It is a [StateError],
/// so `throwsStateError` matches it in a test.
sealed class ProviderSetupError extends StateError {
  /// Lets the cases give their [message].
  ProviderSetupError(super.message);
}

/// A `ProviderStateNotifier` built with neither a child nor a builder: it has
/// nothing to show below the notifier.
final class ProviderMissingContentError extends ProviderSetupError {
  /// The type argument of the `ProviderStateNotifier`.
  final Type notifierType;

  /// The error of a `ProviderStateNotifier` of [notifierType] without content.
  ProviderMissingContentError(this.notifierType)
    : super(
        'ProviderStateNotifier<$notifierType> must specify a child or a '
        'builder.',
      );
}

/// A `create` function that reads, from its own context, the type it is
/// creating: it would find the notifier being created.
final class ProviderSelfReadError extends ProviderSetupError {
  /// The type created by the `create` function.
  final Type notifierType;

  /// The error of the `create` of a `Provider` of [notifierType] reading its own
  /// type.
  ProviderSelfReadError(this.notifierType)
    : super(
        'The create function of Provider<$notifierType> read a $notifierType '
        'from its own context: it found the $notifierType being created. '
        'Read the $notifierType it depends on from an ancestor scope of '
        'another type, or pass it to the constructor.',
      );
}
