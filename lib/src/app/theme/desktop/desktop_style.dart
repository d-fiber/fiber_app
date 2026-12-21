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

/// A value of a generated widget of a desktop app, written for macOS, for
/// Windows and for Linux, such as the style of a switch.
///
/// The widgets the Fiber CLI generates into `lib/gen/widgets/` give each
/// style that differs between the three systems through it, so one build
/// serves all three and follows the system `AppRoot` adapts to, as
/// `ThemeFont` does for the styles of text:
///
/// ```dart
/// static SwitchStyle standard() =>
///     DesktopStyle<SwitchStyle>(macos: _macosStandard, windows: _windowsStandard, linux: _linuxStandard).current;
/// ```
final class DesktopStyle<T> {
  /// Builds the value on a Mac.
  final T Function() macos;

  /// Builds the value on Windows.
  final T Function() windows;

  /// Builds the value on Linux.
  final T Function() linux;

  /// A value built by [macos] on a Mac, by [windows] on Windows and by
  /// [linux] on Linux.
  const DesktopStyle({required this.macos, required this.windows, required this.linux});

  /// The value on the system `AppRoot` adapts to: built by [macos] on a Mac,
  /// by [windows] on Windows, by [linux] on Linux.
  ///
  /// Read it in the `build` of a widget, so that it follows the system when
  /// `AppRoot` builds the widget again.
  T get current => switch (ShownTheme.current.platform) {
    DevicePlatform.macos || DevicePlatform.ios => macos,
    DevicePlatform.windows || DevicePlatform.android => windows,
    DevicePlatform.linux => linux,
  }();
}
