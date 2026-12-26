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

import 'package:fiber_app/src/tooling/commands/assets/input/assets_input.dart';
import 'package:fiber_app/src/tooling/commands/assets/input/command_access.dart';
import 'package:fiber_app/src/tooling/commands/assets/input/runtime_import.dart';
import 'package:fiber_app/src/tooling/commands/assets/pubspec/edits/pubspec_check.dart';
import 'package:fiber_app/src/tooling/commands/assets/writing/generated_header.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:path/path.dart' as p;

/// Reads the options of [arguments], then the assets folder of the app at
/// [project], and checks that a command with [access] can work on them
/// safely.
///
/// A command that writes needs a valid `pubspec.yaml` and an output that
/// assets wrote, or none; a command that reads only checks the pubspec when
/// there is one.
///
/// Throws a [FormatException] for a wrong command line, and an
/// [AssetsException] for a project the command cannot work on: an assets
/// folder outside the app, missing or holding code, an output that is not
/// a Dart file of the app or, for a command that writes, a file assets did
/// not write, a missing or invalid pubspec, or assets that cannot be
/// named.
AssetsInput readAssetsInput({required List<String> arguments, required String project, required CommandAccess access}) {
  final options = AssetOptions.parse(arguments);
  _checkRoot(options.root);
  _checkOutputPlace(output: options.output, root: options.root);
  _checkPubspec(project: project, access: access);
  final assets = readAssetTree(project: project, root: options.root);
  if (access.isGuardingOutput) {
    _checkOutputAuthor(project: project, output: options.output);
  }
  return AssetsInput(
    project: project,
    options: options,
    assets: assets,
    runtimeImport: runtimeImportOf(option: options.runtimeImport, pubspec: _pubspecOf(project)),
  );
}

/// Throws an [AssetsRootOutsideProject] when [root] is the app itself or
/// not inside it.
void _checkRoot(String root) {
  if (_isOutside(root) || root == '.') {
    throw AssetsRootOutsideProject(root);
  }
}

/// Throws an [InvalidOutput] when [output] is not a Dart file of the app
/// outside the assets folder [root].
void _checkOutputPlace({required String output, required String root}) {
  if (!output.endsWith('.dart') || _isOutside(output) || p.posix.isWithin(root, output)) {
    throw InvalidOutput(output);
  }
}

/// Checks the pubspec of the app at [project], which a command whose
/// [access] needs it cannot run without.
///
/// Throws a [PubspecNotFound], naming the nearest parent folder that has
/// one, or the errors of [checkPubspec].
void _checkPubspec({required String project, required CommandAccess access}) {
  final pubspec = pubspecFileOf(project);
  if (pubspec.existsSync()) {
    checkPubspec(yaml: pubspec.readAsStringSync(), project: project);
  } else if (access.isPubspecNeeded) {
    throw PubspecNotFound(project: p.normalize(p.absolute(project)), parent: _parentWithPubspec(project));
  }
}

/// The text of the pubspec of the app at [project], or `null` when it has
/// none.
String? _pubspecOf(String project) {
  final pubspec = pubspecFileOf(project);
  return pubspec.existsSync() ? pubspec.readAsStringSync() : null;
}

/// Throws a [ForeignOutput] when [output] exists in the app at [project]
/// with code that assets did not write.
void _checkOutputAuthor({required String project, required String output}) {
  final file = File(p.join(project, output));
  if (!file.existsSync()) return;
  final text = file.readAsStringSync().replaceAll('\r\n', '\n');
  if (text.trim().isNotEmpty && !text.startsWith(assetsGeneratedHeader)) {
    throw ForeignOutput(output);
  }
}

/// Whether [path] is absolute or goes out of the app (`../shared`).
bool _isOutside(String path) =>
    p.posix.isAbsolute(path) || p.isAbsolute(path) || path == '..' || path.startsWith('../');

/// The nearest parent folder of [project] that holds a `pubspec.yaml`, or
/// `null` when there is none.
String? _parentWithPubspec(String project) {
  var folder = p.normalize(p.absolute(project));
  while (p.dirname(folder) != folder) {
    folder = p.dirname(folder);
    if (pubspecFileOf(folder).existsSync()) return folder;
  }
  return null;
}
