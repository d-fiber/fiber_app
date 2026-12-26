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
import 'package:fiber_app/src/values/feedback/native/feedback_device.dart';
import 'package:fiber_app/src/values/feedback/native/native_feedback.dart';
import 'package:fiber_app/src/values/feedback/sound/system_sound_kind.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// A sound a widget plays: one of the system, or a file of the app.
///
/// ```dart
/// SoundRef.system(SystemSoundKind.click);
/// SoundRef.asset('assets/sounds/pop.wav');
/// ```
sealed class SoundRef with Parity {
  /// A sound, for the kinds below.
  const SoundRef();

  /// The system [sound].
  const factory SoundRef.system(SystemSoundKind sound) = SystemSoundRef;

  /// The sound file of the app at [path], declared in its assets.
  const factory SoundRef.asset(String path) = AssetSoundRef;

  /// Plays the sound at [volume], from 0 to 1. While the device is set to
  /// silent, it stays quiet when [isSilentModeRespected] is true, and plays
  /// anyway when it is false.
  Future<void> play({double volume = 1, bool isSilentModeRespected = true});
}

/// A sound of the system.
final class SystemSoundRef extends SoundRef {
  /// The sound.
  final SystemSoundKind sound;

  /// The system [sound].
  const SystemSoundRef(this.sound);

  /// Plays the sound as the system does: at the volume of the system, and
  /// quiet in silent mode on the systems that have one, whatever is given.
  @override
  Future<void> play({double volume = 1, bool isSilentModeRespected = true}) => sound.play();

  @override
  void props(ParityProps props) => props.value('sound', sound);
}

/// A sound file of the app.
final class AssetSoundRef extends SoundRef {
  /// The path of the file in the assets of the app.
  final String path;

  /// The sound at [path].
  const AssetSoundRef(this.path);

  /// Plays the file on iOS, Android and in a browser, where silent mode does
  /// not exist. On a desktop it plays nothing yet.
  ///
  /// On iOS, a sound that plays in silent mode sets the audio session of the
  /// app to playback, mixed with the sounds of other apps, unless the app
  /// already set one that plays through the silent switch.
  @override
  Future<void> play({double volume = 1, bool isSilentModeRespected = true}) =>
      playNativeSound(SoundMessage(asset: path, volume: volume, isSilentModeRespected: isSilentModeRespected)) ??
      playBrowserSound(asset: path, volume: volume);

  @override
  void props(ParityProps props) => props.value('path', path);
}
