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

import 'package:fiber_app/src/tooling/assets/input/assets_input.dart';
import 'package:fiber_app/src/tooling/assets/io/dart_files.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:path/path.dart' as p;

/// The assets of [input] that nothing uses: not reached by the Dart files
/// of its code folders (`lib/`, and `test/` and `integration_test/` with
/// `--include-test`), the generated file aside, and not named in its
/// `pubspec.yaml`.
///
/// Throws an [UnreadableSource] when a Dart file is not UTF-8 text.
Future<List<AssetFile>> findUnusedAssets(AssetsInput input) async {
  final project = input.project;
  final usages = AssetUsages();
  final files = dartFilesOf(
    project: project,
    folders: input.options.codeFolders,
    generated: input.options.output,
  );
  for (final file in files) {
    try {
      usages.addSource(await file.readAsString());
    } on FileSystemException {
      throw UnreadableSource(p.relative(file.path, from: project));
    }
  }
  final pubspec = pubspecFileOf(project);
  if (pubspec.existsSync()) {
    usages.addTexts(pubspecTexts(await pubspec.readAsString()));
  }
  return usages.unusedIn(input.assets);
}
