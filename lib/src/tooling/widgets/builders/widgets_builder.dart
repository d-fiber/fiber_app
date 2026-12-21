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

import 'package:analyzer/dart/element/element.dart';
import 'package:build/build.dart';
import 'package:fiber_app/src/tooling/widgets/model/themed_widget.dart';
import 'package:fiber_app/src/tooling/widgets/model/themed_widgets.dart';
import 'package:fiber_app/src/tooling/widgets/reading/widgets_theme_reader.dart';
import 'package:fiber_app/src/tooling/widgets/writing/widgets_writer.dart';

/// The builder of the widgets of the app: reads its theme in
/// `lib/src/common/theme/theme.dart` once and writes `lib/gen/widgets/`,
/// in the tree of the widgets of `fiber_app`: `icon/icon.g.dart`, one
/// constructor per icon of the family the theme imports,
/// `interaction/pressable.g.dart` and `interaction/bounceable.g.dart`, the
/// surfaces that answer a tap in its interaction and its pace,
/// `text/text.g.dart`,
/// `text/rich_text.g.dart` and `text/link_text.g.dart`, one constructor
/// per style of the fonts, `layout/gap.g.dart` and
/// `layout/separator.g.dart`, one constructor per space, and the barrel
/// `widgets.g.dart` that exports them. The styles of `Pressable`,
/// `Bounceable`, `Button`, `IconButton` and the controls are read in
/// `lib/gen/widgets/styles/`, one file for each part, such as
/// `buttons.g.dart`, which fiber forge generates from the theme, and the
/// widgets import them there: the theme never imports `lib/gen/`.
///
/// The theme is resolved with every file it imports, so that a style added
/// to `fonts.dart` or a space removed from `spacing.dart` writes the files
/// again, in `dart run fiber_app:watch` too. It writes nothing for a
/// package without a theme, the texts alone for a spacing without values,
/// and a file written by an earlier build and not written again goes away.
final class WidgetsBuilder implements Builder {
  static const String _theme = 'lib/src/common/theme/theme.dart';
  static const String _folder = 'gen/widgets';
  static const String _styles = 'lib/gen/widgets/styles';

  @override
  Map<String, List<String>> get buildExtensions => {
    r'$lib$': [for (final path in widgetsFilePaths) '$_folder/$path'],
  };

  @override
  Future<void> build(BuildStep buildStep) async {
    final package = buildStep.inputId.package;
    final themeId = AssetId(package, _theme);
    if (!await buildStep.canRead(themeId) || !await buildStep.resolver.isLibrary(themeId)) return;
    final styles = <LibraryElement>[];
    for (final name in stylesFileNames) {
      final styleId = AssetId(package, '$_styles/$name');
      if (await buildStep.canRead(styleId) && await buildStep.resolver.isLibrary(styleId)) {
        styles.add(await buildStep.resolver.libraryFor(styleId));
      }
    }
    final theme = readWidgetsTheme(await buildStep.resolver.libraryFor(themeId), styles: styles);
    if (theme == null) return;
    for (final file in writeWidgets(theme)) {
      await buildStep.writeAsString(AssetId(package, 'lib/$_folder/${file.path}'), file.code);
    }
  }
}

/// The files of the styles fiber forge generates in
/// `lib/gen/widgets/styles/`, one for each part a widget is built on, such
/// as `buttons.g.dart` for `BaseButtons` and `segmented_controls.g.dart` for
/// `BaseSegmentedControls`.
List<String> get stylesFileNames {
  final names = <String>[];
  for (final widget in themedWidgets) {
    if (widget is! StyledWidget) continue;
    final part = widget.part.replaceFirst('Base', '');
    final snake = part.replaceAllMapped(RegExp('(?<!^)[A-Z]'), (match) => '_${match[0]}').toLowerCase();
    final name = '$snake.g.dart';
    if (!names.contains(name)) names.add(name);
  }
  return names;
}
