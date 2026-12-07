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

import 'package:fiber_app/src/assets/pubspec/editing/block_list.dart';
import 'package:fiber_app/src/assets/pubspec/editing/flutter_key.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:yaml/yaml.dart';
import 'package:yaml_edit/yaml_edit.dart';

/// The font files of [root] that `flutter: fonts:` of the pubspec [yaml]
/// does not declare yet, in the order of their paths.
///
/// A file declared by hand, under any family, is left as it is.
List<AssetFontFile> undeclaredFonts({
  required AssetFolder root,
  required String yaml,
}) {
  final declared = declaredFontFamilies(yaml);
  return [
    for (final file in root.allFiles)
      if (file is AssetFontFile && !declared.containsKey(file.path)) file,
  ];
}

/// The pubspec [yaml] with [fonts] declared under `flutter: fonts:`, each
/// with the `weight` and `style` of its face, its layout, line endings
/// and comments kept.
///
/// A font joins the family of its name when the pubspec has one, else a
/// new family at the end. The `weight` is written unless it is 400 and the
/// `style` only for an italic, as Flutter reads them:
///
/// ```yaml
/// flutter:
///   fonts:
///     - family: Poppins
///       fonts:
///         - asset: assets/fonts/Poppins-Regular.ttf
///         - asset: assets/fonts/Poppins-BoldItalic.ttf
///           weight: 700
///           style: italic
/// ```
String declareFonts({
  required String yaml,
  required List<AssetFontFile> fonts,
}) {
  if (fonts.isEmpty) return yaml;
  final byFamily = <String, List<AssetFontFile>>{};
  for (final font in fonts) {
    byFamily.putIfAbsent(font.face.family, () => []).add(font);
  }
  var text = withFlutterKey(yaml);
  for (final MapEntry(key: family, value: files) in byFamily.entries) {
    text = _withFamilyFonts(yaml: text, family: family, files: files);
  }
  return text;
}

/// [yaml] with [files] declared in [family], which joins the families of
/// `flutter: fonts:`, or creates that list.
String _withFamilyFonts({
  required String yaml,
  required String family,
  required List<AssetFontFile> files,
}) {
  final flutter = switch (loadYamlNode(yaml)) {
    YamlMap(:final nodes) => nodes['flutter'],
    _ => null,
  };
  final families = switch (flutter) {
    YamlMap(:final nodes) => nodes['fonts'],
    _ => null,
  };
  final editor = YamlEditor(yaml);
  final newFamily = {
    'family': family,
    'fonts': [for (final file in files) _entryOf(file)],
  };
  if (families is! YamlList) {
    if (flutter is YamlMap) {
      editor.update(['flutter', 'fonts'], [newFamily]);
    } else {
      editor.update(
        ['flutter'],
        {
          'fonts': [newFamily],
        },
      );
    }
    return editor.toString();
  }
  final index = families.nodes.indexWhere(
    (node) =>
        node is YamlMap &&
        node['family'] == family &&
        node.nodes['fonts'] is YamlList,
  );
  if (index == -1) {
    return appendToBlockList(
          yaml: yaml,
          list: families,
          lines: _familyLines(family: family, files: files),
        ) ??
        (editor..appendToList(['flutter', 'fonts'], newFamily)).toString();
  }
  final declared = families.nodes[index];
  if (declared is YamlMap) {
    if (declared.nodes['fonts'] case final YamlList list) {
      if (appendToBlockList(
            yaml: yaml,
            list: list,
            lines: [for (final file in files) ..._entryLines(file)],
          )
          case final appended?) {
        return appended;
      }
    }
  }
  for (final file in files) {
    editor.appendToList(['flutter', 'fonts', index, 'fonts'], _entryOf(file));
  }
  return editor.toString();
}

/// The lines of a new family [family] made of [files], as an item of
/// `flutter: fonts:`.
List<String> _familyLines({
  required String family,
  required List<AssetFontFile> files,
}) => [
  '- family: ${yamlScalar(family)}',
  '  fonts:',
  for (final file in files)
    for (final line in _entryLines(file)) '    $line',
];

/// The lines of the entry of [font], as an item of the `fonts:` of its
/// family.
List<String> _entryLines(AssetFontFile font) => [
  '- asset: ${yamlScalar(font.path)}',
  if (font.face.weight != FontFace.regularWeight)
    '  weight: ${font.face.weight}',
  if (font.face.isItalic) '  style: italic',
];

/// The entry of [font] under `fonts:` of its family.
Map<String, Object> _entryOf(AssetFontFile font) => {
  'asset': font.path,
  if (font.face.weight != FontFace.regularWeight) 'weight': font.face.weight,
  if (font.face.isItalic) 'style': 'italic',
};
