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

/// The moment a device vibrates for a widget.
///
/// ```dart
/// FiberHapticRule(trigger: FiberHapticTrigger.toggleOn, kind: FiberHapticKind.toggleOn);
/// ```
enum FiberHapticTrigger {
  /// A tap, and an activation from the keyboard.
  tap,

  /// A double tap.
  doubleTap,

  /// A long press.
  longPress,

  /// The finger touching down, before it lifts.
  pressDown,

  /// The finger lifting.
  release,

  /// A change of value, such as a segment picked.
  select,

  /// Each step a value passes, such as the notches of a slider.
  valueTick,

  /// A switch turned on.
  toggleOn,

  /// A switch turned off.
  toggleOff,

  /// A drag that passes the point where letting go acts, such as a swipe that will delete.
  thresholdCrossed,

  /// The start of a drag.
  dragStart,

  /// A dragged item let go on a place that takes it.
  drop,

  /// A drag that settles on a stop, such as a sheet on a detent.
  snap,

  /// A value or a list that reaches its end.
  limitReached,

  /// A dismissal, such as a sheet dragged away or a row swiped off.
  dismiss,

  /// The action of the widget ending well.
  actionSucceeded,

  /// The action of the widget failing.
  actionFailed,
}
