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
import 'package:flutter/widgets.dart';

/// One of the lifecycle methods of a `ProviderNotifier`, with what it
/// receives.
///
/// ```dart
/// runNotifierHook(notifier: notifier, context: context, hook: const ReadyHook());
/// ```
@internal
sealed class NotifierHook {
  const NotifierHook();

  /// The call as the error report shows it, such as `lifeCycle(paused)`.
  String describe();
}

/// `ProviderNotifier.initState`, called once when the notifier is created.
@internal
final class InitStateHook extends NotifierHook {
  /// The hook that starts the notifier.
  const InitStateHook();

  @override
  String describe() => 'initState';
}

/// `ProviderNotifier.lifeCycle`, called on each change of the app
/// lifecycle.
@internal
final class LifeCycleHook extends NotifierHook {
  /// The new state of the app.
  final AppLifecycleState lifecycle;

  /// The hook that tells the notifier the app is now in [lifecycle].
  const LifeCycleHook(this.lifecycle);

  @override
  String describe() => 'lifeCycle($lifecycle)';
}

/// `ProviderNotifier.ready`, called once after the first frame.
@internal
final class ReadyHook extends NotifierHook {
  /// The hook that tells the notifier its screen is on screen.
  const ReadyHook();

  @override
  String describe() => 'ready';
}

/// `ProviderNotifier.visible`, called when the screen is the top one again.
@internal
final class VisibleHook extends NotifierHook {
  /// The hook that tells the notifier its screen came back.
  const VisibleHook();

  @override
  String describe() => 'visible';
}

/// `ProviderNotifier.hidden`, called when another screen covers this one.
@internal
final class HiddenHook extends NotifierHook {
  /// The hook that tells the notifier its screen is covered.
  const HiddenHook();

  @override
  String describe() => 'hidden';
}
