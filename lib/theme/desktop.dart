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
/// theme, `lib/src/common/theme/`, and no other theme library: it only sees
/// the scale of text and the sizes made for a mouse, which Fiber fits to
/// macOS, Windows or Linux as the app runs on one. The names are the
/// same in every theme library, `FiberTheme`, `FiberColors`, `FiberFonts`,
/// `ThemeFont`, `FiberInteraction` and the others, so a screen reads
/// `Theme` the same way whatever the devices. `fiber create --family desktop` writes the import,
/// and records the family in the `pubspec.yaml` of the app, which the lint
/// `theme_of_project_family` reads.
///
/// ```dart
/// import 'package:fiber_app/fiber_app.dart';
/// import 'package:fiber_app/theme/desktop.dart';
///
/// final class Fonts extends FiberFonts {
///   const Fonts();
///
///   @override
///   ThemeFontFamily get family => FontFamily.inter;
///
///   @override
///   TextStyle get body1 => styleOf(const ThemeFont(size: 13, height: 16 / 13));
///
///   // Every other style of the scale.
/// }
/// ```
///
/// It also shows the few names of Flutter that a
/// `ThemeChangeAnimation.custom` draws the change of mode with, such as
/// `ClipRect`, `Align`, `Transform` and `Curves`.
library;

export 'package:fiber_app/src/app/theme/colors/fiber_colors.dart';
export 'package:fiber_app/src/app/theme/colors/theme_color.dart';
export 'package:fiber_app/src/app/theme/desktop/fiber_fonts.dart';
export 'package:fiber_app/src/app/theme/desktop/fiber_interaction.dart';
export 'package:fiber_app/src/app/theme/desktop/fiber_theme.dart';
export 'package:fiber_app/src/app/theme/fonts/font_family.dart';
export 'package:fiber_app/src/app/theme/fonts/theme_font.dart';
export 'package:fiber_app/src/app/theme/fonts/theme_font_family.dart';
export 'package:fiber_app/src/app/theme/scales/fiber_durations.dart';
export 'package:fiber_app/src/app/theme/scales/fiber_radii.dart';
export 'package:fiber_app/src/app/theme/scales/fiber_spacing.dart';
export 'package:fiber_app/src/app/theme/theme_change_animation.dart';
export 'package:fiber_app/src/app/theme/theme_change_frame.dart';
export 'package:flutter/widgets.dart'
    show
        Align,
        Alignment,
        ClipOval,
        ClipPath,
        ClipRect,
        Curve,
        Curves,
        CustomClipper,
        Offset,
        Opacity,
        Path,
        Rect,
        Size,
        Transform;
