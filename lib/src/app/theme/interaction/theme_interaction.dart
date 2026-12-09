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
import 'package:fiber_app/src/app/theme/colors/theme_color.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// How the controls of a screen answer the user, as `context.theme`
/// gives it: their smallest size, the colors laid over them when they are
/// pressed, hovered or focused, and the thickness of the scroll bars.
///
/// An app writes the interaction of its family: a [MobileInteraction], a
/// [DesktopInteraction] or a [WebInteraction], since a finger, a mouse and
/// a page do not ask for the same:
///
/// ```dart
/// final interaction = context.theme.interaction;
/// SizedBox.square(dimension: interaction.minTarget, child: icon);
/// ColoredBox(color: isHovered ? interaction.hovered : const Color(0x00000000), child: row);
/// ```
final class ThemeInteraction {
  /// The smallest side of a control the user taps or clicks, in logical
  /// pixels: 48 on Android, 44 on iOS, 28 to 32 on a computer.
  final double minTarget;

  /// The thickness of a scroll bar, in logical pixels.
  final double scrollbarThickness;

  /// Whether the user points with a mouse, which hovers over the controls
  /// before clicking them: on a computer and in a browser.
  final bool hasPointer;

  /// The color laid over a control while it is pressed.
  final Color pressed;

  /// The color laid over a control while the mouse is over it.
  final Color hovered;

  /// The color laid over a control that has the focus of the keyboard.
  final Color focused;

  const ThemeInteraction._({
    required this.minTarget,
    required this.scrollbarThickness,
    required this.hasPointer,
    required this.pressed,
    required this.hovered,
    required this.focused,
  });
}

/// How the controls of an app answer the user, written for its family.
///
/// The colors are the color of the brand, faded, unless given: 16% when
/// pressed, 8% when hovered and 12% when focused.
sealed class PlatformInteraction {
  final ThemeColor? _pressed;
  final ThemeColor? _hovered;
  final ThemeColor? _focused;
  final double _scrollbarThickness;

  const PlatformInteraction._({
    required this._pressed,
    required this._hovered,
    required this._focused,
    required this._scrollbarThickness,
  });

  /// Whether the user of this family points with a mouse.
  bool get _hasPointer;

  /// The smallest side of a control on [platform].
  double _minTargetOn(FiberPlatform platform);

  /// This interaction on [platform], [darkness] of the way from the light
  /// mode to the dark mode, for a brand of [brand].
  @internal
  ThemeInteraction resolve({required FiberPlatform platform, required double darkness, required ThemeColor brand}) =>
      ThemeInteraction._(
        minTarget: _minTargetOn(platform),
        scrollbarThickness: _scrollbarThickness,
        hasPointer: _hasPointer,
        pressed: (_pressed ?? brand.withOpacity(0.16)).resolve(darkness),
        hovered: (_hovered ?? brand.withOpacity(0.08)).resolve(darkness),
        focused: (_focused ?? brand.withOpacity(0.12)).resolve(darkness),
      );
}

/// How the controls of a mobile app answer a finger.
///
/// Every value has a default: a control is at least 48 pixels on Android
/// and 44 on iOS, as each system asks, and the scroll bars are 4 pixels
/// thin. A finger does not hover, so the hovered color only shows with the
/// pointer of a tablet.
///
/// ```dart
/// const MobileInteraction(pressed: ThemeColor.both(Color(0x29000000)));
/// ```
base class MobileInteraction extends PlatformInteraction {
  /// The smallest side of a control on Android.
  final double androidTarget;

  /// The smallest side of a control on iOS.
  final double iosTarget;

  /// The interaction of a mobile app, each value with its default.
  const MobileInteraction({
    this.androidTarget = 48,
    this.iosTarget = 44,
    ThemeColor? pressed,
    ThemeColor? focused,
    double scrollbarThickness = 4,
  }) : super._(pressed: pressed, hovered: null, focused: focused, scrollbarThickness: scrollbarThickness);

  @override
  bool get _hasPointer => false;

  @override
  double _minTargetOn(FiberPlatform platform) => platform.isApple ? iosTarget : androidTarget;
}

/// How the controls of a desktop app answer a mouse and a keyboard.
///
/// Every value has a default: a control is at least 28 pixels on macOS and
/// 32 on Windows and Linux, denser than on a phone, and the scroll bars are
/// 8 pixels thick.
///
/// ```dart
/// const DesktopInteraction(hovered: ThemeColor(light: Color(0x0F000000), dark: Color(0x14FFFFFF)));
/// ```
base class DesktopInteraction extends PlatformInteraction {
  /// The smallest side of a control on macOS.
  final double macosTarget;

  /// The smallest side of a control on Windows and Linux.
  final double target;

  /// The interaction of a desktop app, each value with its default.
  const DesktopInteraction({
    this.macosTarget = 28,
    this.target = 32,
    ThemeColor? pressed,
    ThemeColor? hovered,
    ThemeColor? focused,
    double scrollbarThickness = 8,
  }) : super._(pressed: pressed, hovered: hovered, focused: focused, scrollbarThickness: scrollbarThickness);

  @override
  bool get _hasPointer => true;

  @override
  double _minTargetOn(FiberPlatform platform) => platform.isApple ? macosTarget : target;
}

/// How the controls of a web app answer a mouse, a keyboard or a finger.
///
/// Every value has a default: a control is at least 40 pixels, between a
/// computer and a phone since a page opens on both, and the scroll bars are
/// 8 pixels thick.
///
/// ```dart
/// const WebInteraction(target: 44);
/// ```
base class WebInteraction extends PlatformInteraction {
  /// The smallest side of a control.
  final double target;

  /// The interaction of a web app, each value with its default.
  const WebInteraction({
    this.target = 40,
    ThemeColor? pressed,
    ThemeColor? hovered,
    ThemeColor? focused,
    double scrollbarThickness = 8,
  }) : super._(pressed: pressed, hovered: hovered, focused: focused, scrollbarThickness: scrollbarThickness);

  @override
  bool get _hasPointer => true;

  @override
  double _minTargetOn(FiberPlatform platform) => target;
}
