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

import 'package:dart_style/dart_style.dart';
import 'package:fiber_app/src/tooling/assets/generation/generated_class.dart';
import 'package:fiber_app/src/tooling/assets/generation/generated_imports.dart';
import 'package:fiber_app_lints/assets.dart';

/// The formatted source of `lib/gen/assets.g.dart` for the assets folder
/// [root]: the class `Assets`, then a private class per sub-folder and per
/// group of files that share a name, each folder followed by its groups.
///
/// The typed assets, such as `GenAssetImage`, come from [runtimeImport]:
/// `package:fiber_app/fiber_app.dart` in a Fiber app, and a JSON read into
/// a model from the library the pubspec names for it.
///
/// ```dart
/// final source = assetsSourceOf(
///   root: readAssetTree(project: '.', root: 'assets'),
///   runtimeImport: 'package:fiber_app/fiber_app.dart',
/// );
/// ```
String assetsSourceOf({
  required AssetFolder root,
  required String runtimeImport,
}) {
  final buffer = StringBuffer();
  for (final generatedClass in _classesOf(
    root: root,
    runtimeImport: runtimeImport,
  )) {
    generatedClass.writeTo(buffer);
  }
  return DartFormatter(languageVersion: DartFormatter.latestLanguageVersion)
      .format(buffer.toString());
}

/// The classes of the file for [root], whose typed assets come from
/// [runtimeImport], in their order in the file.
Iterable<GeneratedClass> _classesOf({
  required AssetFolder root,
  required String runtimeImport,
}) sync* {
  final imports = GeneratedImports(root: root, runtimeImport: runtimeImport);
  yield AssetsClass(root: root, imports: imports);
  for (final group in root.groups) {
    yield PrivateClass(container: group, imports: imports);
  }
  for (final folder in root.allFolders.skip(1)) {
    yield PrivateClass(container: folder, imports: imports);
    for (final group in folder.groups) {
      yield PrivateClass(container: group, imports: imports);
    }
  }
}
