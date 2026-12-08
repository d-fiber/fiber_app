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

import 'package:fiber_app/src/tooling/assets/generation/dart_string_literal.dart';
import 'package:fiber_app_lints/assets.dart';

/// The imports of the generated file, and how its getters name the types
/// they come from.
///
/// The typed assets come from the runtime library; a model of the app
/// from the library the pubspec names, imported with a prefix (`models1`)
/// so that its names never clash with those of the other imports.
final class GeneratedImports {
  /// The library of the typed assets (`package:fiber_app/fiber_app.dart`).
  final String runtimeImport;

  /// The prefix of each library of a model, by URI.
  final Map<String, String> _prefixes;

  /// The imports the files of [root] need, the typed assets coming from
  /// [runtimeImport].
  factory GeneratedImports({
    required AssetFolder root,
    required String runtimeImport,
  }) {
    final libraries = {
      for (final file in root.allFiles)
        if (file case AssetJsonModelFile(:final model)) model.library,
    }.toList()..sort();
    return GeneratedImports._(
      runtimeImport: runtimeImport,
      prefixes: {
        for (var index = 0; index < libraries.length; index++)
          libraries[index]: 'models${index + 1}',
      },
    );
  }

  const GeneratedImports._({
    required this.runtimeImport,
    required this._prefixes,
  });

  /// The import lines, followed by a blank line.
  String get lines {
    final buffer = StringBuffer()
      ..writeln('import ${dartStringLiteral(runtimeImport)};');
    for (final MapEntry(key: library, value: prefix) in _prefixes.entries) {
      buffer.writeln('import ${dartStringLiteral(library)} as $prefix;');
    }
    return (buffer..writeln()).toString();
  }

  /// The type of the getter of [file]: `GenAssetImage`, or
  /// `GenAssetModelListFile<models1.Product>` for a list of models.
  String typeOf(AssetFile file) => switch (file) {
    AssetJsonModelFile(:final model, :final shape) =>
      '${_modelTypeName(shape)}<${_modelOf(model)}>',
    _ => file.kind.typeName,
  };

  /// The constant expression that gives [file]:
  /// `GenAssetImage('assets/logo.png')`, or
  /// `GenAssetModelFile('assets/shop.json', decode: models1.Shop.fromJson)`.
  String valueOf(AssetFile file) => switch (file) {
    AssetJsonModelFile(:final path, :final model, :final shape) =>
      '${_modelTypeName(shape)}(${dartStringLiteral(path)}, '
          'decode: ${_modelOf(model)}.fromJson)',
    AssetFile(:final kind, :final path) => kind.valueOf(
      dartStringLiteral(path),
    ),
  };

  /// The type that reads a file of [shape].
  static String _modelTypeName(JsonModelShape shape) => switch (shape) {
    JsonModelShape.object => 'GenAssetModelFile',
    JsonModelShape.list => 'GenAssetModelListFile',
  };

  /// The class of [model] behind the prefix of its library.
  String _modelOf(AssetJsonModel model) =>
      '${_prefixes[model.library]}.${model.model}';
}
