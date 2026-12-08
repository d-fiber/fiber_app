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

import 'package:fiber_app/src/media/assets/bytes/asset_bytes.dart';
import 'package:fiber_parity/parity.dart';
import 'package:flutter/services.dart';

/// A sound of the app: a `.mp3`, `.wav`, `.m4a`, `.aac`, `.ogg` or `.flac`
/// file of `Assets`.
///
/// Playing a sound needs a player, which depends on what the app does
/// (an effect, a song in the background, a recording): the app chooses
/// it. This type keeps sounds apart from the other files, and gives the
/// path or the bytes a player takes:
///
/// ```dart
/// player.play(AssetSource(Assets.sounds.ding.path));
/// player.play(BytesSource(await Assets.sounds.ding.bytes()));
/// ```
final class GenAssetAudio with Parity {
  /// The sound, from the root of the app (`assets/sounds/ding.mp3`).
  final String path;

  /// The sound at [path].
  const GenAssetAudio(this.path);

  /// Loads the bytes of this sound from [bundle], the bundle of the app
  /// when not given, as a test may give its own.
  ///
  /// Throws a `FlutterError` when the bundle does not hold the file.
  Future<Uint8List> bytes({AssetBundle? bundle}) =>
      loadAssetBytes(path: path, bundle: bundle);

  @override
  void props(ParityProps props) => props.value('path', path);
}
