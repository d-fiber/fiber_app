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

import 'package:flutter/services.dart';

/// How a device vibrates for a widget, from the lightest tick to the
/// pattern of an error.
///
/// The list holds every kind Apple and Android systems know. Flutter plays a
/// few of them; [play] plays the nearest one it has, and the haptic channel
/// of Fiber plays the exact kind once it is in place, so a style written
/// today keeps its meaning:
///
/// ```dart
/// FiberHapticRule(trigger: FiberHapticTrigger.toggleOn, kind: FiberHapticKind.toggleOn);
/// ```
enum FiberHapticKind {
  /// A light tap.
  light(_Played.light),

  /// A medium tap.
  medium(_Played.medium),

  /// A heavy tap.
  heavy(_Played.heavy),

  /// A soft, cushioned tap. Until Fiber plays it, a light tap.
  soft(_Played.light),

  /// A hard, short tap. Until Fiber plays it, a heavy tap.
  rigid(_Played.heavy),

  /// The tick of a value that changes, such as a wheel that turns.
  selection(_Played.selection),

  /// The pattern of an action that worked.
  success(_Played.success),

  /// The pattern of an action that needs care.
  warning(_Played.warning),

  /// The pattern of an action that failed.
  error(_Played.error),

  /// A plain vibration.
  vibrate(_Played.vibrate),

  /// A choice confirmed, as Android plays it. Until Fiber plays it, the
  /// pattern of success.
  confirm(_Played.success),

  /// A choice refused, as Android plays it. Until Fiber plays it, the
  /// pattern of an error.
  reject(_Played.error),

  /// The start of a gesture, as Android plays it. Until Fiber plays it, a
  /// light tap.
  gestureStart(_Played.light),

  /// The end of a gesture, as Android plays it. Until Fiber plays it, a light
  /// tap.
  gestureEnd(_Played.light),

  /// A step of a value moved by a drag, as Android plays it. Until Fiber
  /// plays it, the tick of a selection.
  segmentTick(_Played.selection),

  /// A small step of a value moved quickly, as Android plays it. Until Fiber
  /// plays it, the tick of a selection.
  segmentFrequentTick(_Played.selection),

  /// A switch turned on, as Android plays it. Until Fiber plays it, a medium
  /// tap.
  toggleOn(_Played.medium),

  /// A switch turned off, as Android plays it. Until Fiber plays it, a light
  /// tap.
  toggleOff(_Played.light),

  /// The start of a drag, as Android plays it. Until Fiber plays it, a medium
  /// tap.
  dragStart(_Played.medium),

  /// A menu opened by a long press, as Android plays it. Until Fiber plays
  /// it, a heavy tap.
  contextClick(_Played.heavy),

  /// A key of the keyboard on screen, as Android plays it. Until Fiber plays
  /// it, a light tap.
  keyboardTap(_Played.light),

  /// The tick of a clock or a timer, as Android plays it. Until Fiber plays
  /// it, the tick of a selection.
  clockTick(_Played.selection),

  /// A handle of a text selection that moves, as Android plays it. Until
  /// Fiber plays it, the tick of a selection.
  textHandleMove(_Played.selection),

  /// Something that snaps into line with a guide, as Apple systems play it.
  /// Until Fiber plays it, the tick of a selection.
  alignment(_Played.selection),

  /// A change of level, such as a pressure that deepens, as Apple systems
  /// play it. Until Fiber plays it, a medium tap.
  levelChange(_Played.medium),

  /// A value that goes up, as Apple systems play it. Until Fiber plays it,
  /// the tick of a selection.
  increase(_Played.selection),

  /// A value that goes down, as Apple systems play it. Until Fiber plays it,
  /// the tick of a selection.
  decrease(_Played.selection),

  /// Something that starts, such as a recording, as Apple systems play it.
  /// Until Fiber plays it, a medium tap.
  start(_Played.medium),

  /// Something that stops, as Apple systems play it. Until Fiber plays it, a
  /// medium tap.
  stop(_Played.medium),

  /// A path drawn to its end, as Apple systems play it. Until Fiber plays it,
  /// the pattern of success.
  pathComplete(_Played.success);

  final _Played _played;

  const FiberHapticKind(this._played);

  /// Makes the device vibrate this way, or the nearest way it can.
  Future<void> play() => switch (_played) {
    _Played.light => HapticFeedback.lightImpact(),
    _Played.medium => HapticFeedback.mediumImpact(),
    _Played.heavy => HapticFeedback.heavyImpact(),
    _Played.selection => HapticFeedback.selectionClick(),
    _Played.success => HapticFeedback.successNotification(),
    _Played.warning => HapticFeedback.warningNotification(),
    _Played.error => HapticFeedback.errorNotification(),
    _Played.vibrate => HapticFeedback.vibrate(),
  };
}

/// The vibrations Flutter plays by itself.
enum _Played { light, medium, heavy, selection, success, warning, error, vibrate }
