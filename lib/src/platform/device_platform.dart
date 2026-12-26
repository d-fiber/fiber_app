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

import 'package:flutter/foundation.dart';

/// The system a Fiber app behaves like: how it scrolls, which keys it
/// answers and how its pages fly their heroes.
///
/// A Fiber app runs on five systems, and each one has its own habits: a
/// list bounces on iOS and stops on Android, a Mac scrolls with ⌘↓ where a
/// PC uses Ctrl+↓. `RootWidgetsApp` reads the system once and adapts to it,
/// so that a screen is written once.
///
/// In a browser, the system is the one of the visitor: an iPhone or an iPad
/// gets [ios], even when Safari on the iPad says it runs on a Mac, a Mac
/// gets [macos], a PC [windows] or [linux], an Android phone [android].
///
/// ```dart
/// final platform = DevicePlatform.current; // DevicePlatform.macos on a Mac
/// if (platform.isDesktop) {
///   // Show the keyboard shortcut next to the button.
/// }
/// ```
enum DevicePlatform {
  /// Android phones and tablets.
  android(target: TargetPlatform.android, isDesktop: false, isApple: false),

  /// iPhones and iPads.
  ios(target: TargetPlatform.iOS, isDesktop: false, isApple: true),

  /// Macs.
  macos(target: TargetPlatform.macOS, isDesktop: true, isApple: true),

  /// PCs running Windows.
  windows(target: TargetPlatform.windows, isDesktop: true, isApple: false),

  /// PCs running Linux, GNOME and KDE alike.
  linux(target: TargetPlatform.linux, isDesktop: true, isApple: false);

  /// The platform Flutter names for this system, the one its own widgets
  /// adapt to.
  final TargetPlatform target;

  /// Whether the system is a computer driven by a mouse or a trackpad and a
  /// keyboard: [macos], [windows] and [linux].
  final bool isDesktop;

  /// Whether the system is one of Apple, whose shortcuts use ⌘ rather than
  /// Ctrl: [ios] and [macos].
  final bool isApple;

  const DevicePlatform({required this.target, required this.isDesktop, required this.isApple});

  /// The system the app runs on, or the one of the visitor in a browser.
  ///
  /// A test sets `debugDefaultTargetPlatformOverride` to change it.
  static DevicePlatform get current => DevicePlatform.of(defaultTargetPlatform);

  /// The system of a [TargetPlatform] of Flutter.
  ///
  /// Fuchsia, which no Fiber app targets, behaves like [android], as it
  /// does in Flutter.
  ///
  /// ```dart
  /// DevicePlatform.of(TargetPlatform.iOS); // DevicePlatform.ios
  /// ```
  static DevicePlatform of(TargetPlatform target) => switch (target) {
    TargetPlatform.android || TargetPlatform.fuchsia => android,
    TargetPlatform.iOS => ios,
    TargetPlatform.macOS => macos,
    TargetPlatform.windows => windows,
    TargetPlatform.linux => linux,
  };
}
