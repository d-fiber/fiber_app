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

import 'package:fiber_parity/fiber_parity.dart';

/// A fragment shader of the app and the values it is given, held so that a style can be compared.
///
/// The shader file is declared in the `shaders` of the pubspec; its values are given in the order the shader declares
/// its uniforms, after the size of the area and the time, which Fiber gives first:
///
/// ```dart
/// FiberFill.shader(FiberShaderRef(asset: 'shaders/aurora.frag'), fallback: FiberFill.color(sky));
/// ```
final class FiberShaderRef with Parity {
  /// The path of the shader in the assets of the app.
  final String asset;

  /// The values given to the shader, in the order it declares them.
  final List<double>? uniforms;

  /// Whether the shader is given the time and drawn again at every frame.
  final bool? isTimeAnimated;

  /// The values given, the others left unset.
  const FiberShaderRef({required this.asset, this.uniforms, this.isTimeAnimated});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberShaderRef copyWith({String? asset, List<double>? Function()? uniforms, bool? Function()? isTimeAnimated}) =>
      FiberShaderRef(
        asset: asset ?? this.asset,
        uniforms: uniforms == null ? this.uniforms : uniforms(),
        isTimeAnimated: isTimeAnimated == null ? this.isTimeAnimated : isTimeAnimated(),
      );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberShaderRef merge(FiberShaderRef? other) => other == null
      ? this
      : FiberShaderRef(
          asset: other.asset,
          uniforms: other.uniforms ?? uniforms,
          isTimeAnimated: other.isTimeAnimated ?? isTimeAnimated,
        );

  @override
  void props(ParityProps props) => props
    ..value('asset', asset)
    ..value('uniforms', uniforms)
    ..value('isTimeAnimated', isTimeAnimated);
}
