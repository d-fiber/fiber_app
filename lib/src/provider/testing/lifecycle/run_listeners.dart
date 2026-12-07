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

import 'package:fiber_app/src/provider/notifier/lifecycle/notifier_lifecycle_listener.dart';
import 'package:fiber_app/src/provider/notifier/lifecycle/notify_after_dispose.dart';
import 'package:fiber_app/src/provider/notifier/provider_notifier.dart'
    show ProviderNotifier;
import 'package:fiber_app/src/provider/testing/lifecycle/notify_after_dispose.dart';
import 'package:flutter/foundation.dart';

/// What a run of the kit listens to while it plays: the errors reported to
/// `FlutterError`, the notifies after dispose and, with [onCreated], the
/// `ProviderNotifier`s created.
///
/// [stop] gives the test framework its own error handler back.
@internal
final class RunListeners {
  /// Receives every error reported to `FlutterError`.
  final FlutterExceptionHandler onError;

  /// Receives the failure line of every notify after dispose.
  final ValueChanged<String> onNotifyAfterDispose;

  /// Receives every `ProviderNotifier` created, or `null` not to listen to
  /// creations.
  final ValueChanged<ProviderNotifier<Object?>>? onCreated;
  FlutterExceptionHandler? _previousOnError;
  VoidCallback? _removeNotifyListener;
  VoidCallback? _removeLifecycleListener;

  /// Listeners forwarding each event to the callback of the same name.
  RunListeners({
    required this.onError,
    required this.onNotifyAfterDispose,
    this.onCreated,
  });

  /// Installs the listeners.
  void start() {
    _previousOnError = FlutterError.onError;
    FlutterError.onError = onError;
    _removeNotifyListener = debugAddNotifyAfterDisposeListener(
      (notifier, site) => onNotifyAfterDispose(
        describeNotifyAfterDispose(notifier: notifier, site: site),
      ),
    );
    if (onCreated case final onCreated?) {
      _removeLifecycleListener = debugAddNotifierLifecycleListener((
        notifier,
        created,
      ) {
        if (created) {
          onCreated(notifier);
        }
      });
    }
  }

  /// Removes the listeners and restores the previous `FlutterError.onError`.
  void stop() {
    FlutterError.onError = _previousOnError;
    _removeNotifyListener?.call();
    _removeNotifyListener = null;
    _removeLifecycleListener?.call();
    _removeLifecycleListener = null;
  }
}
