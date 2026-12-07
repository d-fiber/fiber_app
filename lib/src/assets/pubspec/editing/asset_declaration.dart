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

import 'package:fiber_app_lints/assets.dart';
import 'package:yaml/yaml.dart';
import 'package:yaml_edit/yaml_edit.dart';

/// The entries `flutter: assets:` of the pubspec [yaml] misses for the
/// files of [root]: a folder with a trailing `/` (`assets/images/`), or a
/// file of a folder that also holds fonts or shaders.
///
/// Flutter does not take the sub-folders of a declared folder: each folder
/// needs its own line. A folder whose files are all declared one by one
/// counts as declared. Fonts and shaders go to their own sections
/// (`fonts:`, `shaders:`): declaring their folder would ship a font twice,
/// and Flutter refuses a shader in a folder of `assets:`, so the other
/// files of such a folder are declared one by one.
List<String> undeclaredAssetEntries({
  required AssetFolder root,
  required String yaml,
}) {
  final declared = {...declaredAssets(yaml), ...fontAssets(yaml)};
  return [
    for (final folder in root.allFolders)
      ..._missingEntriesOf(folder: folder, declared: declared),
  ];
}

/// The entries [folder] misses, the paths of [declared] being declared.
List<String> _missingEntriesOf({
  required AssetFolder folder,
  required Set<String> declared,
}) {
  if (declared.contains(folder.path.asFolderEntry)) return const [];
  final missing = [
    for (final file in folder.files)
      if (!file.kind.hasOwnSection && !declared.contains(file.path)) file.path,
  ];
  if (missing.isEmpty) return const [];
  return folder.files.any((file) => file.kind.hasOwnSection)
      ? missing
      : [folder.path.asFolderEntry];
}

/// Throws a [ShaderDeclaredAsAsset] when an entry of `flutter: assets:` in
/// the pubspec [yaml] is a shader of [root], or a folder that holds one:
/// Flutter refuses to build the app then.
void checkShadersOutsideAssets({
  required AssetFolder root,
  required String yaml,
}) {
  final shaders = [
    for (final file in root.allFiles)
      if (file.kind == AssetKind.shader) file.path,
  ];
  for (final entry in declaredAssets(yaml)) {
    for (final shader in shaders) {
      if (entry == shader ||
          (entry.endsWith('/') && shader.startsWith(entry))) {
        throw ShaderDeclaredAsAsset(entry: entry, shader: shader);
      }
    }
  }
}

/// The pubspec [yaml] with [entries] added under `flutter: assets:`, its
/// layout, line endings and comments kept. Creates the `flutter` key at
/// the end and the `assets` key when missing.
///
/// [entries] are the entries of [undeclaredAssetEntries]: entries, and
/// files of a folder that holds fonts or shaders.
String declareAssetEntries({
  required String yaml,
  required List<String> entries,
}) {
  if (entries.isEmpty) return yaml;
  final editor = YamlEditor(yaml);
  switch (loadYaml(yaml)) {
    case {'flutter': {'assets': List<Object?>()}}:
      for (final entry in entries) {
        editor.appendToList(['flutter', 'assets'], entry);
      }
    case {'flutter': Map<Object?, Object?>()}:
      editor.update(['flutter', 'assets'], entries);
    case {'flutter': null}:
      editor.update(['flutter'], {'assets': entries});
    default:
      return _withFlutterSection(yaml: yaml, entries: entries);
  }
  return editor.toString();
}

/// [yaml], which has no `flutter:` key, with a `flutter: assets:` section
/// listing [entries] added at its end, where pubspecs keep it, in its line
/// endings.
String _withFlutterSection({
  required String yaml,
  required List<String> entries,
}) {
  final newline = yaml.contains('\r\n') ? '\r\n' : '\n';
  final buffer = StringBuffer(yaml);
  if (yaml.isNotEmpty && !yaml.endsWith('\n')) {
    buffer.write(newline);
  }
  buffer.write('flutter:$newline  assets:$newline');
  for (final entry in entries) {
    buffer.write('    - $entry$newline');
  }
  return buffer.toString();
}
