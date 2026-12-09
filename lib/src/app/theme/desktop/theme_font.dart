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

import 'package:fiber_app/src/app/platform/fiber_platform.dart';
import 'package:fiber_app/src/app/theme/fonts/family_font.dart';
import 'package:fiber_app/src/app/theme/fonts/font_override.dart';
import 'package:fiber_app/src/app/theme/fonts/font_weights.dart';
import 'package:fiber_parity/parity.dart';
import 'package:flutter/foundation.dart';

/// A style of text of the theme: its size, its weight, the height of its
/// lines and the space between its letters, and what changes on macOS, on
/// Windows or on Linux.
///
/// Only [size] is required. The family is the one of the theme unless
/// `family` is given, for a title in another font for instance. macOS sets
/// its texts smaller than Windows and Linux: [macos], [windows] and [linux]
/// change the style on one of them only.
///
/// ```dart
/// const ThemeFont(size: 24, weight: FontWeight.w700);
/// const ThemeFont(size: 13, height: 16 / 13, windows: FontOverride(size: 14), linux: FontOverride(size: 14));
/// ```
final class ThemeFont extends FamilyFont {
  /// What changes on macOS, or null when the style is the same there.
  final FontOverride? macos;

  /// What changes on Windows, or null when the style is the same there.
  final FontOverride? windows;

  /// What changes on Linux, or null when the style is the same there.
  final FontOverride? linux;

  /// A style of text of `size` pixels.
  const ThemeFont({
    required super.size,
    super.weight,
    super.height,
    super.letterSpacing,
    super.family,
    this.macos,
    this.windows,
    this.linux,
  });

  /// This style, two weights heavier on the three systems: regular becomes
  /// semi-bold, medium becomes bold.
  ThemeFont get strong => ThemeFont(
    size: size,
    weight: strongerWeight(weight),
    height: height,
    letterSpacing: letterSpacing,
    family: family,
    macos: macos?.strong,
    windows: windows?.strong,
    linux: linux?.strong,
  );

  /// The change on [platform], or on the closest computer when the app runs
  /// elsewhere, such as in a test on a phone.
  @internal
  @override
  FontOverride? overrideOn(FiberPlatform platform) => switch (platform) {
    FiberPlatform.macos || FiberPlatform.ios => macos,
    FiberPlatform.windows || FiberPlatform.android => windows,
    FiberPlatform.linux => linux,
  };

  @override
  void props(ParityProps props) {
    super.props(props);
    props
      ..value('macos', macos)
      ..value('windows', windows)
      ..value('linux', linux);
  }
}
