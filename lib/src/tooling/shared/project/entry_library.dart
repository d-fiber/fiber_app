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

import 'package:yaml/yaml.dart';

/// The library of fiber_app the generated code of an app imports, the one
/// of the family its pubspec [yaml] names under `fiber: family:`:
/// `package:fiber_app/mobile.dart`, `package:fiber_app/desktop.dart` or
/// `package:fiber_app/web.dart`.
///
/// A pubspec that names no family Fiber knows, an invalid one or none at
/// all gives the mobile library, the family `fiber create` picks when it is
/// asked for none.
///
/// ```dart
/// entryLibraryOf('name: shop\nfiber:\n  family: desktop\n'); // package:fiber_app/desktop.dart
/// entryLibraryOf(null); // package:fiber_app/mobile.dart
/// ```
String entryLibraryOf(String? yaml) => 'package:fiber_app/${_familyOf(yaml)}.dart';

const List<String> _families = <String>['mobile', 'desktop', 'web'];

String _familyOf(String? yaml) {
  if (yaml == null) return _families.first;
  try {
    final pubspec = loadYaml(yaml);
    final fiber = pubspec is YamlMap ? pubspec['fiber'] : null;
    final family = fiber is YamlMap ? fiber['family'] : null;
    return family is String && _families.contains(family) ? family : _families.first;
  } on YamlException {
    return _families.first;
  }
}
