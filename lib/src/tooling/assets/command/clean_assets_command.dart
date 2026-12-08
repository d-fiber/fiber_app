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

import 'package:fiber_app/src/tooling/assets/clean/files_to_delete.dart';
import 'package:fiber_app/src/tooling/assets/command/asset_cleanup.dart';
import 'package:fiber_app/src/tooling/assets/command/assets_command.dart';
import 'package:fiber_app/src/tooling/assets/command/command_console.dart';
import 'package:fiber_app/src/tooling/assets/command/command_name.dart';
import 'package:fiber_app/src/tooling/assets/input/assets_input.dart';
import 'package:fiber_app/src/tooling/assets/input/command_access.dart';
import 'package:fiber_app/src/tooling/assets/usage/unused_scan.dart';
import 'package:fiber_app_lints/assets.dart';

/// The `clean` command: deletes the assets the code of an app never uses,
/// with their resolution variants, then cleans `pubspec.yaml`, follows the
/// getters renamed in the code and generates the accessors again.
///
/// `dart run fiber_app:assets_clean` runs it.
final class CleanAssetsCommand extends AssetsCommand {
  /// Creates the command, run by [name].
  const CleanAssetsCommand([
    super.name = const CommandName('fiber_app:assets_clean'),
  ]);

  @override
  String get optionsUsage =>
      '[--root <folder>] [--output <file.dart>] [--import <library>] '
      '[--include-test] [--dry-run] [--yes]';

  @override
  CommandAccess get access => CommandAccess.writes;

  /// Lists the files to delete, then deletes them once [console] confirms,
  /// unless `--yes` is given; `--dry-run` only lists them, even with
  /// `--yes`.
  ///
  /// An asset under a symbolic link to a folder is listed and kept. A file
  /// it cannot delete is reported, the rest of the work is done for the
  /// files it deleted, and it returns [CommandExit.cannotWrite].
  @override
  Future<CommandExit> perform({
    required AssetsInput input,
    required CommandConsole console,
  }) async {
    final unused = await findUnusedAssets(input);
    if (unused.isEmpty) {
      console.out.writeln('Every asset is used: nothing to clean.');
      return CommandExit.success;
    }
    _reportKept(
      kept: [
        for (final file in unused)
          if (file.isBehindLink) file,
      ],
      console: console,
    );
    final files = filesToDelete(
      project: input.project,
      unused: [
        for (final file in unused)
          if (!file.isBehindLink) file,
      ],
    );
    if (files.isEmpty) return CommandExit.success;
    _listFiles(files: files, console: console);
    if (!_isDeletionAllowed(mode: input.options.cleanMode, console: console)) {
      return CommandExit.success;
    }
    return AssetCleanup(input: input, console: console).deleteAll(files);
  }

  /// Lists on [console] the unused files [kept] since they are under a
  /// symbolic link to a folder: deleting them would delete files outside
  /// the app.
  void _reportKept({
    required List<AssetFile> kept,
    required CommandConsole console,
  }) {
    if (kept.isEmpty) return;
    console.out.writeln(
      '${kept.length} unused assets kept, as they are under a symbolic '
      'link to a folder:',
    );
    for (final file in kept) {
      console.out.writeln('  ${file.path}');
    }
  }

  /// Lists on [console] the [files] to delete.
  void _listFiles({
    required List<AssetPath> files,
    required CommandConsole console,
  }) {
    console.out.writeln('${files.length} files to delete:');
    for (final file in files) {
      console.out.writeln('  $file');
    }
  }

  /// Whether [mode] lets the command delete, asking [console] when it is
  /// [CleanMode.ask], and saying so on [console] when it does not.
  bool _isDeletionAllowed({
    required CleanMode mode,
    required CommandConsole console,
  }) {
    switch (mode) {
      case CleanMode.dryRun:
        console.out.writeln('Dry run: nothing deleted.');
        return false;
      case CleanMode.ask when !console.confirm('Delete them?'):
        console.out.writeln('Nothing deleted.');
        return false;
      case CleanMode.ask || CleanMode.confirmed:
        return true;
    }
  }
}
