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

import 'dart:io';

import 'package:fiber_app/src/tooling/assets/clean/chain_renamer.dart';
import 'package:fiber_app/src/tooling/assets/clean/empty_folder_deletion.dart';
import 'package:fiber_app/src/tooling/assets/clean/file_deletion.dart';
import 'package:fiber_app/src/tooling/assets/clean/renamed_chains.dart';
import 'package:fiber_app/src/tooling/assets/command/command_console.dart';
import 'package:fiber_app/src/tooling/assets/generation/assets_source.dart';
import 'package:fiber_app/src/tooling/assets/input/assets_input.dart';
import 'package:fiber_app/src/tooling/assets/io/dart_files.dart';
import 'package:fiber_app/src/tooling/assets/io/project_file_writer.dart';
import 'package:fiber_app/src/tooling/assets/pubspec/missing_assets_removal.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:path/path.dart' as p;

/// The deletion of the files `clean` chose in the app of [input], and the
/// work that keeps the app in step with what is left on the disk.
final class AssetCleanup {
  /// The app, as it was before the cleanup.
  final AssetsInput input;

  /// Where the cleanup writes what it does.
  final CommandConsole console;

  /// Creates the cleanup of the app of [input], writing what it does to
  /// [console].
  const AssetCleanup({required this.input, required this.console});

  /// Deletes [files], then the folders they leave empty, then their lines
  /// in `pubspec.yaml`, renames in the code the chains the deletion
  /// changed, and generates the accessors again.
  ///
  /// A file that cannot be deleted does not stop the rest, which is done
  /// for the files deleted, so the generated file and the pubspec match
  /// the disk; it is reported and gives [CommandExit.cannotWrite].
  Future<CommandExit> deleteAll(List<String> files) async {
    final failures = deleteFiles(project: input.project, files: files);
    final failed = {for (final failure in failures) failure.path};
    final deleted = [
      for (final file in files)
        if (!failed.contains(file)) file,
    ];
    _deleteEmptyFolders(deleted);
    await _removeFromPubspec();
    final assetsAfter = readAssetTree(
      project: input.project,
      root: input.options.root,
    );
    await _renameInCode(
      renamedChains(before: input.assets, after: assetsAfter),
    );
    await writeProjectFile(
      project: input.project,
      path: input.options.output,
      text: assetsSourceOf(
        root: assetsAfter,
        runtimeImport: input.runtimeImport,
      ),
    );
    console.out.writeln(
      'Deleted ${deleted.length} files, wrote ${input.options.output}',
    );
    for (final failure in failures) {
      console.err.writeln(failure.message);
    }
    return failures.isEmpty ? CommandExit.success : CommandExit.cannotWrite;
  }

  /// Deletes the folders that [deleted] left empty, and lists them.
  void _deleteEmptyFolders(List<String> deleted) {
    final folders = deleteEmptyFolders(
      project: input.project,
      root: input.options.root,
      deletedFiles: deleted,
    );
    for (final folder in folders) {
      console.out.writeln('Deleted the empty folder $folder');
    }
  }

  /// Removes from `pubspec.yaml` the lines of the assets that no longer
  /// exist, and lists them.
  Future<void> _removeFromPubspec() async {
    final cleanup = removeMissingAssets(
      yaml: await pubspecFileOf(input.project).readAsString(),
      project: input.project,
      root: input.options.root,
    );
    if (cleanup.removed.isEmpty) return;
    await writeProjectFile(
      project: input.project,
      path: 'pubspec.yaml',
      text: cleanup.yaml,
    );
    console.out.writeln('Removed from pubspec.yaml:');
    for (final path in cleanup.removed) {
      console.out.writeln('  - $path');
    }
  }

  /// Replaces each old chain of [renamed] by its new one in every Dart
  /// file of the package, as [packageDartFiles] lists them, and lists the
  /// renames. A file that is not UTF-8 text is skipped with a warning.
  ///
  /// Throws a [WriteFailure] when a file cannot be written.
  Future<void> _renameInCode(Map<AssetChain, AssetChain> renamed) async {
    if (renamed.isEmpty) return;
    final renamer = ChainRenamer(renamed);
    final project = input.project;
    for (final file in packageDartFiles(
      project: project,
      generated: input.options.output,
    )) {
      final path = p.posix.joinAll(
        p.split(p.relative(file.path, from: project)),
      );
      final String source;
      try {
        source = await file.readAsString();
      } on FileSystemException {
        console.err.writeln(
          'Warning: cannot read $path as UTF-8, rename its getters by hand.',
        );
        continue;
      }
      final renamedSource = renamer.rename(source);
      if (renamedSource != source) {
        await writeProjectFile(
          project: project,
          path: path,
          text: renamedSource,
        );
      }
    }
    console.out.writeln('Renamed in the code, as names no longer collide:');
    for (final MapEntry(key: before, value: after) in renamed.entries) {
      console.out.writeln('  $before becomes $after');
    }
  }
}
