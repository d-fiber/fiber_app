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
import 'package:flutter/foundation.dart';

/// The kind of device a Fiber app is made for: phones and tablets,
/// computers, or browsers.
///
/// A project is made for one family, chosen when `fiber create` asks for
/// it and kept under `fiber: family:` in the `pubspec.yaml` of the app: its
/// theme comes from the library of that family, such as
/// `package:fiber_app/mobile.dart`, and adapts to each system of the
/// family, such as the fonts of Android and of iOS. A Fiber capability
/// ships for a family only when it works on every system of it.
///
/// ```dart
/// if (PlatformFamily.current == PlatformFamily.desktop) {
///   // Show the keyboard shortcut next to the button.
/// }
/// ```
enum PlatformFamily {
  /// Android and iOS phones and tablets, driven by touch.
  mobile(
    platforms: <DevicePlatform>[DevicePlatform.android, DevicePlatform.ios],
    isPointerUsed: false,
    appleMinTarget: 44,
    otherMinTarget: 48,
  ),

  /// macOS, Windows and Linux computers, driven by a mouse and a keyboard.
  desktop(
    platforms: <DevicePlatform>[DevicePlatform.macos, DevicePlatform.windows, DevicePlatform.linux],
    isPointerUsed: true,
    appleMinTarget: 28,
    otherMinTarget: 32,
  ),

  /// Chromium, Firefox and Safari browsers, on any of the systems.
  web(platforms: DevicePlatform.values, isPointerUsed: true, appleMinTarget: 40, otherMinTarget: 40);

  /// The systems of this family.
  final List<DevicePlatform> platforms;

  /// Whether the user of this family points with a mouse, which hovers over
  /// the controls before clicking them: a computer, and a page, mostly used
  /// with a mouse.
  @internal
  final bool isPointerUsed;

  /// The smallest side of a control on a system of Apple, as its
  /// guidelines give it.
  final double _appleMinTarget;

  /// The smallest side of a control on the other systems.
  final double _otherMinTarget;

  const PlatformFamily({
    required this.platforms,
    required this.isPointerUsed,
    required this._appleMinTarget,
    required this._otherMinTarget,
  });

  /// The family the app runs in: [web] in a browser, else the family of
  /// [DevicePlatform.current].
  static PlatformFamily get current => kIsWeb ? web : of(DevicePlatform.current);

  /// The family of an app that runs outside a browser on [platform].
  static PlatformFamily of(DevicePlatform platform) => platform.isDesktop ? desktop : mobile;

  /// The smallest side of a control the user taps or clicks on [platform],
  /// in logical pixels, as the guidelines of the system ask: 44 on iOS and
  /// 48 on Android, 28 on macOS and 32 on Windows and Linux, and 40 in
  /// every browser, large enough for a finger and dense enough for a mouse.
  @internal
  double minTargetOn(DevicePlatform platform) => platform.isApple ? _appleMinTarget : _otherMinTarget;
}
