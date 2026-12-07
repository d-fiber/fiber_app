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

import 'dart:convert';
import 'dart:io';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:path/path.dart' as p;

/// Every `import` and `export` reached from the Dart files [starts],
/// following the libraries of every package this one resolves, as written.
///
/// It proves what a library pulls in without compiling it: a library that
/// reaches `package:flutter` or `dart:ui` cannot run in the analyzer or in
/// a plain `dart run`.
///
/// ```dart
/// final imports = reachedImports(['lib/main.dart']);
/// expect(imports.where((uri) => uri.startsWith('dart:ui')), isEmpty);
/// ```
Set<String> reachedImports(List<String> starts) {
  final packages = _packageRoots();
  final reached = <String>{};
  final visited = <String>{};
  final pending = [...starts];
  while (pending.isNotEmpty) {
    final path = pending.removeLast();
    if (!visited.add(path)) continue;
    for (final uri in _importsOf(path)) {
      reached.add(uri);
      final file = _fileOf(uri: uri, from: path, packages: packages);
      if (file != null) pending.add(file);
    }
  }
  return reached;
}

/// The imports, exports and parts of the Dart file at [path], as written,
/// with the libraries of their conditions: a code template that holds an
/// `import` in a string is not one.
List<String> _importsOf(String path) => [
  for (final directive in parseString(
    content: File(path).readAsStringSync(),
    throwIfDiagnostics: false,
  ).unit.directives.whereType<UriBasedDirective>()) ...[
    ?directive.uri.stringValue,
    if (directive is NamespaceDirective)
      for (final configuration in directive.configurations)
        ?configuration.uri.stringValue,
  ],
];

/// The file [uri] leads to from the file [from], or `null` for a library of
/// the SDK.
String? _fileOf({
  required String uri,
  required String from,
  required Map<String, String> packages,
}) {
  if (uri.startsWith('dart:')) return null;
  if (!uri.startsWith('package:')) {
    return p.normalize(p.join(p.dirname(from), uri));
  }
  final path = uri.substring('package:'.length);
  final slash = path.indexOf('/');
  final root = packages[path.substring(0, slash)];
  return root == null ? null : p.join(root, path.substring(slash + 1));
}

/// The `lib` folder of each package of `.dart_tool/package_config.json`,
/// by name.
Map<String, String> _packageRoots() {
  final config = File('.dart_tool/package_config.json');
  final json = jsonDecode(config.readAsStringSync()) as Map<String, Object?>;
  return {
    for (final package in json['packages']! as List<Object?>)
      if (package case {
        'name': final String name,
        'rootUri': final String root,
        'packageUri': final String lib,
      })
        name: p.fromUri(
          config.absolute.uri
              .resolve(root.endsWith('/') ? root : '$root/')
              .resolve(lib),
        ),
  };
}
