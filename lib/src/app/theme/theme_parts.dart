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
/// library exports next to its own `BaseTheme`, `BaseFonts` and
/// `BaseInteraction`: the colors, the fonts and their families, the
/// scales, the shadows, the opacities, the sizes, the easings, the springs,
/// the surfaces, the layout, the transitions and the change of mode, with
/// the contrasts and levels a `ThemeColor` takes a color for. The names of Flutter that a
/// `ThemeChangeAnimation.custom` draws the change with, such as `ClipRect`,
/// `Align` and `Curves`, and those the other parts are written with, such
/// as `BoxShadow` and `Cubic`, come from `fiber_app.dart`.
library;

export 'package:fiber_app/src/app/theme/change/theme_change_animation.dart';
export 'package:fiber_app/src/app/theme/change/theme_change_frame.dart';
export 'package:fiber_app/src/app/theme/colors/base_action_colors.dart';
export 'package:fiber_app/src/app/theme/colors/base_background_colors.dart';
export 'package:fiber_app/src/app/theme/colors/base_colors.dart';
export 'package:fiber_app/src/app/theme/colors/base_text_colors.dart';
export 'package:fiber_app/src/app/theme/colors/theme_color.dart';
export 'package:fiber_app/src/app/theme/components/base_buttons.dart';
export 'package:fiber_app/src/app/theme/components/base_checkboxes.dart';
export 'package:fiber_app/src/app/theme/components/base_radios.dart';
export 'package:fiber_app/src/app/theme/components/base_segmented_controls.dart';
export 'package:fiber_app/src/app/theme/components/base_surfaces.dart';
export 'package:fiber_app/src/app/theme/components/base_switches.dart';
export 'package:fiber_app/src/app/theme/easings/base_easings.dart';
export 'package:fiber_app/src/app/theme/fonts/font_family.dart';
export 'package:fiber_app/src/app/theme/fonts/theme_font_family.dart';
export 'package:fiber_app/src/app/theme/layout/base_layout.dart';
export 'package:fiber_app/src/app/theme/opacities/base_opacities.dart';
export 'package:fiber_app/src/app/theme/scales/base_borders.dart';
export 'package:fiber_app/src/app/theme/scales/base_durations.dart';
export 'package:fiber_app/src/app/theme/scales/base_radii.dart';
export 'package:fiber_app/src/app/theme/scales/base_spacing.dart';
export 'package:fiber_app/src/app/theme/shadows/base_shadows.dart';
export 'package:fiber_app/src/app/theme/sizes/base_sizes.dart';
export 'package:fiber_app/src/app/theme/springs/base_springs.dart';
export 'package:fiber_app/src/app/theme/transitions/base_transitions.dart';
export 'package:fiber_app/src/app/theme/typography/font.dart';
export 'package:fiber_app/src/app/theme/variants/contrast.dart';
export 'package:fiber_app/src/app/theme/variants/interface_level.dart';
