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

import 'package:fiber_app/src/app/platform/device_platform.dart';
import 'package:fiber_app/src/app/theme/core/shown_theme.dart';
import 'package:fiber_app/src/widgets/icon/family_icon.dart';
import 'package:fiber_app/src/widgets/icon/icon_glyph.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// An icon drawn with the glyph of the computer it runs on: the glyph of
/// macOS on a Mac, of Windows on Windows, of Linux on Linux, each with its
/// measured scale.
///
/// `FamilyIcons` holds every icon of the catalog of desktop, and the app
/// draws them with its generated `Icon`, such as `Icon.heartFill()`. An app
/// writes one only for an icon of its own font:
///
/// ```dart
/// const ThemeIcon.all(IconGlyph(IconData(0xe001, fontFamily: 'BrandIcons'), scale: 1.2));
/// ```
final class ThemeIcon extends FamilyIcon with Parity {
  /// The glyph on Macs.
  final IconGlyph macos;

  /// The glyph on PCs running Windows.
  final IconGlyph windows;

  /// The glyph on PCs running Linux.
  final IconGlyph linux;

  /// An icon that differs between macOS, Windows and Linux.
  const ThemeIcon({required this.macos, required this.windows, required this.linux});

  /// An icon that is [glyph] on macOS, Windows and Linux.
  const ThemeIcon.all(IconGlyph glyph) : macos = glyph, windows = glyph, linux = glyph;

  /// [macos] on a Mac, [windows] on Windows, [linux] on Linux.
  @override
  IconGlyph get glyph => switch (ShownTheme.current.platform) {
    DevicePlatform.macos || DevicePlatform.ios => macos,
    DevicePlatform.windows || DevicePlatform.android => windows,
    DevicePlatform.linux => linux,
  };

  @override
  void props(ParityProps props) => props
    ..value('macos', macos)
    ..value('windows', windows)
    ..value('linux', linux);
}
