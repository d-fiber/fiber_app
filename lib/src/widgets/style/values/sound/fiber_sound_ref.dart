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

import 'package:fiber_app/src/widgets/style/values/sound/fiber_system_sound.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// A sound a widget plays: one of the system, or a file of the app.
///
/// ```dart
/// FiberSoundRef.system(FiberSystemSound.click);
/// FiberSoundRef.asset('assets/sounds/pop.wav');
/// ```
sealed class FiberSoundRef with Parity {
  /// A sound, for the kinds below.
  const FiberSoundRef();

  /// The system [sound].
  const factory FiberSoundRef.system(FiberSystemSound sound) = FiberSystemSoundRef;

  /// The sound file of the app at [path], declared in its assets.
  const factory FiberSoundRef.asset(String path) = FiberAssetSoundRef;
}

/// A sound of the system.
final class FiberSystemSoundRef extends FiberSoundRef {
  /// The sound.
  final FiberSystemSound sound;

  /// The system [sound].
  const FiberSystemSoundRef(this.sound);

  @override
  void props(ParityProps props) => props.value('sound', sound);
}

/// A sound file of the app.
final class FiberAssetSoundRef extends FiberSoundRef {
  /// The path of the file in the assets of the app.
  final String path;

  /// The sound at [path].
  const FiberAssetSoundRef(this.path);

  @override
  void props(ParityProps props) => props.value('path', path);
}
