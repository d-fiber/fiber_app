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

import 'dart:async';

import 'package:clock/clock.dart';
import 'package:fiber_app/src/widgets/facets/interaction/activation/activation_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/activation/async_policy.dart';
import 'package:flutter/foundation.dart';

/// Runs the actions of a button and tells it when to show its loader, as the activation of its style asks.
///
/// An action that returns a future runs until the future ends. While it runs, a tap is ignored, unless the policy
/// allows concurrent runs; with the default policy, `blockWhileRunning`, the loader shows once `loadingDelay` has passed
/// and stays at least `minLoadingDuration`, so that a quick action does not flash it. An error of the action is not
/// caught: it reaches the zone of the app as any error of a tap does.
///
/// ```dart
/// final runner = ActionRunner();
/// runner.run(widget.onTap, activation: style.activation);
/// ```
@internal
final class ActionRunner extends ChangeNotifier {
  int _running = 0;
  bool _isLoaderShown = false;
  bool _isHolding = false;
  DateTime? _shownAt;
  Timer? _delay;
  Timer? _hold;
  bool _isDisposed = false;

  /// Whether the loader shows: an action that blocks the button runs, past its delay, or holds the loader for its
  /// least time.
  bool get isLoaderShown => _isLoaderShown;

  /// Whether a tap is ignored now: an action runs, or the loader is held, and the policy does not allow another
  /// run.
  bool isBusy(ActivationFacet? activation) =>
      _policyOf(activation) != AsyncPolicy.allowConcurrent && (_running > 0 || _isHolding);

  /// Runs [action], unless the button is busy; nothing happens when it is null.
  void run({required FutureOr<void> Function()? action, required ActivationFacet? activation}) {
    if (action == null || isBusy(activation)) return;
    final result = action();
    if (result is! Future<void>) return;
    final policy = _policyOf(activation);
    _running++;
    if (policy == AsyncPolicy.blockWhileRunning && _running == 1) _startLoader(activation);
    unawaited(_wait(result: result, activation: activation));
  }

  Future<void> _wait({required Future<void> result, required ActivationFacet? activation}) async {
    try {
      await result;
    } finally {
      _running--;
      if (_running == 0) _endLoader(activation);
    }
  }

  void _startLoader(ActivationFacet? activation) {
    final delay = activation?.loadingDelay ?? Duration.zero;
    if (delay <= Duration.zero) {
      _showLoader();
      return;
    }
    _delay = Timer(delay, _showLoader);
  }

  void _showLoader() {
    if (_isDisposed) return;
    _shownAt = clock.now();
    _isLoaderShown = true;
    notifyListeners();
  }

  void _endLoader(ActivationFacet? activation) {
    _delay?.cancel();
    _delay = null;
    final shownAt = _shownAt;
    final least = activation?.minLoadingDuration ?? Duration.zero;
    final left = shownAt == null ? Duration.zero : least - clock.now().difference(shownAt);
    if (!_isLoaderShown || left <= Duration.zero) {
      _hideLoader();
      return;
    }
    _isHolding = true;
    _hold = Timer(left, _hideLoader);
  }

  void _hideLoader() {
    _isHolding = false;
    _hold = null;
    _shownAt = null;
    if (_isDisposed || !_isLoaderShown) return;
    _isLoaderShown = false;
    notifyListeners();
  }

  static AsyncPolicy _policyOf(ActivationFacet? activation) => activation?.asyncPolicy ?? AsyncPolicy.blockWhileRunning;

  @override
  void dispose() {
    _isDisposed = true;
    _delay?.cancel();
    _hold?.cancel();
    super.dispose();
  }
}
