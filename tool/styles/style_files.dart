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

/// Every file the generator of the styles writes, from the description of `fiber_app_spec`.
library;

import 'dart:io';

import 'package:dart_style/dart_style.dart';
import 'package:fiber_app_spec/fiber_app_spec.dart';

import 'doc_comment.dart';
import 'facet_sources.dart';
import 'import_table.dart';
import 'style_sources.dart';
import 'written_file.dart';

/// The files of the styles of a checkout of fiber_app, as the description says they are.
///
/// The generator owns, and writes again on every run, the class and the mixin of each facet, `FacetKind`, each
/// style and the enum of the parts of each composed style, in its own file. It writes an enum or a value with fields
/// only while its file does not exist: the code then belongs to fiber_app, which gives some of them members of their
/// own, such as `lerp`. Every file it writes is exported by `lib/src/libraries/common_api.dart`, which the library of
/// each family exports.
final class StyleFiles {
  /// The description.
  final Spec spec;

  /// The folder of fiber_app.
  final String root;

  /// Why a file of the description cannot be written, such as a sealed value whose file is missing.
  final List<String> faults = <String>[];
  late final ImportTable _imports = ImportTable.of(
    spec: spec,
    flutterSurface: _read('lib/src/libraries/flutter_surface.dart') ?? '',
  );
  late final String _header = WrittenFile.parse(_read(_library) ?? '').header;
  late final DartFormatter _formatter = DartFormatter(
    languageVersion: DartFormatter.latestLanguageVersion,
    pageWidth: pageWidth,
  );
  static const String _library = 'lib/src/libraries/common_api.dart';

  /// The files of [spec] in the checkout of fiber_app at [root].
  StyleFiles({required this.spec, required this.root});

  /// Each file as it should be, by its path from [root].
  Map<String, String> render() {
    final files = <String, String>{};
    for (final facet in spec.facets) {
      final source = DataClassSource(
        name: facet.className,
        doc: facet.doc,
        fields: facet.fields,
        written: _written(facet.file),
      );
      files['lib/${facet.file}'] = _source(
        file: facet.file,
        declaration: source.declaration,
        names: source.typeNames,
        extra: const <String>[CoreFiles.parity],
      );
      final mixin = FacetMixinSource(facet: facet, written: _written(ImportTable.mixinFileOf(facet)));
      final mixinFile = ImportTable.mixinFileOf(facet);
      files['lib/$mixinFile'] = _source(file: mixinFile, declaration: mixin.declaration, extra: mixin.imports);
    }
    final kinds = FacetKindSource(facets: spec.facets, written: _written(CoreFiles.facetKind));
    files['lib/${CoreFiles.facetKind}'] = _source(
      file: CoreFiles.facetKind,
      declaration: kinds.declaration,
      extra: const <String>[CoreFiles.platformFamily],
    );
    for (final style in spec.styles) {
      final source = StyleClassSource(
        style: style,
        facets: <FacetSpec>[for (final name in style.facets) ?spec.facetNamed(name)],
        written: _written(style.file),
      );
      files['lib/${style.file}'] = _source(
        file: style.file,
        declaration: source.declaration,
        names: source.typeNames,
        extra: source.coreImports,
      );
      if (!style.isComposed) continue;
      final partFile = StyleClassSource.partEnumFileOf(style);
      files['lib/$partFile'] = _source(
        file: partFile,
        declaration: PartEnumSource(style: style, written: _written(partFile)).declaration,
      );
    }
    for (final value in spec.enums) {
      if (value.origin != EnumOrigin.fiber || value.file.isEmpty || _exists(value.file)) continue;
      files['lib/${value.file}'] = _source(file: value.file, declaration: NewEnumSource(value).declaration);
    }
    for (final value in spec.values) {
      if (value.file.isEmpty || _exists(value.file)) continue;
      if (value is! DataValueSpec) {
        faults.add('${value.name}: write lib/${value.file} by hand, the generator only starts values with fields.');
        continue;
      }
      final source = DataClassSource(
        name: value.name,
        doc: value.doc,
        fields: value.fields,
        written: const WrittenFile.empty(),
      );
      files['lib/${value.file}'] = _source(
        file: value.file,
        declaration: source.declaration,
        names: source.typeNames,
        extra: const <String>[CoreFiles.parity],
      );
    }
    files[_library] = _exported(
      library: _read(_library) ?? '',
      files: files.keys.map((path) => path.substring('lib/'.length)).toList(),
    );
    return files;
  }

  /// [library] with an export of each file of [files] it does not export yet, in the order of the exports.
  static String _exported({required String library, required List<String> files}) {
    final lines = library.split('\n');
    final exports = <String>[
      for (final line in lines)
        if (line.startsWith("export 'package:fiber_app/src/")) line,
    ];
    for (final file in files) {
      final export = "export '${ImportTable.packageOf(file)}';";
      if (exports.any((line) => line == export || line.startsWith('${export.substring(0, export.length - 1)} '))) {
        continue;
      }
      final next = lines.indexWhere(
        (line) => line.startsWith("export 'package:fiber_app/src/") && _uriOf(line).compareTo(_uriOf(export)) > 0,
      );
      final last = lines.lastIndexWhere((line) => line.startsWith("export 'package:fiber_app/src/"));
      lines.insert(next == -1 ? last + 1 : next, export);
      exports.add(export);
    }
    return lines.join('\n');
  }

  static String _uriOf(String export) => export.split("'")[1];

  String _source({
    required String file,
    required String declaration,
    Iterable<String> names = const <String>[],
    Iterable<String> extra = const <String>[],
  }) {
    final directives = _imports.directivesFor(names: names, file: file, extra: extra);
    return _formatter.format('$_header\n\n$directives\n$declaration');
  }

  WrittenFile _written(String file) {
    final source = _read('lib/$file');
    return source == null ? const WrittenFile.empty() : WrittenFile.parse(source);
  }

  bool _exists(String file) => File('$root/lib/$file').existsSync();

  String? _read(String path) {
    final file = File('$root/$path');
    return file.existsSync() ? file.readAsStringSync() : null;
  }
}
