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

@Timeout(Duration(minutes: 2))
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../support/bin_runner.dart';
import '../support/sdk_tools.dart' show dartTool;

/// Runs `dart run fiber_app:<script>` with [arguments] in [app], through
/// [runBin]: the script of this package, with the packages it resolves,
/// started without the build hooks `dart run` would run for every package
/// of the app first, which download or compile native libraries and once
/// held a continuous integration for more than five minutes.
Future<ProcessResult> _runScript({
  required String script,
  List<String> arguments = const <String>[],
  required String app,
}) => runBin(script: script, arguments: arguments, app: app);

/// Runs `dart analyze` with [arguments] in [folder], with the Dart SDK of
/// the Flutter SDK that runs the tests.
Future<ProcessResult> _analyze({required List<String> arguments, required String folder}) =>
    Process.run(dartTool, ['analyze', ...arguments], workingDirectory: folder);

/// A temporary Flutter app named `shop` that depends on this fiber_app,
/// holding [files] with their texts. Its packages are those this package
/// resolves, written to its `.dart_tool/package_config.json`, with no
/// `pub get` and no network.
String _appWithFiberApp(Map<String, String> files) {
  final config = File('.dart_tool/package_config.json').absolute;
  final json = jsonDecode(config.readAsStringSync()) as Map<String, Object?>;
  final packages = <Map<String, Object?>>[
    for (final package in (json['packages']! as List<Object?>).cast<Map<String, Object?>>())
      if (package['name'] != 'shop') {...package, 'rootUri': '${config.uri.resolve('${package['rootUri']}')}'},
    <String, Object?>{'name': 'shop', 'rootUri': '../', 'packageUri': 'lib/', 'languageVersion': '3.13'},
  ];
  return appWith({
    'pubspec.yaml':
        'name: shop\nenvironment:\n  sdk: ">=3.13.0 <4.0.0"\n'
        'dependencies:\n  flutter:\n    sdk: flutter\n'
        '  fiber_app:\n    path: ${Directory.current.path}\n',
    '.dart_tool/package_config.json': jsonEncode(<String, Object?>{'configVersion': 2, 'packages': packages}),
    ...files,
  });
}

void main() {
  test('dart run fiber_app:assets groups the files of one name', () async {
    // Arrange
    final app = _appWithFiberApp({'assets/images/logo.png': '', 'assets/images/logo.svg': ''});

    // Act
    final result = await _runScript(script: 'assets', app: app);

    // Assert
    expect(result.exitCode, 0, reason: '${result.stderr}');
    expect(
      File(p.join(app, 'lib/gen/app/assets.g.dart')).readAsStringSync(),
      contains("GenAssetSvg get svg => const GenAssetSvg('assets/images/logo.svg');"),
    );
    expect(
      File(p.join(app, 'pubspec.yaml')).readAsStringSync(),
      endsWith('flutter:\n  assets:\n    - assets/images/\n'),
    );
  });

  test('dart run fiber_app:assets_clean renames the getter it changes', () async {
    // Arrange
    final app = _appWithFiberApp({
      'assets/images/logo.png': '',
      'assets/images/logo.svg': '',
      'lib/main.dart': 'final logo = Assets.images.logo.png;\n',
    });

    // Act
    final result = await _runScript(script: 'assets_clean', arguments: ['--yes'], app: app);

    // Assert
    expect(result.exitCode, 0, reason: '${result.stderr}');
    expect(File(p.join(app, 'assets/images/logo.svg')).existsSync(), isFalse);
    expect(File(p.join(app, 'lib/main.dart')).readAsStringSync(), 'final logo = Assets.images.logo;\n');
  });

  test('the typed assets it writes compile in an app of fiber_app', () async {
    // Arrange
    final app = _appWithFiberApp({
      'assets/images/logo.png': '',
      'assets/images/logo.svg': '<svg xmlns="http://www.w3.org/2000/svg"/>',
      'assets/data/products.json': '[]',
      'assets/data/prices.csv': 'name;price\n',
      'assets/data/codes.tsv': 'a\tb\n',
      'assets/legal/terms.md': '# Terms\n',
      'assets/videos/intro.mp4': '',
      'lib/use.dart':
          "import 'package:fiber_app/fiber_app.dart';\n\n"
          "import 'gen/app/assets.g.dart';\n\n"
          'Widget logo() => Assets.images.logo.png.image(fit: BoxFit.contain);\n'
          'Widget icon() => Assets.images.logo.svg.svg(height: 24);\n'
          'Future<int> count() async =>\n'
          '    (await Assets.data.products.get()).list.length;\n'
          'Future<List<String>> header() async =>\n'
          '    (await Assets.data.prices.get()).header;\n'
          'Future<String> terms() async => (await Assets.legal.terms.get()).text;\n'
          'final String intro = Assets.videos.intro.path;\n'
          'const List<GenAssetImage> images = Assets.allImages;\n',
    });

    // Act
    final generate = await _runScript(script: 'assets', app: app);
    final analysis = await _analyze(arguments: ['--fatal-infos', 'lib'], folder: app);

    // Assert
    expect(generate.exitCode, 0, reason: '${generate.stderr}');
    expect(
      File(p.join(app, 'lib/gen/app/assets.g.dart')).readAsStringSync(),
      contains("import 'package:fiber_app/fiber_app.dart';"),
    );
    expect(analysis.stdout, contains('No issues found'), reason: '${analysis.stdout}');
  });

  test('dart run fiber_app:assets stops on a name collision', () async {
    // Arrange
    final app = _appWithFiberApp({'assets/logo_dark.png': '', 'assets/logo-dark.png': ''});

    // Act
    final result = await _runScript(script: 'assets', app: app);

    // Assert
    expect(result.exitCode, 65);
    expect(result.stderr, contains('rename one of them'));
    expect(File(p.join(app, 'lib/gen/app/assets.g.dart')).existsSync(), isFalse);
  });
}
