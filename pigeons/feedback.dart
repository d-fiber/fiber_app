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

import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/values/feedback/native/feedback_api.g.dart',
    dartOptions: DartOptions(),
    dartPackageName: 'fiber_app',
    kotlinOut: 'android/src/main/kotlin/dev/fiber/fiber_app/FeedbackApi.g.kt',
    kotlinOptions: KotlinOptions(package: 'dev.fiber.fiber_app', errorClassName: 'FeedbackError'),
    swiftOut: 'ios/fiber_app/Sources/fiber_app/FeedbackApi.g.swift',
    swiftOptions: SwiftOptions(errorClassName: 'FeedbackError'),
  ),
)
/// A vibration the device plays, one per kind of `HapticKind`, by the same
/// name.
enum NativeHaptic {
  light,
  medium,
  heavy,
  soft,
  rigid,
  selection,
  success,
  warning,
  error,
  vibrate,
  confirm,
  reject,
  gestureStart,
  gestureEnd,
  segmentTick,
  segmentFrequentTick,
  toggleOn,
  toggleOff,
  dragStart,
  contextClick,
  keyboardTap,
  clockTick,
  textHandleMove,
  alignment,
  levelChange,
  increase,
  decrease,
  start,
  stop,
  pathComplete,
}

/// A sound file of the assets of the app to play, in a class because a
/// host method takes one parameter.
final class SoundMessage {
  /// The name of the file in the assets, such as `assets/sounds/pop.wav`.
  String asset;

  /// The volume, from 0 to 1.
  double volume;

  /// Whether the sound stays quiet while the device is set to silent.
  bool isSilentModeRespected;

  SoundMessage({required this.asset, required this.volume, required this.isSilentModeRespected});
}

/// The vibrations and sounds of the widgets, played by iOS and Android.
@HostApi()
abstract interface class FeedbackHostApi {
  /// Makes the device vibrate as [haptic] says, with the closest vibration
  /// the system has when it lacks that one.
  void playHaptic(NativeHaptic haptic);

  /// Plays [sound].
  void playSound(SoundMessage sound);
}
