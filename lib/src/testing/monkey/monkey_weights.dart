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

/// How often `monkeyTest` picks each kind of action, as relative weights,
/// `0` turning a kind off.
///
/// Use it to steer the monkey toward what the screen is about, such as more
/// typing on a form. A kind with nothing to act on, such as no text field,
/// is not picked.
///
/// ```dart
/// const MonkeyWeights(enterText: 0, back: 3); // no typing, more back
/// ```
@immutable
final class MonkeyWeights {
  /// The weight of a tap on something tappable: a button, a list tile, a
  /// checkbox, a `GestureDetector`.
  final int tap;

  /// The weight of a long press on one of the targets of [tap].
  final int longPress;

  /// The weight of a scroll of a list or a scroll view.
  final int scroll;

  /// The weight of a random text typed in a text field, sometimes followed by
  /// the "done" key.
  final int enterText;

  /// The weight of a press of the back button.
  final int back;

  /// The weight of a wait of a random duration up to `maxPump`, during which
  /// timers, debounces and animations run.
  ///
  /// At least 1, so that the monkey has something to do on any screen.
  final int pump;

  /// Weights of the default mix, mostly taps.
  const MonkeyWeights({
    this.tap = 10,
    this.longPress = 1,
    this.scroll = 3,
    this.enterText = 3,
    this.back = 1,
    this.pump = 2,
  });
}
