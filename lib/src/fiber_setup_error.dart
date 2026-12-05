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

/// A mistake in the way `main` starts the app, which only a change to the
/// code of the app fixes.
///
/// Do not catch it: fix `main` with the lines its message gives. A `switch`
/// over it needs no default:
///
/// ```dart
/// final hint = switch (error) {
///   FiberServicesNotInitializedError() => 'Initialize the services first.',
/// };
/// ```
sealed class FiberSetupError extends Error {
  /// The name of the class of this error, readable in a web release build
  /// too.
  final String name;

  /// What went wrong and the code that fixes it, on several lines.
  final String message;

  /// An error named [name] and explained by [message].
  FiberSetupError({required this.name, required this.message});

  @override
  String toString() => '$name: $message';
}

/// The error that `FiberApp.initialize()` throws when
/// `FiberServices.initialize()` has not completed yet.
///
/// The app needs what the services start, so `main` awaits
/// `FiberServices.initialize()` first.
final class FiberServicesNotInitializedError extends FiberSetupError {
  /// The error of an app whose side starts before its services.
  FiberServicesNotInitializedError()
    : super(
        name: 'FiberServicesNotInitializedError',
        message:
            'FiberApp.initialize() runs after the services: write\n'
            '\n'
            '  await FiberServices.initialize();\n'
            '  await FiberApp.initialize();\n'
            '\n'
            'in main, before runApp, in this order.',
      );
}
