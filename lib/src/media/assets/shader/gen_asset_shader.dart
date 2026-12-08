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

import 'dart:ui';

import 'package:fiber_parity/parity.dart';

/// A fragment shader of the app: a `.frag` file of `Assets`, which loads
/// its program.
///
/// Flutter compiles a shader at build time only when `pubspec.yaml`
/// declares it under `flutter: shaders:`, which `dart run fiber_app:assets`
/// does. The getter then gives the program, ready to paint with:
///
/// ```dart
/// final program = await Assets.shaders.ripple.program();
/// final shader = program.fragmentShader()..setFloat(0, time);
/// canvas.drawRect(rect, Paint()..shader = shader);
/// ```
final class GenAssetShader with Parity {
  /// The shader, from the root of the app (`assets/shaders/ripple.frag`).
  final String path;

  /// The shader at [path].
  const GenAssetShader(this.path);

  /// Loads the compiled program of this shader.
  ///
  /// Load it once, before the first frame that paints with it, and keep
  /// it: each [FragmentProgram.fragmentShader] it gives is cheap.
  ///
  /// Throws an `Exception` when the build did not compile the shader, as
  /// when it is missing from `flutter: shaders:`.
  Future<FragmentProgram> program() => FragmentProgram.fromAsset(path);

  @override
  void props(ParityProps props) => props.value('path', path);
}
