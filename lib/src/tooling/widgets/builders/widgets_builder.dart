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

import 'package:build/build.dart';
import 'package:fiber_app/src/tooling/widgets/reading/widgets_theme_reader.dart';
import 'package:fiber_app/src/tooling/widgets/writing/widgets_library_writer.dart';

/// The builder of the widgets of the app: reads its theme in
/// `lib/src/common/theme/theme.dart` and writes `lib/gen/app/widgets.g.dart`,
/// with `Text`, `Gap` and `Separator`, one constructor per name of the
/// theme.
///
/// The theme is resolved with every file it imports, so that a style added
/// to `fonts.dart` or a space removed from `spacing.dart` writes the file
/// again, in `dart run fiber_app:watch` too. It writes nothing for a
/// package without a theme, and a file written by an earlier build goes
/// away.
final class WidgetsBuilder implements Builder {
  static const String _theme = 'lib/src/common/theme/theme.dart';
  static const String _output = 'lib/gen/app/widgets.g.dart';

  @override
  Map<String, List<String>> get buildExtensions => const {
    r'$lib$': ['gen/app/widgets.g.dart'],
  };

  @override
  Future<void> build(BuildStep buildStep) async {
    final package = buildStep.inputId.package;
    final themeId = AssetId(package, _theme);
    if (!await buildStep.canRead(themeId) || !await buildStep.resolver.isLibrary(themeId)) return;
    final theme = readWidgetsTheme(await buildStep.resolver.libraryFor(themeId));
    if (theme == null || (theme.fonts.isEmpty && theme.spaces.isEmpty)) return;
    await buildStep.writeAsString(AssetId(package, _output), writeWidgets(theme));
  }
}
