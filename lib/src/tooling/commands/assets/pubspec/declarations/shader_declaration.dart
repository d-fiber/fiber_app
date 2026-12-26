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

import 'package:fiber_app/src/tooling/commands/assets/pubspec/declarations/flutter_key.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:yaml/yaml.dart';
import 'package:yaml_edit/yaml_edit.dart';

/// The shaders of [root] that `flutter: shaders:` of the pubspec [yaml]
/// does not declare yet, in the order of their paths.
///
/// Flutter compiles a shader only when this section names it, so a shader
/// missing from it fails to load at run time.
List<String> undeclaredShaders({required AssetFolder root, required String yaml}) {
  final declared = declaredShaders(yaml);
  return [
    for (final file in root.allFiles)
      if (file.kind == AssetKind.shader && !declared.contains(file.path)) file.path,
  ];
}

/// The pubspec [yaml] with [shaders] added under `flutter: shaders:`, its
/// layout, line endings and comments kept:
///
/// ```yaml
/// flutter:
///   shaders:
///     - assets/shaders/ripple.frag
/// ```
String declareShaders({required String yaml, required List<String> shaders}) {
  if (shaders.isEmpty) return yaml;
  final text = withFlutterKey(yaml);
  final editor = YamlEditor(text);
  switch (loadYaml(text)) {
    case {'flutter': {'shaders': List<Object?>()}}:
      for (final shader in shaders) {
        editor.appendToList(['flutter', 'shaders'], shader);
      }
    case {'flutter': Map<Object?, Object?>()}:
      editor.update(['flutter', 'shaders'], shaders);
    default:
      editor.update(['flutter'], {'shaders': shaders});
  }
  return editor.toString();
}
