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
import 'package:fiber_app/src/app/platform/fiber_platform_family.dart';
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:flutter/foundation.dart';

/// The sizes of the icons of a theme, in logical pixels, and [standard],
/// the size of an icon that gives none.
///
/// Each theme library names it `FiberIconSizes`, since a finger, a mouse
/// and a page do not read an icon at the same size. The app extends it
/// with its group of icon sizes in `lib/src/common/theme/sizes.dart`,
/// where `fiber create` writes a scale from `small` to `large`. Fiber gives
/// [standard] itself, as the guidelines of the system the app runs on draw
/// an icon, and the generated `Icon` draws at it unless a screen gives a
/// size: the app writes it only to draw every icon at a size of its own,
/// as a plain getter, with no `@override`.
abstract base class FamilyIconSizes {
  final FiberPlatformFamily _family;

  /// The icon sizes of a family of devices, whose guidelines give
  /// [standard].
  const FamilyIconSizes(this._family);

  /// The size of an icon that gives none, the size the generated `Icon`
  /// draws at. Unless the app writes its own, it is the size the system the
  /// app runs on draws its icons at:
  ///
  /// - Android: 24, the size of the icons of Material Design, in the icons
  ///   guidelines of Material 3.
  /// - iOS: 22, the size the Human Interface Guidelines give the glyphs of
  ///   a navigation bar and of a toolbar.
  /// - macOS: 16, the small icon of a sidebar in the Human Interface
  ///   Guidelines, the size of a symbol beside the 13 points of the body
  ///   text of macOS.
  /// - Windows: 16, the size the controls of WinUI draw the Segoe Fluent
  ///   Icons at, such as the buttons of a command bar.
  /// - Linux: 16, the size the symbolic icons of GNOME are drawn for, in
  ///   the GNOME Human Interface Guidelines.
  /// - A browser: 24, the size of Material Symbols and of Lucide, the icons
  ///   of the web, on every system.
  double get standard => switch (_family) {
    FiberPlatformFamily.mobile => platform.isApple ? 22 : 24,
    FiberPlatformFamily.desktop => 16,
    FiberPlatformFamily.web => 24,
  };

  /// The system `FiberApp` adapts to, which gives [standard].
  @protected
  FiberPlatform get platform => ShownTheme.current.platform;
}
