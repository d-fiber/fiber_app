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

import 'package:fiber_app/src/tooling/widgets/model/theme_value.dart';

/// What the widgets of the app are generated from: the names of its theme,
/// read in `lib/src/common/theme/theme.dart`.
///
/// Each code, such as [textColor], is an expression the generated file
/// writes as is, such as `Theme.colors.text.primary`.
///
/// ```dart
/// final theme = WidgetsTheme(
///   library: Uri.parse('package:app/src/common/theme/theme.dart'),
///   themeClass: 'Theme',
///   fontsCode: 'Theme.fonts',
///   fonts: [ThemeValue(name: 'title1', docs: [])],
///   spacingCode: 'Theme.spacing',
///   spaces: [ThemeValue(name: 'small', docs: [])],
///   textColor: 'Theme.colors.text.primary',
///   linkColor: 'Theme.colors.action.link',
///   separatorColor: 'Theme.colors.outline.separator',
///   separatorThickness: 'Theme.borders.thin',
///   iconsLibrary: Uri.parse('package:fiber_app/theme/mobile.dart'),
///   icons: [ThemeValue(name: 'add', docs: [])],
///   iconSize: 'Theme.sizes.icon.standard',
///   interactionCode: 'Theme.interaction',
///   disabledOpacity: 'Theme.opacities.disabled',
///   pressDuration: 'Theme.durations.fastest',
///   pressEasing: 'Theme.easings.enter',
/// );
/// ```
final class WidgetsTheme {
  /// The library that declares [themeClass].
  final Uri library;

  /// The name of the theme class of the app, such as `Theme`.
  final String themeClass;

  /// The code that reads the fonts, such as `Theme.fonts`.
  final String fontsCode;

  /// Every style of text of the fonts, one `Text` constructor each.
  final List<ThemeValue> fonts;

  /// The code that reads the spaces, such as `Theme.spacing`.
  final String spacingCode;

  /// Every space of the spacing, one `Gap` and one `Separator`
  /// constructor each.
  final List<ThemeValue> spaces;

  /// The code of the color of a text that gives none.
  final String textColor;

  /// The code of the color of a link, of a piece of a rich text with an
  /// action, and of the button that opens a long text.
  final String linkColor;

  /// The code of the color of a separator that gives none, `null` when the
  /// theme has none: each `Separator` then asks for its color.
  final String? separatorColor;

  /// The code of the thickness of a separator that gives none, the first
  /// width of the borders, the thinnest; `null` when the theme has no
  /// borders: each `Separator` then draws a line of 1.
  final String? separatorThickness;

  /// The theme library of the family of the app, such as
  /// `package:fiber_app/theme/mobile.dart`, which gives its `FiberIcons`;
  /// `null` when the theme imports none.
  final Uri? iconsLibrary;

  /// Every icon of the `FiberIcons` of [iconsLibrary], one `Icon`
  /// constructor each.
  final List<ThemeValue> icons;

  /// The code of the size of an icon that gives none, the `standard` of
  /// the group of icon sizes of the theme, which follows the system the
  /// app runs on; `null` when the theme has none: each `Icon` then draws
  /// at 24.
  final String? iconSize;

  /// The code that reads the interaction, such as `Theme.interaction`,
  /// whose colors `Pressable` lays over its child and whose smallest
  /// target it keeps; `null` when the theme has none: `Pressable` then
  /// lays no color.
  final String? interactionCode;

  /// The code of the opacity of a disabled `Pressable` and `Bounceable`,
  /// such as `Theme.opacities.disabled`; `null` when the theme has none:
  /// they then fade to half.
  final String? disabledOpacity;

  /// The code of the time a `Bounceable` takes to shrink, such as
  /// `Theme.durations.fastest`; `null` when the theme has none: it then
  /// takes 100 milliseconds.
  final String? pressDuration;

  /// The code of the curve a `Bounceable` shrinks along, such as
  /// `Theme.easings.enter`; `null` when the theme has none: it then
  /// decelerates.
  final String? pressEasing;

  /// The names of a theme.
  const WidgetsTheme({
    required this.library,
    required this.themeClass,
    required this.fontsCode,
    required this.fonts,
    required this.spacingCode,
    required this.spaces,
    required this.textColor,
    required this.linkColor,
    required this.separatorColor,
    required this.separatorThickness,
    required this.iconsLibrary,
    required this.icons,
    required this.iconSize,
    required this.interactionCode,
    required this.disabledOpacity,
    required this.pressDuration,
    required this.pressEasing,
  });
}
