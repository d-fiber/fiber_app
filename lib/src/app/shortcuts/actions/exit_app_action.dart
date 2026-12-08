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

import 'dart:ui' show AppExitResponse, AppExitType;

import 'package:fiber_app/src/app/shortcuts/intents/exit_app_intent.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Closes the app the way the system closes it, so that the app may still
/// say no.
///
/// The app hears the request through an `AppLifecycleListener` and its
/// `onExitRequested`, as when the user clicks the close button: a screen
/// with unsaved changes can answer `AppExitResponse.cancel` and ask first.
///
/// ```dart
/// Actions(
///   actions: <Type, Action<Intent>>{ExitAppIntent: ExitAppAction()},
///   child: child,
/// );
/// ```
final class ExitAppAction extends Action<ExitAppIntent> {
  @override
  Future<AppExitResponse> invoke(ExitAppIntent intent) =>
      ServicesBinding.instance.exitApplication(AppExitType.cancelable);
}
