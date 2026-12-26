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

part of '../sound_ref.dart';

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
  void props(ParityProps props) => props.value(name: 'path', value: path);
}
