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

import 'package:fiber_app/src/theme/change/theme_change_animation.dart';
import 'package:fiber_app/src/theme/tokens/color/colors/base_action_colors.dart';
import 'package:fiber_app/src/theme/tokens/color/colors/base_background_colors.dart';
import 'package:fiber_app/src/theme/tokens/color/colors/base_colors.dart';
import 'package:fiber_app/src/theme/tokens/color/colors/base_text_colors.dart';
import 'package:fiber_app/src/theme/tokens/color/colors/theme_color.dart';
import 'package:fiber_app/src/theme/tokens/color/opacities/base_opacities.dart';
import 'package:fiber_app/src/theme/tokens/color/shadows/base_shadows.dart';
import 'package:fiber_app/src/theme/tokens/motion/easings/base_easings.dart';
import 'package:fiber_app/src/theme/tokens/motion/transitions/base_transitions.dart';
import 'package:fiber_app/src/theme/tokens/space/layout/base_layout.dart';
import 'package:fiber_app/src/theme/tokens/space/scales/base_borders.dart';
import 'package:fiber_app/src/theme/tokens/space/scales/base_radii.dart';
import 'package:fiber_app/src/theme/tokens/space/scales/base_spacing.dart';
import 'package:fiber_app/src/theme/tokens/space/sizes/base_sizes.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/painting.dart';

/// The colors Fiber asks a theme for, written out as `fiber create` writes
/// them, for a test that overrides only the colors it checks.
base class TestColors extends BaseColors {
  const TestColors();

  @override
  BaseActionColors get action => const TestActionColors();

  @override
  BaseBackgroundColors get background => const TestBackgroundColors();

  @override
  BaseTextColors get text => const TestTextColors();
}

base class TestActionColors extends BaseActionColors {
  const TestActionColors();

  @override
  Color get primary => const ThemeColor(light: Color(0xFFFA062B), dark: Color(0xFFFA062B)).color;
}

base class TestBackgroundColors extends BaseBackgroundColors {
  const TestBackgroundColors();

  @override
  Color get primary => const ThemeColor(light: Color(0xFFF2F1F6), dark: Color(0xFF0B0B0C)).color;
}

base class TestTextColors extends BaseTextColors {
  const TestTextColors();

  @override
  Color get primary => const ThemeColor(light: Color(0xFF1C1D27), dark: Color(0xFFF1F2F4)).color;
}

/// The spaces of a theme, which Fiber reads none of: a space of the app's
/// own.
base class TestSpacing extends BaseSpacing {
  const TestSpacing();

  double get medium => 16;
}

/// The radii of a theme, which Fiber reads none of: a radius of the app's
/// own.
base class TestRadii extends BaseRadii {
  const TestRadii();

  double get medium => 8;
}

/// The widths of the borders of a theme, which Fiber reads none of: a
/// width of the app's own.
base class TestBorders extends BaseBorders {
  const TestBorders();

  double get thin => 1;
}

/// The shadows of a theme, which Fiber reads none of: a shadow of the
/// app's own.
base class TestShadows extends BaseShadows {
  const TestShadows();

  List<BoxShadow> get card => const <BoxShadow>[BoxShadow(color: Color(0x1F000000), blurRadius: 3)];
}

/// The opacities of a theme, which Fiber reads none of: an opacity of the
/// app's own.
base class TestOpacities extends BaseOpacities {
  const TestOpacities();

  double get disabled => 0.38;
}

/// The sizes of a theme, which Fiber reads none of: a group of sizes of
/// the app's own.
base class TestSizes extends BaseSizes {
  const TestSizes();

  TestControlSizes get control => const TestControlSizes();
}

/// The sizes of the controls of [TestSizes].
base class TestControlSizes {
  const TestControlSizes();

  double get medium => 48;
}

/// The easings of a theme, which Fiber reads none of: an easing of the
/// app's own.
base class TestEasings extends BaseEasings {
  const TestEasings();

  Curve get standard => const Cubic(0.2, 0, 0, 1);
}

/// The layout of a theme, which Fiber reads none of: a padding of the
/// app's own.
base class TestLayout extends BaseLayout {
  const TestLayout();

  EdgeInsets get page => const EdgeInsets.all(16);
}

/// The transitions of a theme: the change of mode Fiber plays, a circle of
/// 300 milliseconds unless given.
base class TestTransitions extends BaseTransitions {
  @override
  final ThemeChangeAnimation themeChange;

  const TestTransitions({this.themeChange = const ThemeChangeAnimation.circle(duration: Duration(milliseconds: 300))});
}
