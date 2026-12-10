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

import 'package:flutter/foundation.dart';

/// Reports [exception], thrown or found while a notifier starts, runs a
/// hook or is disposed, without stopping the app.
///
/// The error goes to [FlutterError.reportError], so a test fails on it and
/// a running app prints it, while the other notifiers and the build go on.
/// [context] says what was running, such as `while disposing CartVM`.
///
/// ```dart
/// try {
///   notifier.dispose();
/// } on Object catch (error, stack) {
///   reportLifecycleError(exception: error, stack: stack, context: 'while disposing CartVM');
/// }
/// ```
@internal
void reportLifecycleError({required Object exception, StackTrace? stack, String? context}) => FlutterError.reportError(
  FlutterErrorDetails(
    exception: exception,
    stack: stack,
    library: 'provider',
    context: context == null ? null : ErrorDescription(context),
  ),
);
