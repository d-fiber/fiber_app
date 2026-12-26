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

import 'package:fiber_app/src/platform/platform_family.dart';
import 'package:fiber_app/src/theme/core/theme_family.dart';
import 'package:fiber_app/src/theme/families/desktop/base_fonts.dart';
import 'package:fiber_app/src/theme/families/desktop/base_interaction.dart';
import 'package:fiber_app/src/theme/families/desktop/standard_fonts.dart';
import 'package:fiber_app/src/theme/families/desktop/standard_interaction.dart';
import 'package:fiber_app/src/theme/family_theme.dart';
import 'package:fiber_app/src/theme/tokens/color/colors/standard_colors.dart';
import 'package:fiber_app/src/theme/tokens/color/opacities/standard_opacities.dart';
import 'package:fiber_app/src/theme/tokens/color/shadows/standard_shadows.dart';
import 'package:fiber_app/src/theme/tokens/motion/easings/standard_easings.dart';
import 'package:fiber_app/src/theme/tokens/motion/transitions/standard_transitions.dart';
import 'package:fiber_app/src/theme/tokens/space/layout/standard_layout.dart';
import 'package:fiber_app/src/theme/tokens/space/scales/standard_borders.dart';
import 'package:fiber_app/src/theme/tokens/space/scales/standard_durations.dart';
import 'package:fiber_app/src/theme/tokens/space/scales/standard_radii.dart';
import 'package:fiber_app/src/theme/tokens/space/scales/standard_spacing.dart';
import 'package:fiber_app/src/theme/tokens/space/sizes/standard_sizes.dart';

/// The look of the app, for macOS, Windows and Linux computers: its colors in
/// the light and the dark mode, its fonts, how its controls answer a mouse and
/// a keyboard, its spaces, the radii of its corners, the widths of its
/// borders, its shadows, its opacities, the sizes of its components, the pace
/// and the easings of its animations, the layout of its screens and its
/// transitions.
///
/// `fiber create` writes it in `lib/gen/theme/`, one file for each
/// part, each the app's own class with every base value written out, so
/// that the app changes the values it wants and adds those it needs.
/// `theme.dart` declares `Theme`, which holds every part as a constant, so
/// that any code reads the theme with no `BuildContext`, typed with the
/// classes of the app. It gives every part to this constructor the same
/// way, so that `Desktop` holds the whole theme of the app: `Desktop`
/// paints the background and the body text with the colors and the fonts,
/// draws the scroll bars and gives the widgets of Material the colors of
/// the interaction, and plays the change of mode of the transitions. Every
/// other part is only read by the screens, and the size of the icons by the
/// generated `Icon`.
///
/// ```dart
/// final class Theme extends BaseTheme {
///   static const Colors colors = Colors();
///   static const Fonts fonts = Fonts();
///   static const Interaction interaction = Interaction();
///   static const Spacing spacing = Spacing();
///   static const Radii radii = Radii();
///   static const Borders borders = Borders();
///   static const Shadows shadows = Shadows();
///   static const Opacities opacities = Opacities();
///   static const Sizes sizes = Sizes();
///   static const Durations durations = Durations();
///   static const Easings easings = Easings();
///   static const Layout layout = Layout();
///   static const Transitions transitions = Transitions();
///   static const Springs springs = Springs();
///
///   const Theme()
///     : super(
///         colors: colors,
///         fonts: fonts,
///         interaction: interaction,
///         spacing: spacing,
///         radii: radii,
///         borders: borders,
///         shadows: shadows,
///         opacities: opacities,
///         sizes: sizes,
///         durations: durations,
///         easings: easings,
///         layout: layout,
///         transitions: transitions,
///         springs: springs,
///       );
/// }
///
/// Desktop(router: router(), title: () => S.app.title, theme: const Theme());
/// ```
///
/// `Desktop` adapts it alone: it follows the light or dark mode of the
/// system and gives the fonts and the sizes of the system the app runs on.
/// A screen reads it in its `build`, and `Desktop` builds every widget
/// again, keeping their state, when the mode changes:
///
/// ```dart
/// Text(S.home.title, style: Theme.fonts.title1.copyWith(color: Theme.colors.accent));
/// ```
@ThemeFamily(PlatformFamily.desktop)
abstract base class BaseTheme extends FamilyTheme<BaseFonts, BaseInteraction> {
  /// The theme of an app that gives none: the values `fiber create` writes
  /// for a new app, a red brand on a light grey background, in the font of
  /// the system.
  static const BaseTheme standard = _StandardTheme();

  /// The theme of the app, from its thirteen parts: its [colors], its
  /// [fonts], its [interaction], its [spacing], its [radii], its
  /// [borders], its [shadows], its [opacities], its [sizes], its
  /// [durations], its [easings], its [layout] and its [transitions],
  /// and its [springs], the springs of Material 3 when not given.
  const BaseTheme({
    required super.colors,
    required super.fonts,
    required super.interaction,
    required super.spacing,
    required super.radii,
    required super.borders,
    required super.shadows,
    required super.opacities,
    required super.sizes,
    required super.durations,
    required super.easings,
    required super.layout,
    required super.transitions,
    super.springs,
  }) : super(PlatformFamily.desktop);
}

final class _StandardTheme extends BaseTheme {
  const _StandardTheme()
    : super(
        colors: const StandardColors(),
        fonts: const StandardFonts(),
        interaction: const StandardInteraction(),
        spacing: const StandardSpacing(),
        radii: const StandardRadii(),
        borders: const StandardBorders(),
        shadows: const StandardShadows(),
        opacities: const StandardOpacities(),
        sizes: const StandardSizes(),
        durations: const StandardDurations(),
        easings: const StandardEasings(),
        layout: const StandardLayout(),
        transitions: const StandardTransitions(),
      );
}
