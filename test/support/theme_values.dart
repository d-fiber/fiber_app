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

import 'package:fiber_app/src/app/theme/colors/fiber_action_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_background_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_feedback_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_navigation_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_outline_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_shadow_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_surface_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_text_colors.dart';
import 'package:fiber_app/src/app/theme/colors/theme_color.dart';
import 'package:fiber_app/src/app/theme/scales/fiber_radii.dart';
import 'package:fiber_app/src/app/theme/scales/fiber_spacing.dart';
import 'package:flutter/painting.dart';

/// Every color of a theme, written out as `fiber create` writes them, for a
/// test that overrides only the colors it checks.
base class TestColors extends FiberColors {
  const TestColors();

  @override
  FiberActionColors get action => const TestActionColors();

  @override
  FiberBackgroundColors get background => const TestBackgroundColors();

  @override
  FiberTextColors get text => const TestTextColors();

  @override
  FiberFeedbackColors get feedback => const TestFeedbackColors();

  @override
  FiberOutlineColors get outline => const TestOutlineColors();

  @override
  FiberShadowColors get shadow => const TestShadowColors();

  @override
  FiberSurfaceColors get surface => const TestSurfaceColors();

  @override
  FiberNavigationColors get navigation => const TestNavigationColors();
}

base class TestActionColors extends FiberActionColors {
  const TestActionColors();

  @override
  Color get primary => const ThemeColor(light: Color(0xFFFA062B), dark: Color(0xFFFA062B)).color;

  @override
  Color get onPrimary => const ThemeColor(light: Color(0xFFFFFFFF), dark: Color(0xFFFFFFFF)).color;

  @override
  Color get link => const ThemeColor(light: Color(0xFF1680D1), dark: Color(0xFF1680D1)).color;

  @override
  Color get highlight => primary.withAlpha(125);
}

base class TestBackgroundColors extends FiberBackgroundColors {
  const TestBackgroundColors();

  @override
  Color get primary => const ThemeColor(light: Color(0xFFF2F1F6), dark: Color(0xFF0B0B0C)).color;

  @override
  Color get secondary => const ThemeColor(light: Color(0xFFFCFAFC), dark: Color(0xFF252525)).color;
}

base class TestTextColors extends FiberTextColors {
  const TestTextColors();

  @override
  Color get primary => const ThemeColor(light: Color(0xFF1C1D27), dark: Color(0xFFF1F2F4)).color;

  @override
  Color get secondary => const ThemeColor(light: Color(0xFF797979), dark: Color(0xB3F1F2F4)).color;

  @override
  Color get tertiary => const ThemeColor(light: Color(0xFFCDCCCE), dark: Color(0xFF5A5960)).color;

  @override
  Color get placeholder => const ThemeColor(light: Color(0xFF8B8B90), dark: Color(0xFF7D7D80)).color;
}

base class TestFeedbackColors extends FiberFeedbackColors {
  const TestFeedbackColors();

  @override
  Color get error => const ThemeColor(light: Color(0xFFE34F45), dark: Color(0xFFE34F45)).color;

  @override
  Color get success => const ThemeColor(light: Color(0xFF34C175), dark: Color(0xFF34C175)).color;

  @override
  Color get warning => const ThemeColor(light: Color(0xFFFD7F2B), dark: Color(0xFFFD7F2B)).color;

  @override
  Color get info => const ThemeColor(light: Color(0xFF007AFF), dark: Color(0xFF5AC8FA)).color;
}

base class TestOutlineColors extends FiberOutlineColors {
  const TestOutlineColors();

  @override
  Color get border => const ThemeColor(light: Color(0xFFDCDEDE), dark: Color(0xFF333333)).color;

  @override
  Color get separator => const ThemeColor(light: Color(0x6696969C), dark: Color(0xFF2B303B)).color;
}

base class TestShadowColors extends FiberShadowColors {
  const TestShadowColors();

  @override
  Color get primary => const ThemeColor(light: Color(0x32000000), dark: Color(0x32000000)).color;

  @override
  Color get secondary => const ThemeColor(light: Color(0x1A000000), dark: Color(0x00000000)).color;
}

base class TestSurfaceColors extends FiberSurfaceColors {
  const TestSurfaceColors();

  @override
  Color get section => const ThemeColor(light: Color(0xFFFFFFFF), dark: Color(0xFF1C1C1E)).color;

  @override
  Color get fill => const ThemeColor(light: Color(0x1E767680), dark: Color(0x3D767680)).color;

  @override
  Color get inactive => const ThemeColor(light: Color(0xFFBBBCC1), dark: Color(0xFFBBBCC1)).color;
}

base class TestNavigationColors extends FiberNavigationColors {
  const TestNavigationColors();

  @override
  Color get topBar => const ThemeColor(light: Color(0xFFFCFAFC), dark: Color(0xFF252525)).color;

  @override
  Color get bottomBar => const ThemeColor(light: Color(0xFFFCFAFC), dark: Color(0xFF252525)).color;
}

/// Every space of a theme, written out as `fiber create` writes them.
base class TestSpacing extends FiberSpacing {
  const TestSpacing();

  @override
  double get none => 0;

  @override
  double get tiny => 4;

  @override
  double get extraSmall => 8;

  @override
  double get small => 12;

  @override
  double get medium => 16;

  @override
  double get large => 24;

  @override
  double get extraLarge => 32;

  @override
  double get huge => 40;

  @override
  double get massive => 64;

  @override
  double get padding => 10;

  @override
  double get pagePadding => 16;
}

/// Every radius of a theme, written out as `fiber create` writes them.
base class TestRadii extends FiberRadii {
  const TestRadii();

  @override
  double get small => 4;

  @override
  double get medium => 8;

  @override
  double get large => 16;

  @override
  double get full => 999;
}
