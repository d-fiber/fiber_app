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

/// The theme of a desktop app, for macOS, Windows and Linux computers.
///
/// An app made for computers imports this library in the files of its
/// theme, `lib/gen/theme/`, and no other theme library: it only sees
/// the sizes made for a mouse, which Fiber fits to macOS, Windows or Linux
/// as the app runs on one, and a `ThemeFont` that takes a `Font` for
/// `macos`, `windows` and `linux`, or one for the three with
/// `ThemeFont.all`, and never one for a phone. The names are the
/// same in every theme library, `BaseTheme`, `BaseColors`, `BaseFonts`,
/// `ThemeFont`, `BaseInteraction` and the others, so a screen reads
/// `Theme` the same way whatever the devices. `fiber create --family desktop` writes the import,
/// and records the family in the `pubspec.yaml` of the app, which the lint
/// `theme_of_project_family` reads.
///
/// ```dart
/// import 'package:fiber_app/fiber_app.dart';
/// import 'package:fiber_app/theme/desktop.dart';
///
/// final class Fonts extends BaseFonts {
///   const Fonts();
///
///   @override
///   ThemeFontFamily get family => FontFamily.inter;
///
///   TextStyle get body1 =>
///       const ThemeFont.all(Font(size: 13, weight: FontWeight.w400, height: 16 / 13, letterSpacing: 0)).style;
///
///   // Every other style of the scale.
/// }
/// ```
///
/// It also gives `FamilyIcons`, the icons the app draws, each a `ThemeIcon`
/// with a Cupertino glyph for macOS, a Fluent glyph for Windows and a Yaru
/// glyph for Linux, and a scale measured for each; an icon one of the
/// three cannot draw is not there. The generated `Icon` has one
/// constructor per icon, such as `Icon.heartFill()`, drawn at the `standard`
/// size of `BaseIconSizes`, 16, unless the screen gives a size.
///
/// The names of Flutter that a `ThemeChangeAnimation.custom` draws the
/// change of mode with, such as `ClipRect`, `Align`, `Transform` and
/// `Curves`, come from `fiber_app.dart`, with the rest of Flutter.
library;

export 'package:fiber_app/src/app/theme/desktop/base_fonts.dart';
export 'package:fiber_app/src/app/theme/desktop/base_icon_sizes.dart';
export 'package:fiber_app/src/app/theme/desktop/base_interaction.dart';
export 'package:fiber_app/src/app/theme/desktop/base_theme.dart';
export 'package:fiber_app/src/app/theme/desktop/desktop_style.dart';
export 'package:fiber_app/src/app/theme/desktop/family_icons.g.dart';
export 'package:fiber_app/src/app/theme/desktop/theme_font.dart';
export 'package:fiber_app/src/app/theme/desktop/theme_icon.dart';
export 'package:fiber_app/src/app/theme/theme_parts.dart';
