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

import 'package:fiber_app/src/app/shortcuts/intents/navigate_back_intent.dart';
import 'package:flutter/widgets.dart';

/// Goes back to the previous page of the navigator that holds the focus.
///
/// It closes what is on top first, a dialog over a page for example, as
/// Escape does. On the first page there is nothing to go back to: the
/// action is disabled, and the key goes on to the widgets that want it.
///
/// ```dart
/// Actions(
///   actions: <Type, Action<Intent>>{NavigateBackIntent: NavigateBackAction()},
///   child: child,
/// );
/// ```
final class NavigateBackAction extends ContextAction<NavigateBackIntent> {
  @override
  bool isEnabled(NavigateBackIntent intent, [BuildContext? context]) =>
      _navigatorOf(context)?.canPop() ?? false;

  @override
  Future<bool>? invoke(NavigateBackIntent intent, [BuildContext? context]) =>
      _navigatorOf(context)?.maybePop();

  NavigatorState? _navigatorOf(BuildContext? context) =>
      context == null ? null : Navigator.maybeOf(context);
}
