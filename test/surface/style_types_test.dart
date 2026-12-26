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

import 'package:analyzer/dart/analysis/analysis_context_collection.dart';
import 'package:analyzer/dart/analysis/results.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

/// The folders of `lib/src` that hold the styles, their values and the widgets that draw them.
const List<String> _styleFolders = <String>[
  'widgets/style',
  'widgets/facets',
  'widgets/motion',
  'widgets/surface',
  'widgets/raw/interaction',
  'values/design/color',
  'values/design/geometry',
  'values/design/motion',
  'values/design/presentation',
  'values/design/shadow',
  'values/design/shape',
  'values/design/stroke',
  'values/feedback/haptic',
  'values/feedback/sound',
];

/// The libraries whose types an app reaches only through the library of its family.
const List<String> _flutterLibraries = <String>['package:flutter/', 'dart:ui', 'package:vector_math/'];

void main() {
  test(
    'every Flutter type the public API of the styles takes or gives comes from the libraries of the families',
    () async {
      // Arrange
      final api = await _StyleApi.read();

      // Act
      final missing = api.flutterTypes.entries
          .where((entry) => api.exported(entry.key.name!) != entry.key)
          .map((entry) => '${entry.key.name} (${entry.key.library.uri}), in ${entry.value}')
          .toList();

      // Assert
      expect(api.flutterTypes, isNotEmpty);
      expect(missing, isEmpty);
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );
}

/// The public API of the styles, resolved by the analyzer from the sources of fiber_app.
final class _StyleApi {
  /// What `mobile.dart`, whose common API every family library shares, exports under a name, if anything.
  final Element? Function(String name) exported;

  /// Each Flutter type the API names, with the first file that names it.
  final Map<InterfaceElement, String> flutterTypes;

  const _StyleApi({required this.exported, required this.flutterTypes});

  static Future<_StyleApi> read() async {
    final lib = p.normalize(p.absolute('lib'));
    final config = jsonDecode(File('.dart_tool/package_config.json').readAsStringSync()) as Map<String, Object?>;
    final packages = (config['packages']! as List<Object?>).cast<Map<String, Object?>>();
    final flutter = packages.firstWhere((package) => package['name'] == 'flutter');
    final flutterRoot = p.fromUri(Directory('.dart_tool').absolute.uri.resolve('${flutter['rootUri']}'));
    final sdk = p.normalize(p.join(flutterRoot, '..', '..', 'bin', 'cache', 'dart-sdk'));
    final session = AnalysisContextCollection(
      includedPaths: <String>[lib],
      sdkPath: sdk,
    ).contextFor(lib).currentSession;
    final app = await session.getResolvedLibrary(p.join(lib, 'mobile.dart'));
    if (app is! ResolvedLibraryResult) throw StateError('$app');
    final types = <InterfaceElement, String>{};
    for (final folder in _styleFolders) {
      final files = Directory(p.join(lib, 'src', folder)).listSync(recursive: true).whereType<File>();
      for (final file in files.where((file) => file.path.endsWith('.dart'))) {
        final result = await session.getResolvedLibrary(file.path);
        if (result is NotLibraryButPartResult) continue;
        if (result is! ResolvedLibraryResult) throw StateError('$result');
        _collect(
          library: result.element,
          into: types,
          file: p.relative(file.path, from: lib),
        );
      }
    }
    return _StyleApi(exported: app.element.exportNamespace.get2, flutterTypes: types);
  }

  /// Adds to [into] the Flutter types the public declarations of [library] name, their fields through their
  /// getters, apart from the members that override one of Flutter, which an app never writes.
  static void _collect({
    required LibraryElement library,
    required Map<InterfaceElement, String> into,
    required String file,
  }) {
    void visit(DartType type) {
      if (type is InterfaceType) {
        final element = type.element;
        final uri = element.library.uri.toString();
        if (_flutterLibraries.any(uri.startsWith)) into.putIfAbsent(element, () => file);
        type.typeArguments.forEach(visit);
      } else if (type is FunctionType) {
        visit(type.returnType);
        for (final parameter in type.formalParameters) {
          visit(parameter.type);
        }
      }
    }

    void visitExecutable(ExecutableElement executable) {
      if (!executable.isPublic || executable.metadata.hasOverride) return;
      visit(executable.returnType);
      for (final parameter in executable.formalParameters) {
        visit(parameter.type);
      }
    }

    final declarations = <InterfaceElement>[
      ...library.classes,
      ...library.mixins,
      ...library.enums,
      ...library.extensionTypes,
    ];
    for (final declaration in declarations.where((declaration) => declaration.isPublic)) {
      if (declaration.metadata.hasInternal) continue;
      declaration.constructors.forEach(visitExecutable);
      declaration.methods.forEach(visitExecutable);
      declaration.getters.forEach(visitExecutable);
    }
    for (final function in library.topLevelFunctions) {
      if (!function.metadata.hasInternal) visitExecutable(function);
    }
  }
}
