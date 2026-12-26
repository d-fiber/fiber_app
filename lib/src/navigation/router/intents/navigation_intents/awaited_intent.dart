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

/// A navigation whose caller waits for the result of the screen, on top
/// of the stack it started from ([base]).
@internal
sealed class AwaitedIntent extends NavigationIntent {
  /// The stack when the navigation was asked.
  final RouteStack base;
  final Completer<Object?> _completer = Completer<Object?>();

  /// Opens the location from the stack [base].
  AwaitedIntent({required this.base, NavigatorTransition? transition}) : super(transition);

  @override
  Completer<Object?> get completer => _completer;

  /// The result of the screen, `null` when closed without one.
  Future<T?> result<T extends Object?>() => _completer.future.then((result) => result is T ? result : null);

  @override
  void cancel() {
    if (!_completer.isCompleted) {
      _completer.complete();
    }
  }
}
