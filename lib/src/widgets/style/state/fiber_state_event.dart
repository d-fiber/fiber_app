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

/// A change a widget goes through once, which plays an effect rather than holding a look.
///
/// A state lasts, such as `FiberState.error`; an event happens, such as entering the error. The facets that play
/// something once read the events: a shake, a vibration, a sound or the direction digits roll in:
///
/// ```dart
/// FiberStateEvent.enteredError; // the field shakes once
/// FiberStateEvent.valueIncreased; // the digits of a counter roll up
/// ```
///
/// Events take no part in the order of the states.
enum FiberStateEvent {
  /// The value of the widget has just become wrong.
  enteredError,

  /// The widget has just been picked.
  enteredSelected,

  /// The value of the widget has just gone up, such as a counter or a stepper.
  valueIncreased,

  /// The value of the widget has just gone down.
  valueDecreased,

  /// The action the widget ran has just ended well.
  actionSucceeded,

  /// The action the widget ran has just failed.
  actionFailed,

  /// The widget is coming onto the screen.
  appearing,

  /// The widget is leaving the screen.
  disappearing,
}
