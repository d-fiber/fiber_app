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

import 'package:analyzer/dart/analysis/analysis_context.dart';
import 'package:analyzer/dart/analysis/analysis_context_collection.dart';
import 'package:analyzer/dart/analysis/results.dart';
import 'package:analyzer/diagnostic/diagnostic.dart';
import 'package:fiber_app/src/navigator/builder/model/view_declaration.dart';
import 'package:fiber_app/src/navigator/builder/reading/views/view_reader.dart';
import 'package:fiber_app/src/navigator/builder/writing/routes_library_writer.dart';
import 'package:path/path.dart' as p;
import 'package:source_gen/source_gen.dart';

/// What the builder made of the files of one scenario.
final class BuildOutcome {
  /// The views the reader found, empty when it stopped.
  final List<ViewDeclaration> views;

  /// The message the build stopped with, `null` when it went through.
  final String? error;

  /// The generated `app_routes.g.dart`, `null` when the build stopped or
  /// found no view.
  final String? code;

  /// The compile errors of the generated file and of the usage file.
  final List<String> compileErrors;

  /// The outcome of a build that stopped with [error], or wrote [code]
  /// whose compile errors are [compileErrors].
  const BuildOutcome({
    required this.views,
    required this.error,
    required this.code,
    required this.compileErrors,
  });

  @override
  String toString() =>
      'error: $error\ncompile errors: ${compileErrors.join('\n')}\n$code';
}

/// A package `app` on disk, resolved by the analyzer with the real
/// `navigator` and Flutter, in which each scenario writes its views in a
/// folder of its own and runs both passes of the builder on them.
final class ViewFixture {
  final String _root;
  final AnalysisContext _context;

  ViewFixture._({required this._root, required this._context});

  /// A new package in the temporary folder.
  static Future<ViewFixture> create() async {
    final root = (await Directory.systemTemp.createTemp('navigator_fixture'))
        .resolveSymbolicLinksSync();
    final source = File('.dart_tool/package_config.json');
    final json = jsonDecode(source.readAsStringSync()) as Map<String, Object?>;
    final packages = [
      for (final package in json['packages']! as List<Object?>)
        _absolute(
          package: package! as Map<String, Object?>,
          config: source.absolute.uri,
        ),
      {'name': 'app', 'rootUri': '../', 'packageUri': 'lib/'},
    ];
    File(p.join(root, '.dart_tool', 'package_config.json'))
      ..createSync(recursive: true)
      ..writeAsStringSync(
        jsonEncode({'configVersion': 2, 'packages': packages}),
      );
    File(p.join(root, 'pubspec.yaml')).writeAsStringSync('name: app\n');
    Directory(p.join(root, 'lib')).createSync();
    final flutter = packages.firstWhere(
      (package) => package['name'] == 'flutter',
    );
    final sdk = p.join(
      p.fromUri(Uri.parse('${flutter['rootUri']}')),
      '..',
      '..',
      'bin',
      'cache',
      'dart-sdk',
    );
    final collection = AnalysisContextCollection(
      includedPaths: [root],
      sdkPath: p.normalize(sdk),
    );
    return ViewFixture._(root: root, context: collection.contextFor(root));
  }

  static Map<String, Object?> _absolute({
    required Map<String, Object?> package,
    required Uri config,
  }) => {...package, 'rootUri': '${config.resolve('${package['rootUri']}')}'};

  /// Deletes the package.
  void dispose() => Directory(_root).deleteSync(recursive: true);

  /// Writes [files] (paths relative to `lib/<scenario>/`) and runs the
  /// builder on them, with `lib/<scenario>` as its root. [usage], when
  /// given, is a library that uses the generated code, checked with it:
  /// it imports `gen/app_routes.g.dart` as `package:app/<scenario>/gen/...`.
  Future<BuildOutcome> build({
    required String scenario,
    required Map<String, String> files,
    String? usage,
  }) async {
    final folder = 'lib/$scenario';
    final paths = <String>[];
    for (final MapEntry(:key, :value) in files.entries) {
      paths.add(_write(relative: '$folder/$key', content: value));
    }
    final generated = p.join(_root, folder, 'gen', 'app_routes.g.dart');
    final usagePath = p.join(_root, folder, 'usage.dart');
    await _context.applyPendingFileChanges();
    final views = <ViewDeclaration>[];
    try {
      final reader = ViewReader(folder);
      for (final path in paths) {
        if (!ViewReader.mayDeclareView(File(path).readAsStringSync())) continue;
        final result = await _context.currentSession.getResolvedLibrary(path);
        if (result is ResolvedLibraryResult) {
          final relative = p.relative(path, from: _root);
          views.addAll(reader.viewsOf(library: result.element, path: relative));
        }
      }
      if (views.isEmpty) {
        return BuildOutcome(
          views: views,
          error: null,
          code: null,
          compileErrors: const [],
        );
      }
      final code = writeRoutes(views);
      _write(relative: '$folder/gen/app_routes.g.dart', content: code);
      if (usage != null) {
        _write(relative: '$folder/usage.dart', content: usage);
      }
      await _context.applyPendingFileChanges();
      return BuildOutcome(
        views: views,
        error: null,
        code: code,
        compileErrors: [
          ...await _errorsOf(generated),
          if (usage != null) ...await _errorsOf(usagePath),
        ],
      );
    } on InvalidGenerationSourceError catch (error) {
      return BuildOutcome(
        views: views,
        error: error.message,
        code: null,
        compileErrors: const [],
      );
    }
  }

  String _write({required String relative, required String content}) {
    final path = p.join(_root, relative);
    File(path)
      ..createSync(recursive: true)
      ..writeAsStringSync(content);
    _context.changeFile(path);
    return path;
  }

  Future<List<String>> _errorsOf(String path) async {
    final result = await _context.currentSession.getErrors(path);
    if (result is! ErrorsResult) return ['$path: $result'];
    return [
      for (final diagnostic in result.diagnostics)
        if (diagnostic.severity == Severity.error)
          '${p.basename(path)}:${diagnostic.offset}: ${diagnostic.message}',
    ];
  }
}

/// A view file of a scenario: the imports, then [body].
String viewFile({required String body, List<String> imports = const []}) => [
  "import 'package:flutter/widgets.dart';",
  "import 'package:fiber_app/fiber_app.dart';",
  for (final import in imports) "import '$import';",
  '',
  body,
].join('\n');

/// A view [className] named [name] (its class name without `View` when
/// `null`) whose constructor takes [parameters]
/// (`required this.id`) and declares [fields] (`final int id;`).
String simpleView({
  required String className,
  String? name,
  String parameters = '',
  String fields = '',
  String annotation = '',
  List<String> imports = const [],
}) => viewFile(
  body:
      '''
@NavigatorView(name: '${name ?? _lowerFirst(className)}'$annotation)
final class $className extends StatelessWidget {
  const $className({super.key${parameters.isEmpty ? '' : ', $parameters'}});

  $fields

  @override
  Widget build(BuildContext context) => const SizedBox();
}
''',
  imports: imports,
);

String _lowerFirst(String text) =>
    text.substring(0, 1).toLowerCase() +
    text.substring(1).replaceAll('View', '');

/// A library of scenario [scenario] that runs [body] against its generated
/// code, with [imports] of its own.
String usageOf({
  required String scenario,
  required String body,
  List<String> imports = const [],
}) => [
  "import 'package:flutter/widgets.dart';",
  "import 'package:app/$scenario/gen/app_routes.g.dart';",
  for (final import in imports) "import '$import';",
  '',
  'void use(BuildContext context) {',
  body,
  '}',
].join('\n');
