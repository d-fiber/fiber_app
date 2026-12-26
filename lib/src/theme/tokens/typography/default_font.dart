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

import 'package:fiber_app/src/platform/device_platform.dart';
import 'package:fiber_app/src/platform/platform_family.dart';
import 'package:fiber_app/src/theme/tokens/typography/font.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The body text of each system, as its guidelines give it, which
/// The root of the app gives every text that names no style: a `Text` with no style,
/// the texts of the widgets of Flutter and the fields.
///
/// The app names no style for these texts, so Fiber picks the one each
/// system writes its own body text in, in the family of the theme:
///
/// - iOS: 17/22, letter spacing -0.43, the `Body` style of the Human
///   Interface Guidelines at the default size of Dynamic Type.
/// - Android: 14/20, letter spacing 0.25, the `bodyMedium` of the type
///   scale of Material 3, which Flutter gives the texts of Material.
/// - macOS: 13/16, the `Body` style of the Human Interface Guidelines for
///   macOS.
/// - Windows: 14/20, the `Body` style of the type ramp of Fluent 2.
/// - Linux: 11 points, 44/3 logical pixels, in the line height of the
///   font: the interface font of GNOME and of Ubuntu, which the
///   `bodyMedium` of Yaru gives at 14.66.
/// - A browser: 16/24, the `medium` size every browser gives a page, with
///   the line spacing of one and a half the WCAG asks a paragraph for
///   (success criterion 1.4.8).
///
/// ```dart
/// DefaultFont.of(family: PlatformFamily.mobile, platform: DevicePlatform.ios); // 17/22
/// ```
@internal
final class DefaultFont {
  static const Font _ios = Font(size: 17, weight: FontWeight.w400, height: 22 / 17, letterSpacing: -0.43);
  static const Font _android = Font(size: 14, weight: FontWeight.w400, height: 20 / 14, letterSpacing: 0.25);
  static const Font _macos = Font(size: 13, weight: FontWeight.w400, height: 16 / 13, letterSpacing: 0);
  static const Font _windows = Font(size: 14, weight: FontWeight.w400, height: 20 / 14, letterSpacing: 0);
  static const Font _linux = Font(size: 44 / 3, weight: FontWeight.w400, height: null, letterSpacing: 0);
  static const Font _web = Font(size: 16, weight: FontWeight.w400, height: 24 / 16, letterSpacing: 0);

  const DefaultFont._();

  /// The body text of [family] on [platform], in the family of the theme
  /// the root of the app shows.
  static TextStyle of({required PlatformFamily family, required DevicePlatform platform}) => switch (family) {
    PlatformFamily.mobile => platform.isApple ? _ios : _android,
    PlatformFamily.desktop => switch (platform) {
      DevicePlatform.macos || DevicePlatform.ios => _macos,
      DevicePlatform.windows || DevicePlatform.android => _windows,
      DevicePlatform.linux => _linux,
    },
    PlatformFamily.web => _web,
  }.style;
}
