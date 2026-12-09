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
import 'package:fiber_app/src/app/theme/fonts/theme_font.dart';
import 'package:fiber_parity/parity.dart';
import 'package:flutter/foundation.dart';

/// A style of text of the theme, written for each system of the family of
/// the app, as a color of the theme is written for each mode.
///
/// Each family has its own: a [MobileFont] for Android and iOS, a
/// [DesktopFont] for macOS, Windows and Linux, and a [WebFont] for the
/// browsers. The fonts of a theme take the one of their family, so a
/// mobile app cannot be given the style of a Mac by mistake.
sealed class PlatformFont with Parity {
  const PlatformFont();

  /// This style, two weights heavier on every system.
  PlatformFont get strong;

  /// The style on [platform], or on the closest system of the family when
  /// the app runs outside it, such as a mobile app in a test on a Mac.
  @internal
  ThemeFont on(FiberPlatform platform);
}

/// A style of text of a mobile app: one for Android, one for iOS.
///
/// iOS sets its texts a little larger and tighter than Android. Most
/// styles are the same on both, and [MobileFont.all] writes them once:
///
/// ```dart
/// const MobileFont.all(ThemeFont(size: 28, weight: FontWeight.w700));
/// const MobileFont(
///   android: ThemeFont(size: 16, weight: FontWeight.w400),
///   ios: ThemeFont(size: 17, weight: FontWeight.w400, letterSpacing: -0.4),
/// );
/// ```
final class MobileFont extends PlatformFont {
  /// The style on Android.
  final ThemeFont android;

  /// The style on iOS, iPhones and iPads.
  final ThemeFont ios;

  /// A style with one value on Android and another on iOS.
  const MobileFont({required this.android, required this.ios});

  /// A style that is [font] on both systems.
  const MobileFont.all(ThemeFont font) : android = font, ios = font;

  @override
  MobileFont get strong => MobileFont(android: android.strong, ios: ios.strong);

  @override
  ThemeFont on(FiberPlatform platform) => platform.isApple ? ios : android;

  @override
  void props(ParityProps props) => props
    ..value('android', android)
    ..value('ios', ios);
}

/// A style of text of a desktop app: one for macOS, one for Windows and
/// one for Linux.
///
/// macOS sets its texts smaller than Windows and Linux. Most styles are
/// the same on the three, and [DesktopFont.all] writes them once:
///
/// ```dart
/// const DesktopFont.all(ThemeFont(size: 24, weight: FontWeight.w700));
/// const DesktopFont(
///   macos: ThemeFont(size: 13, weight: FontWeight.w400),
///   windows: ThemeFont(size: 14, weight: FontWeight.w400),
///   linux: ThemeFont(size: 14, weight: FontWeight.w400),
/// );
/// ```
final class DesktopFont extends PlatformFont {
  /// The style on macOS.
  final ThemeFont macos;

  /// The style on Windows.
  final ThemeFont windows;

  /// The style on Linux.
  final ThemeFont linux;

  /// A style with one value on each computer.
  const DesktopFont({required this.macos, required this.windows, required this.linux});

  /// A style that is [font] on the three systems.
  const DesktopFont.all(ThemeFont font) : macos = font, windows = font, linux = font;

  @override
  DesktopFont get strong => DesktopFont(macos: macos.strong, windows: windows.strong, linux: linux.strong);

  @override
  ThemeFont on(FiberPlatform platform) => switch (platform) {
    FiberPlatform.macos || FiberPlatform.ios => macos,
    FiberPlatform.windows || FiberPlatform.android => windows,
    FiberPlatform.linux => linux,
  };

  @override
  void props(ParityProps props) => props
    ..value('macos', macos)
    ..value('windows', windows)
    ..value('linux', linux);
}

/// A style of text of a web app: one for every browser.
///
/// A page looks the same in every browser, so a web app writes each style
/// once:
///
/// ```dart
/// const WebFont(ThemeFont(size: 16, weight: FontWeight.w400));
/// ```
final class WebFont extends PlatformFont {
  /// The style in every browser.
  final ThemeFont font;

  /// A style that is [font] in every browser.
  const WebFont(this.font);

  @override
  WebFont get strong => WebFont(font.strong);

  @override
  ThemeFont on(FiberPlatform platform) => font;

  @override
  void props(ParityProps props) => props.value('font', font);
}
