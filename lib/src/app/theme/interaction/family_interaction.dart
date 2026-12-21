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
import 'package:fiber_app/src/app/platform/platform_family.dart';
import 'package:fiber_app/src/app/theme/core/shown_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// How the controls of a screen answer the user: their smallest size, the
/// colors laid over them when they are pressed, hovered or focused, and the
/// thickness of the scroll bars.
///
/// Each family library names it `BaseInteraction`, since a finger, a mouse
/// and a page do not ask for the same. Fiber asks for no value: the colors
/// are transparent and the scroll bars follow the guidelines of the system
/// the app runs on until the app writes its own, as plain getters with no
/// `@override`, often the color of the brand faded with [brandAt]. Fiber
/// works out [minTarget] and [isPointerUsed] from the system the app runs on:
/// they follow the guidelines of each system, and the app never writes
/// them.
abstract base class FamilyInteraction {
  final PlatformFamily _family;

  /// The interaction of a family of devices, whose guidelines give
  /// [minTarget] and [isPointerUsed].
  const FamilyInteraction(this._family);

  /// The thickness of a scroll bar, in logical pixels: the root of the app draws the
  /// scroll bars of the lists of a computer at it, and gives it to the
  /// `Scrollbar` of Material.
  ///
  /// Unless the app writes its own, it is the thumb of the scroll bars of
  /// the system the app runs on, a browser following the system under it:
  ///
  /// - Android and iOS: 4, the `scrollbarSize` of an Android view, 4 dp,
  ///   near the 3 points of the scroll indicator of iOS.
  /// - macOS: 7, the thumb of the overlay scroller of AppKit at rest, which
  ///   grows to 11 under the mouse.
  /// - Windows: 8, the `ScrollBarVerticalThumbMinWidth` of the scroll bar of
  ///   WinUI, which grows to its `ScrollBarSize` of 12 under the mouse.
  /// - Linux: 8, the slider of the scroll bars of libadwaita, the GTK theme
  ///   of GNOME, under the mouse.
  double get scrollbarThickness => switch (platform) {
    DevicePlatform.android || DevicePlatform.ios => 4,
    DevicePlatform.macos => 7,
    DevicePlatform.windows || DevicePlatform.linux => 8,
  };

  /// The smallest side of a control the user taps or clicks, in logical
  /// pixels, as the system the app runs on asks for it: 48 on Android, 44
  /// on iOS, 28 on macOS, 32 on Windows and Linux, and 40 in a browser.
  @nonVirtual
  double get minTarget => _family.minTargetOn(platform);

  /// Whether the user points with a mouse, which hovers over the controls
  /// before clicking them: on a computer and in a browser, not on a phone.
  @nonVirtual
  bool get isPointerUsed => _family.isPointerUsed;

  /// The color laid over a control while it is pressed, which the root of the app
  /// gives the widgets of Material as their highlight and their splash:
  /// none unless the app writes its own.
  Color get pressed => const Color(0x00000000);

  /// The color laid over a control while the mouse is over it, which
  /// The root of the app gives the widgets of Material as their hover color: none
  /// unless the app writes its own.
  Color get hovered => const Color(0x00000000);

  /// The color laid over a control that has the focus of the keyboard,
  /// which the root of the app gives the widgets of Material as their focus color:
  /// none unless the app writes its own.
  Color get focused => const Color(0x00000000);

  /// The system the root of the app adapts to, which gives [minTarget] and
  /// [scrollbarThickness].
  @protected
  DevicePlatform get platform => ShownTheme.current.platform;

  /// The color of the brand, the `primary` of the action colors, at
  /// [opacity] times its own opacity, in the mode on screen:
  ///
  /// ```dart
  /// Color get pressed => brandAt(0.16);
  /// ```
  @protected
  Color brandAt(double opacity) {
    final brand = ShownTheme.current.brand;
    return brand.withValues(alpha: brand.a * opacity);
  }
}
