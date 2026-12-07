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

import 'package:fiber_app/src/assets/pubspec/editing/pubspec_cleanup.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';
import 'package:yaml_edit/yaml_edit.dart';

/// The pubspec [yaml] without the entries of `flutter: assets:`,
/// `flutter: fonts:` and `flutter: shaders:` under [root] whose file or
/// folder no longer exists in the app at [project], with the removed
/// paths.
///
/// A key goes when nothing is left in it, and so does a font family left
/// without fonts; the layout, line endings and comments of the rest are
/// kept, so the diff shows only the removed lines.
///
/// ```dart
/// final cleanup = removeMissingAssets(
///   yaml: yaml,
///   project: '.',
///   root: 'assets',
/// );
/// cleanup.removed; // [assets/old_logo.png]
/// ```
PubspecCleanup removeMissingAssets({
  required String yaml,
  required String project,
  required String root,
}) {
  final assets = _removeMissingAssetEntries(
    yaml: yaml,
    project: project,
    root: root,
  );
  final fonts = _removeMissingFonts(
    yaml: assets.yaml,
    project: project,
    root: root,
  );
  final shaders = _removeMissingShaders(
    yaml: fonts.yaml,
    project: project,
    root: root,
  );
  return PubspecCleanup(
    yaml: shaders.yaml,
    removed: [...assets.removed, ...fonts.removed, ...shaders.removed],
  );
}

/// The pubspec [yaml] without the fonts of `flutter: fonts:` under [root]
/// whose file no longer exists in the app at [project].
PubspecCleanup _removeMissingFonts({
  required String yaml,
  required String project,
  required String root,
}) {
  final families = switch (loadYaml(yaml)) {
    {'flutter': {'fonts': final List<Object?> families}} => families,
    _ => const <Object?>[],
  };
  final editor = YamlEditor(yaml);
  final removed = <String>[];
  var familiesLeft = families.length;
  for (var family = families.length - 1; family >= 0; family--) {
    final fonts = switch (families[family]) {
      {'fonts': final List<Object?> fonts} => fonts,
      _ => const <Object?>[],
    };
    final missing = [
      for (var font = 0; font < fonts.length; font++)
        if (fonts[font] case {'asset': final String asset}
            when _isGone(project: project, root: root, path: asset))
          font,
    ];
    if (missing.isEmpty) continue;
    if (missing.length == fonts.length) {
      editor.remove(['flutter', 'fonts', family]);
      familiesLeft--;
    } else {
      for (final font in missing.reversed) {
        editor.remove(['flutter', 'fonts', family, 'fonts', font]);
      }
    }
    for (final font in missing.reversed) {
      if (fonts[font] case {'asset': final String asset}) {
        removed.insert(0, p.posix.normalize(asset));
      }
    }
  }
  if (removed.isEmpty) return PubspecCleanup(yaml: yaml, removed: removed);
  if (familiesLeft == 0) {
    final cleared = YamlEditor(yaml)..remove(['flutter', 'fonts']);
    return PubspecCleanup(yaml: cleared.toString(), removed: removed);
  }
  return PubspecCleanup(yaml: editor.toString(), removed: removed);
}

/// The pubspec [yaml] without the shaders of `flutter: shaders:` under
/// [root] whose file no longer exists in the app at [project].
PubspecCleanup _removeMissingShaders({
  required String yaml,
  required String project,
  required String root,
}) {
  final shaders = switch (loadYaml(yaml)) {
    {'flutter': {'shaders': final List<Object?> shaders}} => shaders,
    _ => const <Object?>[],
  };
  final missing = [
    for (var index = 0; index < shaders.length; index++)
      if (shaders[index] case final String path
          when _isGone(project: project, root: root, path: path))
        index,
  ];
  if (missing.isEmpty) return PubspecCleanup(yaml: yaml, removed: const []);
  final editor = YamlEditor(yaml);
  if (missing.length == shaders.length) {
    editor.remove(['flutter', 'shaders']);
  } else {
    for (final index in missing.reversed) {
      editor.remove(['flutter', 'shaders', index]);
    }
  }
  return PubspecCleanup(
    yaml: editor.toString(),
    removed: [
      for (final index in missing)
        if (shaders[index] case final String path) p.posix.normalize(path),
    ],
  );
}

/// Whether the file [path], under [root], no longer exists in the app at
/// [project].
bool _isGone({
  required String project,
  required String root,
  required String path,
}) {
  final normalized = p.posix.normalize(path);
  return _isUnder(root: root, path: normalized) &&
      !_exists(project: project, path: normalized);
}

/// The pubspec [yaml] without the entries of `flutter: assets:` under
/// [root] whose file or folder no longer exists in the app at [project].
PubspecCleanup _removeMissingAssetEntries({
  required String yaml,
  required String project,
  required String root,
}) {
  final paths = assetEntryPathsOf(yaml);
  final missing = <int>[];
  final removed = <String>[];
  for (var index = 0; index < paths.length; index++) {
    if (paths[index] case final path?
        when _isUnder(root: root, path: path) &&
            !_exists(project: project, path: path)) {
      missing.add(index);
      removed.add(path);
    }
  }
  if (missing.isEmpty) return PubspecCleanup(yaml: yaml, removed: removed);
  if (missing.length == paths.length) {
    final editor = YamlEditor(yaml)..remove(['flutter', 'assets']);
    return PubspecCleanup(yaml: editor.toString(), removed: removed);
  }
  return PubspecCleanup(
    yaml:
        _withoutLines(yaml: yaml, indexes: missing) ??
        _withoutEntries(yaml: yaml, indexes: missing),
    removed: removed,
  );
}

/// Whether the entry [path] of the app at [project], a file or a folder
/// ending with `/`, exists.
bool _exists({required String project, required String path}) {
  final location = p.join(project, path);
  return path.endsWith('/')
      ? Directory(location).existsSync()
      : File(location).existsSync();
}

/// [yaml] without the entries at [indexes] of `flutter: assets:`, for any
/// layout.
String _withoutEntries({required String yaml, required List<int> indexes}) {
  final editor = YamlEditor(yaml);
  for (final index in indexes.reversed) {
    editor.remove(['flutter', 'assets', index]);
  }
  return editor.toString();
}

/// [yaml] without the lines of the entries at [indexes] of
/// `flutter: assets:`, or `null` when the list is not one path per line
/// (a flow list `[a, b]`, a map entry with flavors).
String? _withoutLines({required String yaml, required List<int> indexes}) {
  final assets = switch (loadYamlNode(yaml)) {
    YamlMap(
      nodes: {'flutter': YamlMap(nodes: {'assets': final YamlList list})},
    ) =>
      list,
    _ => null,
  };
  if (assets == null || assets.style != CollectionStyle.BLOCK) return null;
  final buffer = StringBuffer();
  var cursor = 0;
  for (final index in indexes) {
    final node = assets.nodes[index];
    final start = yaml.lastIndexOf('\n', node.span.start.offset - 1) + 1;
    if (node is! YamlScalar ||
        node.span.text.contains('\n') ||
        yaml.substring(start, node.span.start.offset).trim() != '-') {
      return null;
    }
    final newline = yaml.indexOf('\n', node.span.end.offset);
    final end = newline == -1 ? yaml.length : newline + 1;
    buffer.write(yaml.substring(cursor, start));
    cursor = end;
  }
  buffer.write(yaml.substring(cursor));
  return buffer.toString();
}

/// Whether [path], a file or a folder ending with `/`, is [root] or under
/// it.
bool _isUnder({required String root, required String path}) {
  final withoutSlash = path.endsWith('/')
      ? path.substring(0, path.length - 1)
      : path;
  return withoutSlash == root || p.posix.isWithin(root, withoutSlash);
}
