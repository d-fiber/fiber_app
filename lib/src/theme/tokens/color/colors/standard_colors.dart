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

import 'package:fiber_app/src/theme/tokens/color/colors/base_action_colors.dart';
import 'package:fiber_app/src/theme/tokens/color/colors/base_background_colors.dart';
import 'package:fiber_app/src/theme/tokens/color/colors/base_colors.dart';
import 'package:fiber_app/src/theme/tokens/color/colors/base_text_colors.dart';
import 'package:fiber_app/src/theme/tokens/color/colors/theme_color.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The colors of an app that gives no theme: a red brand on a light grey
/// background, the same values `fiber create` writes for a new app.
@internal
final class StandardColors extends BaseColors {
  /// The colors of the standard theme.
  const StandardColors();

  @override
  BaseActionColors get action => const _Action();

  @override
  BaseBackgroundColors get background => const _Background();

  @override
  BaseTextColors get text => const _Text();
}

final class _Action extends BaseActionColors {
  const _Action();

  @override
  Color get primary => const ThemeColor(light: Color(0xFFFA062B), dark: Color(0xFFFA062B)).color;
}

final class _Background extends BaseBackgroundColors {
  const _Background();

  @override
  Color get primary => const ThemeColor(light: Color(0xFFF2F1F6), dark: Color(0xFF0B0B0C)).color;
}

final class _Text extends BaseTextColors {
  const _Text();

  @override
  Color get primary => const ThemeColor(light: Color(0xFF1C1D27), dark: Color(0xFFF1F2F4)).color;
}
