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

/// The part of the theme every family of devices shares, which each theme
/// library exports next to its own `FiberTheme`, `FiberFonts` and
/// `FiberInteraction`: the colors, the fonts and their families, the
/// scales, the change of mode, and the few names of Flutter that a
/// `ThemeChangeAnimation.custom` draws the change with.
library;

export 'package:fiber_app/src/app/theme/change/theme_change_animation.dart';
export 'package:fiber_app/src/app/theme/change/theme_change_frame.dart';
export 'package:fiber_app/src/app/theme/colors/fiber_action_colors.dart';
export 'package:fiber_app/src/app/theme/colors/fiber_background_colors.dart';
export 'package:fiber_app/src/app/theme/colors/fiber_colors.dart';
export 'package:fiber_app/src/app/theme/colors/fiber_feedback_colors.dart';
export 'package:fiber_app/src/app/theme/colors/fiber_navigation_colors.dart';
export 'package:fiber_app/src/app/theme/colors/fiber_outline_colors.dart';
export 'package:fiber_app/src/app/theme/colors/fiber_shadow_colors.dart';
export 'package:fiber_app/src/app/theme/colors/fiber_surface_colors.dart';
export 'package:fiber_app/src/app/theme/colors/fiber_text_colors.dart';
export 'package:fiber_app/src/app/theme/colors/theme_color.dart';
export 'package:fiber_app/src/app/theme/fonts/font_family.dart';
export 'package:fiber_app/src/app/theme/fonts/theme_font.dart';
export 'package:fiber_app/src/app/theme/fonts/theme_font_family.dart';
export 'package:fiber_app/src/app/theme/scales/fiber_durations.dart';
export 'package:fiber_app/src/app/theme/scales/fiber_radii.dart';
export 'package:fiber_app/src/app/theme/scales/fiber_spacing.dart';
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
