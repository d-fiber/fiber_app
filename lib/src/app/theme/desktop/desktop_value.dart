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

/// A value of a desktop app written for macOS, for Windows and for Linux,
/// such as a space of the theme or the style of a generated widget, picked
/// at run time for the system the app shows.
///
/// The design of the app gives every value once per system. When the three
/// are the same, the generated code writes the value alone; when they
/// differ, it writes all three in a constant [DesktopValue] and reads
/// [current] where the value is used, so that one build serves the three
/// systems and follows the one `Desktop` adapts to, or the one a test sets
/// with `debugDefaultTargetPlatformOverride`.
///
/// A value of the theme is read in a getter of its part, which stays
/// constant:
///
/// ```dart
/// final class Radii extends BaseRadii {
///   const Radii();
///
///   double get medium => const DesktopValue<double>(macos: 10, windows: 4, linux: 6).current;
/// }
/// ```
///
/// A style that reads other values of the theme, which are not constants,
/// is written as one function per system, and [current] gives the function
/// to call:
///
/// ```dart
/// static SwitchStyle standard() => const DesktopValue<SwitchStyle Function()>(
///   macos: _macosStandard,
///   windows: _windowsStandard,
///   linux: _linuxStandard,
/// ).current();
/// ```
final class DesktopValue<T> {
  /// The value on a Mac.
  final T macos;

  /// The value on Windows.
  final T windows;

  /// The value on Linux.
  final T linux;

  /// A value that is [macos] on a Mac, [windows] on Windows and [linux] on
  /// Linux.
  const DesktopValue({required this.macos, required this.windows, required this.linux});

  /// The value on the system `Desktop` adapts to: [macos] on a Mac, [windows]
  /// on Windows, [linux] on Linux. A preview that shows the app as iOS gets
  /// [macos], and one that shows it as Android gets [windows].
  ///
  /// Read it in the `build` of a widget, or in a getter the widget reads
  /// there, so that it follows the system when `Desktop` builds the widget
  /// again.
  T get current => switch (ShownTheme.current.platform) {
    DevicePlatform.macos || DevicePlatform.ios => macos,
    DevicePlatform.windows || DevicePlatform.android => windows,
    DevicePlatform.linux => linux,
  };
}
