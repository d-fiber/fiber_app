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

import 'package:fiber_app/src/values/feedback/native/feedback_api.g.dart';
import 'package:fiber_app/src/values/feedback/native/native_feedback.dart';
import 'package:flutter/services.dart';

/// How a device vibrates for a widget, from the lightest tick to the
/// pattern of an error.
///
/// The list holds every kind Apple and Android systems know. On iOS and
/// Android, [play] plays the kind as the system does, and the closest one
/// the system has when it lacks it, such as an Android kind on an iPhone or
/// a kind of Android 14 on an older Android. Elsewhere it plays the nearest
/// vibration Flutter has:
///
/// ```dart
/// HapticRule(trigger: HapticTrigger.toggleOn, kind: HapticKind.toggleOn);
/// ```
enum HapticKind {
  /// A light tap.
  light(_Played.light),

  /// A medium tap.
  medium(_Played.medium),

  /// A heavy tap.
  heavy(_Played.heavy),

  /// A soft, cushioned tap.
  soft(_Played.light),

  /// A hard, short tap.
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

  /// A choice confirmed, as Android plays it.
  confirm(_Played.success),

  /// A choice refused, as Android plays it.
  reject(_Played.error),

  /// The start of a gesture, as Android plays it.
  gestureStart(_Played.light),

  /// The end of a gesture, as Android plays it.
  gestureEnd(_Played.light),

  /// A step of a value moved by a drag, as Android plays it.
  segmentTick(_Played.selection),

  /// A small step of a value moved quickly, as Android plays it.
  segmentFrequentTick(_Played.selection),

  /// A switch turned on, as Android plays it.
  toggleOn(_Played.medium),

  /// A switch turned off, as Android plays it.
  toggleOff(_Played.light),

  /// The start of a drag, as Android plays it.
  dragStart(_Played.medium),

  /// A menu opened by a long press, as Android plays it.
  contextClick(_Played.heavy),

  /// A key of the keyboard on screen, as Android plays it.
  keyboardTap(_Played.light),

  /// The tick of a clock or a timer, as Android plays it.
  clockTick(_Played.selection),

  /// A handle of a text selection that moves, as Android plays it.
  textHandleMove(_Played.selection),

  /// Something that snaps into line with a guide, as Apple systems play
  /// it.
  alignment(_Played.selection),

  /// A change of level, such as a pressure that deepens, as Apple systems
  /// play it.
  levelChange(_Played.medium),

  /// A value that goes up, as Apple systems play it.
  increase(_Played.selection),

  /// A value that goes down, as Apple systems play it.
  decrease(_Played.selection),

  /// Something that starts, such as a recording, as Apple systems play
  /// it.
  start(_Played.medium),

  /// Something that stops, as Apple systems play it.
  stop(_Played.medium),

  /// A path drawn to its end, as Apple systems play it.
  pathComplete(_Played.success);

  final _Played _played;

  const HapticKind(this._played);

  /// Makes the device vibrate this way, or the nearest way it can.
  Future<void> play() =>
      playNativeHaptic(haptic: NativeHaptic.values.byName(name), fallback: _playFlutter) ?? _playFlutter();

  Future<void> _playFlutter() => switch (_played) {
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
