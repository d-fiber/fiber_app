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

import 'package:fiber_app/src/tooling/widgets/builders/widgets_builder.dart';
import 'package:fiber_app/src/tooling/widgets/model/themed_widgets.dart';
import 'package:fiber_app/src/tooling/widgets/writing/build_yaml_outputs.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yaml/yaml.dart';

YamlMap _yaml(String path) => loadYaml(File(path).readAsStringSync()) as YamlMap;

YamlMap _builders(String path) => _yaml(path)['builders'] as YamlMap;

YamlMap _buildersOf(String package) {
  final config = jsonDecode(File('.dart_tool/package_config.json').readAsStringSync()) as Map<String, Object?>;
  final packages = (config['packages']! as List<Object?>).cast<Map<String, Object?>>();
  final entry = packages.firstWhere((candidate) => candidate['name'] == package);
  final root = Directory('.dart_tool').absolute.uri.resolve('${entry['rootUri']}/');
  return _builders(File.fromUri(root.resolve('build.yaml')).path);
}

void main() {
  test('each builder names a factory of builder.dart and applies to apps', () {
    // Arrange
    final library = File('lib/builder.dart').readAsStringSync();

    // Act
    final own = _builders('build.yaml');

    // Assert
    expect(own.keys, unorderedEquals(['log', 'env', 'views', 'routes', 'widgets']));
    for (final name in ['views', 'routes', 'widgets']) {
      final builder = own[name] as YamlMap;
      final factories = builder['builder_factories'] as YamlList;
      expect(builder['import'], 'package:fiber_app/builder.dart');
      expect(factories, hasLength(1));
      expect(library, contains('Builder ${factories.single}('));
      expect(builder['auto_apply'], 'dependents');
    }
  });

  test('the routes are written into the app, the views stay in cache', () {
    // Arrange
    final own = _builders('build.yaml');

    // Act
    final views = own['views'] as YamlMap;
    final routes = own['routes'] as YamlMap;

    // Assert
    expect(views['build_to'], 'cache');
    expect(routes['build_to'], 'source');
    expect(routes['build_extensions'], {
      r'$lib$': ['gen/app/routes.g.dart'],
    });
  });

  test('the widgets are written into lib/gen/widgets, as the builder declares them', () {
    // Arrange
    final own = _builders('build.yaml');

    // Act
    final widgets = own['widgets'] as YamlMap;

    // Assert
    expect(widgets['build_to'], 'source');
    expect(widgets['build_extensions'], WidgetsBuilder().buildExtensions);
    expect((widgets['build_extensions'] as YamlMap)[r'$lib$'], contains('gen/widgets/text/text.g.dart'));
  });

  test('the outputs of the widgets in build.yaml are those of the list of the widgets', () {
    // Arrange
    final yaml = File('build.yaml').readAsStringSync();

    // Act
    final rewritten = withWidgetsOutputs(yaml);

    // Assert
    expect(rewritten, yaml, reason: 'run dart run tool/build_yaml.dart');
    final widgets = _builders('build.yaml')['widgets'] as YamlMap;
    expect((widgets['build_extensions'] as YamlMap)[r'$lib$'], [
      for (final path in widgetsFilePaths) 'gen/widgets/$path',
    ]);
  });

  test('a build.yaml whose outputs drifted is written again, and one without the widgets is refused', () {
    // Arrange
    const drifted = r'''
builders:
  widgets:
    import: "package:fiber_app/builder.dart"
    build_extensions: {"$lib$": ["gen/widgets/old.g.dart"]}
    auto_apply: dependents
''';

    // Act
    final rewritten = withWidgetsOutputs(drifted);

    // Assert
    expect(rewritten, contains('"gen/widgets/text/text.g.dart"]}\n    auto_apply: dependents'));
    expect(rewritten, isNot(contains('old.g.dart')));
    expect(() => withWidgetsOutputs('builders:\n'), throwsFormatException);
  });

  test('the collector runs before the routes of this package', () {
    // Arrange
    final own = _builders('build.yaml');

    // Act
    final views = own['views'] as YamlMap;

    // Assert
    expect(views['runs_before'], ['fiber_app|routes']);
  });

  test('the log messages reuse the builder of fiber_log', () {
    // Arrange
    final source = _buildersOf('fiber_log');

    // Act
    final own = _builders('build.yaml')['log'] as YamlMap;

    // Assert
    final theirs = source['log'] as YamlMap;
    expect(own['import'], theirs['import']);
    expect(own['builder_factories'], theirs['builder_factories']);
    expect(own['build_extensions'], theirs['build_extensions']);
    expect(own['build_to'], theirs['build_to']);
    expect(own['auto_apply'], 'dependents');
    expect(own['runs_before'], ['fiber_app|views']);
  });

  test('the builder of fiber_log leaves this package alone', () {
    // Arrange
    final targets = _yaml('build.yaml')['targets'] as YamlMap;

    // Act
    final builders = (targets[r'$default'] as YamlMap)['builders'] as YamlMap;
    final log = builders['fiber_log:log'] as YamlMap;

    // Assert
    expect(log['enabled'], isFalse);
  });

  test('the env classes reuse the builder of fiber_env', () {
    // Arrange
    final source = _buildersOf('fiber_env');

    // Act
    final own = _builders('build.yaml')['env'] as YamlMap;

    // Assert
    final theirs = source['env'] as YamlMap;
    expect(own['import'], theirs['import']);
    expect(own['builder_factories'], theirs['builder_factories']);
    expect(own['build_extensions'], theirs['build_extensions']);
    expect(own['build_to'], theirs['build_to']);
    expect(own['auto_apply'], 'dependents');
    expect(own['runs_before'], ['fiber_app|views']);
  });

  test('the builder of fiber_env leaves this package alone', () {
    // Arrange
    final targets = _yaml('build.yaml')['targets'] as YamlMap;

    // Act
    final builders = (targets[r'$default'] as YamlMap)['builders'] as YamlMap;
    final env = builders['fiber_env:env'] as YamlMap;

    // Assert
    expect(env['enabled'], isFalse);
  });
}
