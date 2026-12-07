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

import 'package:fiber_app/fiber_app.dart';

/// What the counter screen shows.
final class CounterState {
  /// How many times the plus button was tapped since the last reset.
  int count = 0;

  /// How many seconds the screen has been open.
  int seconds = 0;
}

/// The provider of the counter screen.
///
/// It counts the taps, and the seconds through a stream subscription that
/// `.store(this)` cancels when the screen closes.
final class CounterProvider extends ProviderNotifier<CounterState> {
  /// The time between two ticks of the seconds.
  static const Duration tick = Duration(seconds: 1);

  /// A provider at zero that starts counting the seconds.
  CounterProvider() : super(CounterState()) {
    Stream<void>.periodic(tick).listen((_) => _onTick()).store(this);
  }

  /// Adds one to the count.
  void increment() {
    state.count++;
    notifyListeners();
  }

  /// Goes back to zero, and notifies only when the count was not zero.
  void reset() {
    if (state.count == 0) return;
    state.count = 0;
    notifyListeners();
  }

  void _onTick() {
    state.seconds++;
    notifyListeners();
  }
}
