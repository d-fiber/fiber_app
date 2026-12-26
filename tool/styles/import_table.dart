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

/// Where each type a generated file names comes from.
library;

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:fiber_app_spec/fiber_app_spec.dart';

/// The library of every type a file of the styles may name, so that the file imports exactly what it uses.
///
/// A value or an enum of fiber_app comes from the file the description gives it. A type of Flutter or Dart comes
/// from `package:flutter/widgets.dart`, unless `lib/src/libraries/flutter_surface.dart`, the list of the Flutter types
/// fiber_app hands to an app, shows it from another library, such as `BoxHeightStyle` from `dart:ui`.
final class ImportTable {
  /// The library of each type that has one, by name.
  final Map<String, String> libraries;

  const ImportTable._(this.libraries);

  /// The libraries of the types of [spec], with those `flutter_surface.dart` shows in [flutterSurface], its source.
  factory ImportTable.of(Spec spec, {required String flutterSurface}) {
    final libraries = <String, String>{};
    final unit = parseString(content: flutterSurface, throwIfDiagnostics: false).unit;
    for (final directive in unit.directives.whereType<ExportDirective>()) {
      final uri = directive.uri.stringValue;
      if (uri == null || uri.startsWith('package:fiber_app/') || uri.startsWith('package:material_ui/')) continue;
      for (final combinator in directive.combinators.whereType<ShowCombinator>()) {
        for (final name in combinator.shownNames) {
          libraries[name.name] = uri;
        }
      }
    }
    for (final value in spec.values) {
      if (value.file.isNotEmpty) libraries[value.name] = packageOf(value.file);
      if (value is SealedValueSpec) {
        for (final variant in value.variants) {
          libraries[variant.name] = packageOf(value.file);
        }
      }
    }
    for (final value in spec.enums) {
      if (value.file.isNotEmpty) libraries[value.name] = packageOf(value.file);
    }
    for (final facet in spec.facets) {
      libraries[facet.className] = packageOf(facet.file);
      libraries[facet.mixin] = packageOf(mixinFileOf(facet));
    }
    for (final style in spec.styles) {
      libraries[style.name] = packageOf(style.file);
    }
    return ImportTable._(libraries);
  }

  /// The `package:fiber_app` URI of [file], a path from `lib` as the description gives it.
  static String packageOf(String file) => 'package:fiber_app/$file';

  /// The path from `lib` of the file of the mixin of [facet], next to its class: `has_sizing.dart` for `HasSizing`.
  static String mixinFileOf(FacetSpec facet) =>
      '${facet.file.substring(0, facet.file.lastIndexOf('/'))}/${snakeCase(facet.mixin)}.dart';

  /// [name] in snake case: `has_focus_ring` for `HasFocusRing`.
  static String snakeCase(String name) =>
      name.replaceAllMapped(RegExp('(?<!^)([A-Z])'), (match) => '_${match[1]}').toLowerCase();

  /// The sorted import directives of a file at [file] that names the types [names] and imports [extra] too.
  ///
  /// A name of a built-in type, such as `double`, imports nothing; any other name without a library of its own
  /// imports `package:flutter/widgets.dart`. The file never imports itself.
  String directivesFor({
    required Iterable<String> names,
    required String file,
    Iterable<String> extra = const <String>[],
  }) {
    final own = packageOf(file);
    final uris = <String>{...extra};
    for (final name in names) {
      if (DartCoreTypes.builtIn.contains(name)) continue;
      uris.add(libraries[name] ?? 'package:flutter/widgets.dart');
    }
    uris.remove(own);
    final dart = uris.where((uri) => uri.startsWith('dart:')).toList()..sort();
    final packages = uris.where((uri) => !uri.startsWith('dart:')).toList()..sort();
    return <String>[
      if (dart.isNotEmpty) dart.map((uri) => "import '$uri';\n").join(),
      if (packages.isNotEmpty) packages.map((uri) => "import '$uri';\n").join(),
    ].join('\n');
  }
}

/// The names of the types every Dart file knows without an import.
abstract final class DartCoreTypes {
  /// The built-in types of Dart.
  static const List<String> builtIn = <String>[
    'bool',
    'int',
    'double',
    'num',
    'String',
    'Object',
    'List',
    'Map',
    'Set',
    'Iterable',
    'Duration',
    'DateTime',
    'Uri',
    'Function',
    'dynamic',
    'void',
  ];
}
