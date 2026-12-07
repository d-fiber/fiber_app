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

import 'package:fiber_app/src/provider/notifier/provider_notifier.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// Gives a provider the `vsync` that an `AnimationController`, a
/// `TabController` or any other controller that ticks with the frames asks
/// for, so the provider creates them and the view only shows them.
///
/// Add it after `extends ProviderNotifier<...>`, then give `this` as the
/// `vsync`, in the constructor or in `initState`:
///
/// ```dart
/// final class SettingsState {
///   late final TabController tabs;
/// }
///
/// final class SettingsProvider extends ProviderNotifier<SettingsState>
///     with ProviderTickerMixin<SettingsState> {
///   SettingsProvider() : super(SettingsState()) {
///     state.tabs = TabController(length: 2, vsync: this);
///   }
///
///   @override
///   void dispose() {
///     state.tabs.dispose();
///     super.dispose();
///   }
/// }
/// ```
///
/// Like the `TickerProviderStateMixin` of a `State`, it gives as many
/// tickers as asked, and mutes them while the screen is not shown, behind
/// another screen or under a `TickerMode` that is off, so an animation
/// spends no frame there. A controller created in the constructor is muted
/// from the moment the `Provider` that creates the provider is built.
///
/// Dispose of every controller in [dispose], before `super.dispose()`: a
/// ticker still running then is reported in debug mode, since it would
/// keep asking for frames for a screen that is gone.
mixin ProviderTickerMixin<T> on ProviderNotifier<T> implements TickerProvider {
  final Set<Ticker> _tickers = <Ticker>{};
  ValueListenable<TickerModeData>? _tickerMode;

  @override
  Ticker createTicker(TickerCallback onTick) {
    assert(!disposed, 'A disposed $runtimeType created a ticker.');
    final ticker = _ProviderTicker(
      onTick,
      owner: this,
      debugLabel: 'created by $runtimeType',
    );
    _tickers.add(ticker);
    _update(ticker);
    return ticker;
  }

  /// Stops following the screen, and reports in debug mode the tickers
  /// still running, then disposes the provider.
  @override
  void dispose() {
    _tickerMode?.removeListener(_updateAll);
    _tickerMode = null;
    assert(() {
      final running = _tickers.where((ticker) => ticker.isActive);
      if (running.isNotEmpty) {
        FlutterError.reportError(
          FlutterErrorDetails(
            exception: FlutterError(
              '$runtimeType was disposed with ${running.length} running '
              'ticker(s).\n'
              'Dispose of its AnimationController, TabController or other '
              'controller in dispose(), before super.dispose().',
            ),
            library: 'provider',
          ),
        );
      }
      return true;
    }());
    super.dispose();
  }

  void _updateAll() => _tickers.forEach(_update);

  void _update(Ticker ticker) {
    final mode = _tickerMode?.value ?? TickerModeData.fallback;
    ticker
      ..muted = !mode.enabled
      ..forceFrames = mode.forceFrames;
  }
}

/// A ticker of a [ProviderTickerMixin], forgotten by it once disposed.
final class _ProviderTicker extends Ticker {
  final ProviderTickerMixin<Object?> _owner;

  _ProviderTicker(super.onTick, {required this._owner, super.debugLabel});

  @override
  void dispose() {
    _owner._tickers.remove(this);
    super.dispose();
  }
}

/// Mutes the tickers of [notifier], if it gives any, while the screen of
/// [context] is not shown: the `Provider` that created it calls this once,
/// before `initState`.
@internal
void followTickerMode({
  required ProviderNotifier<Object?> notifier,
  required BuildContext context,
}) {
  if (notifier is! ProviderTickerMixin<Object?>) return;
  final mode = TickerMode.getValuesNotifier(context);
  notifier._tickerMode?.removeListener(notifier._updateAll);
  notifier._tickerMode = mode..addListener(notifier._updateAll);
  notifier._updateAll();
}
