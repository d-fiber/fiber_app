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

import 'package:fiber_app/src/tooling/widgets/model/theme_code.dart';
import 'package:fiber_app/src/tooling/widgets/model/theme_styles.dart';
import 'package:fiber_app/src/tooling/widgets/model/theme_value.dart';
import 'package:fiber_app/src/tooling/widgets/model/value_source.dart';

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
///   family: 'mobile',
///   fontsCode: 'Theme.fonts',
///   fonts: [ThemeValue(name: 'title1', docs: [])],
///   spacingCode: 'Theme.spacing',
///   spaces: [ThemeValue(name: 'small', docs: [])],
///   iconsLibrary: Uri.parse('package:fiber_app/theme/mobile.dart'),
///   icons: [ThemeValue(name: 'add', docs: [])],
///   textColor: 'Theme.colors.text.primary',
///   linkColor: 'Theme.colors.action.link',
///   separatorColor: 'Theme.colors.outline.separator',
///   separatorThickness: 'Theme.borders.thin',
///   iconSize: 'Theme.sizes.icon.standard',
///   styles: [],
/// );
/// ```
final class WidgetsTheme {
  /// The library that declares [themeClass].
  final Uri library;

  /// The name of the theme class of the app, such as `Theme`.
  final String themeClass;

  /// The family of devices the theme is made for, `mobile`, `desktop` or
  /// `web`, read on the `BaseTheme` it extends.
  final String family;

  /// The code that reads the fonts, such as `Theme.fonts`.
  final String fontsCode;

  /// Every style of text of the fonts, one constructor each.
  final List<ThemeValue> fonts;

  /// The code that reads the spaces, such as `Theme.spacing`.
  final String spacingCode;

  /// Every space of the spacing, one `Gap` and one `Separator`
  /// constructor each.
  final List<ThemeValue> spaces;

  /// The theme library of the family of the app, such as
  /// `package:fiber_app/theme/mobile.dart`, which gives its `FamilyIcons`.
  final Uri iconsLibrary;

  /// Every icon of the `FamilyIcons` of [iconsLibrary], one `Icon`
  /// constructor each.
  final List<ThemeValue> icons;

  /// The code of the color of a text that gives none.
  final String textColor;

  /// The code of the color of a link, of a piece of a rich text with an
  /// action, and of the button that opens a long text.
  final String linkColor;

  /// The code of the color of a separator that gives none, null when the
  /// theme has none: each `Separator` then asks for its color.
  final String? separatorColor;

  /// The code of the thickness of a separator that gives none, the first
  /// width of the borders, the thinnest; null when the theme has no
  /// borders: the line is then as thick as Fiber draws it.
  final String? separatorThickness;

  /// The code of the size of an icon that gives none, the `standard` of
  /// the group of icon sizes of the theme; null when the theme has none:
  /// the icon is then as large as Fiber draws it.
  final String? iconSize;

  /// The styles the styled widgets are built on, one for each style class
  /// of a part, whether the theme has the part or not.
  final List<ThemeStyles> styles;

  /// The names of a theme.
  const WidgetsTheme({
    required this.library,
    required this.themeClass,
    required this.family,
    required this.fontsCode,
    required this.fonts,
    required this.spacingCode,
    required this.spaces,
    required this.iconsLibrary,
    required this.icons,
    required this.textColor,
    required this.linkColor,
    required this.separatorColor,
    required this.separatorThickness,
    required this.iconSize,
    required this.styles,
  });

  /// The code of [code] in this theme, null when the theme lacks it.
  String? codeOf(ThemeCode code) => switch (code) {
    ThemeCode.textColor => textColor,
    ThemeCode.linkColor => linkColor,
    ThemeCode.separatorColor => separatorColor,
    ThemeCode.separatorThickness => separatorThickness,
    ThemeCode.iconSize => iconSize,
  };

  /// The values of [source].
  List<ThemeValue> valuesOf(ValueSource source) => switch (source) {
    ValueSource.fonts => fonts,
    ValueSource.spaces => spaces,
    ValueSource.icons => icons,
  };

  /// The code that reads the part of [source], such as `Theme.fonts`.
  String partCodeOf(ValueSource source) => switch (source) {
    ValueSource.fonts => fontsCode,
    ValueSource.spaces => spacingCode,
    ValueSource.icons => 'FamilyIcons',
  };

  /// The styles of the style class [style], such as `ButtonStyle`,
  /// null when no styled widget is built on it.
  ThemeStyles? stylesOf(String style) {
    for (final entry in styles) {
      if (entry.style == style) {
        return entry;
      }
    }
    return null;
  }
}
