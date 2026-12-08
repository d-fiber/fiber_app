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

import 'package:fiber_app/src/tooling/assets/command/assets_command.dart';
import 'package:fiber_app/src/tooling/assets/command/command_console.dart';
import 'package:fiber_app/src/tooling/assets/command/command_name.dart';
import 'package:fiber_app/src/tooling/assets/generation/assets_source.dart';
import 'package:fiber_app/src/tooling/assets/input/assets_input.dart';
import 'package:fiber_app/src/tooling/assets/input/command_access.dart';
import 'package:fiber_app/src/tooling/assets/io/project_file_writer.dart';
import 'package:fiber_app/src/tooling/assets/pubspec/asset_declaration.dart';
import 'package:fiber_app/src/tooling/assets/pubspec/font_declaration.dart';
import 'package:fiber_app/src/tooling/assets/pubspec/shader_declaration.dart';
import 'package:fiber_app_lints/assets.dart';

/// The `generate` command: writes the accessors of the assets folder of an
/// app, then declares in its `pubspec.yaml` the folders it does not list
/// yet, its fonts under `fonts:` and its shaders under `shaders:`.
///
/// `dart run fiber_app:assets` runs it.
final class GenerateAssetsCommand extends AssetsCommand {
  /// Creates the command, run by [name].
  const GenerateAssetsCommand([
    super.name = const CommandName('fiber_app:assets'),
  ]);

  @override
  String get optionsUsage =>
      '[--root <folder>] [--output <file.dart>] [--import <library>]';

  @override
  CommandAccess get access => CommandAccess.writes;

  /// Writes the generated file of `--output`, warns about the resolution
  /// variants without their main file, and declares in `pubspec.yaml` the
  /// missing folders, fonts and shaders.
  ///
  /// Throws a [ShaderDeclaredAsAsset] before writing anything when
  /// `flutter: assets:` declares a shader, which Flutter refuses.
  @override
  Future<CommandExit> perform({
    required AssetsInput input,
    required CommandConsole console,
  }) async {
    final pubspec = await pubspecFileOf(input.project).readAsString();
    checkShadersOutsideAssets(root: input.assets, yaml: pubspec);
    final output = input.options.output;
    await writeProjectFile(
      project: input.project,
      path: output,
      text: assetsSourceOf(
        root: input.assets,
        runtimeImport: input.runtimeImport,
      ),
    );
    console.out.writeln(
      'Wrote ${input.assets.allFiles.length} assets to $output',
    );
    _warnAboutUnloadedVariants(assets: input.assets, console: console);
    await _declareMissing(input: input, pubspec: pubspec, console: console);
    return CommandExit.success;
  }

  /// Warns on the errors of [console] about each file of [assets] that
  /// Flutter never loads: a resolution variant without its main file, or a
  /// file under a sub-folder of a variant folder.
  void _warnAboutUnloadedVariants({
    required AssetFolder assets,
    required CommandConsole console,
  }) {
    for (final variant in assets.allOrphanVariants) {
      console.err.writeln(
        'Warning: $variant is a resolution variant without its main file, '
        'so Flutter never loads it: add the main file or move it out.',
      );
    }
    for (final file in assets.allVariantSubfolderFiles) {
      console.err.writeln(
        'Warning: $file is in a sub-folder of a resolution variant folder, '
        'where Flutter never loads it: move it out.',
      );
    }
  }

  /// Adds to [pubspec], the text of `pubspec.yaml`, the folders and files
  /// of [input] it does not declare yet under `assets:`, its fonts under
  /// `fonts:` and its shaders under `shaders:`, and lists them on
  /// [console].
  Future<void> _declareMissing({
    required AssetsInput input,
    required String pubspec,
    required CommandConsole console,
  }) async {
    final root = input.assets;
    final entries = undeclaredAssetEntries(root: root, yaml: pubspec);
    final fonts = undeclaredFonts(root: root, yaml: pubspec);
    final shaders = undeclaredShaders(root: root, yaml: pubspec);
    if (entries.isEmpty && fonts.isEmpty && shaders.isEmpty) {
      console.out.writeln('Every asset is already in pubspec.yaml');
      return;
    }
    final withEntries = declareAssetEntries(yaml: pubspec, entries: entries);
    final withFonts = declareFonts(yaml: withEntries, fonts: fonts);
    await writeProjectFile(
      project: input.project,
      path: 'pubspec.yaml',
      text: declareShaders(yaml: withFonts, shaders: shaders),
    );
    console.out.writeln('Added to pubspec.yaml:');
    for (final entry in entries) {
      console.out.writeln('  - $entry');
    }
    for (final font in fonts) {
      console.out.writeln('  - ${font.path} (font ${font.face})');
    }
    for (final shader in shaders) {
      console.out.writeln('  - $shader (shader)');
    }
  }
}
