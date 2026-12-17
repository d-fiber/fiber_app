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
import 'package:analyzer/dart/constant/value.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:fiber_app/fiber_app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

/// The libraries of the facets and of their mixins, resolved by the analyzer
/// from the sources of fiber_app, so that the list of [FiberFacetKind] is
/// checked against the classes it names.
final class _Sources {
  final Map<String, ClassElement> facets;
  final Map<String, MixinElement> mixins;

  const _Sources({required this.facets, required this.mixins});

  static Future<_Sources> read() async {
    final widgets = p.normalize(p.absolute('lib/src/widgets'));
    final config = jsonDecode(File('.dart_tool/package_config.json').readAsStringSync()) as Map<String, Object?>;
    final packages = (config['packages']! as List<Object?>).cast<Map<String, Object?>>();
    final flutter = packages.firstWhere((package) => package['name'] == 'flutter');
    final flutterRoot = p.fromUri(Directory('.dart_tool').absolute.uri.resolve('${flutter['rootUri']}'));
    final sdk = p.normalize(p.join(flutterRoot, '..', '..', 'bin', 'cache', 'dart-sdk'));
    final collection = AnalysisContextCollection(includedPaths: <String>[widgets], sdkPath: sdk);
    final context = collection.contextFor(widgets);
    final facets = <String, ClassElement>{};
    final mixins = <String, MixinElement>{};
    final files = Directory(widgets).listSync(recursive: true).whereType<File>().where((file) {
      final name = p.basename(file.path);
      return (name.startsWith('fiber_') && name.endsWith('_facet.dart')) || name.startsWith('has_');
    });
    for (final file in files) {
      final result = await context.currentSession.getResolvedLibrary(file.path);
      if (result is! ResolvedLibraryResult) throw StateError('$result');
      for (final element in result.element.classes) {
        if (element.name case final name?) facets[name] = element;
      }
      for (final element in result.element.mixins) {
        if (element.name case final name?) mixins[name] = element;
      }
    }
    return _Sources(facets: facets, mixins: mixins);
  }
}

String _capitalized(String name) => '${name[0].toUpperCase()}${name.substring(1)}';

void main() {
  late _Sources sources;

  setUpAll(() async => sources = await _Sources.read());

  test('each kind names a facet class whose fields are its fields, in order, all of them unset by default', () {
    // Arrange
    final mismatches = <String>[];

    // Act
    for (final kind in FiberFacetKind.values) {
      final facet = sources.facets['Fiber${_capitalized(kind.name)}Facet'];
      if (facet == null) {
        mismatches.add('${kind.name}: no facet class');
        continue;
      }
      final fields = <String>[
        for (final field in facet.fields)
          if (!field.isStatic && field.name != null) field.name!,
      ];
      if (fields.join(',') != kind.fields.join(',')) mismatches.add('${kind.name}: $fields != ${kind.fields}');
      for (final field in facet.fields) {
        if (!field.isStatic && field.type.nullabilitySuffix.name != 'question') {
          mismatches.add('${kind.name}.${field.name} is required');
        }
      }
    }

    // Assert
    expect(mismatches, isEmpty);
    expect(sources.facets, hasLength(FiberFacetKind.values.length));
  });

  test('each kind has one mixin, marked with it, whose getter is named after the parameter and gives the facet', () {
    // Arrange
    final mismatches = <String>[];

    // Act
    for (final kind in FiberFacetKind.values) {
      final mixin = sources.mixins['Has${_capitalized(kind.name)}'];
      if (mixin == null) {
        mismatches.add('${kind.name}: no mixin');
        continue;
      }
      final marks = <DartObject>[
        for (final annotation in mixin.metadata.annotations)
          if (annotation.computeConstantValue() case final value?)
            if (value.type?.element?.name == 'FiberFacetMixin') value,
      ];
      final marked = marks.isEmpty ? null : marks.single.getField('kind')?.getField('_name')?.toStringValue();
      if (marked != kind.name) mismatches.add('${kind.name}: marked $marked');
      final getter = mixin.getters.where((getter) => getter.name == kind.parameterName).firstOrNull;
      final returned = getter?.returnType.element?.name;
      if (returned != 'Fiber${_capitalized(kind.name)}Facet') mismatches.add('${kind.name}: getter gives $returned');
    }

    // Assert
    expect(mismatches, isEmpty);
    expect(sources.mixins, hasLength(FiberFacetKind.values.length));
  });
}
