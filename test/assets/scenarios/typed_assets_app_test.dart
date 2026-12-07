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

@Timeout(Duration(minutes: 5))
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../../support/sdk_tools.dart';
import '../support/fake_asset_bundle.dart';
import '../support/fixtures.dart';
import 'scenario_project.dart';

/// The widget test the generated app runs: every kind of typed asset, read
/// through `Assets` from the bundle of the app.
const String _appTest = '''
import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shop/gen/assets.g.dart';

void main() {
  test('the files load and decode', () async {
    final products = await Assets.data.products.get();
    final prices = await Assets.data.prices.get();
    final codes = await Assets.data.codes.get();
    final terms = await Assets.legal.terms.get();
    expect(products.list.length, 2);
    expect(prices.records.single['price'], '3,50');
    expect(codes.header, ['a,b', 'c']);
    expect(terms.lines, ['# Terms']);
  });

  test('a JSON mapped to a model reads into it, or names the key at fault',
      () async {
    final shop = await Assets.data.shop.get();
    expect(shop.name, 'Tea house');
    await expectLater(
      Assets.data.brokenShop.get(),
      throwsA(
        isA<GenAssetException>().having(
          (error) => error.message,
          'message',
          'assets/data/broken_shop.json does not fit its model at name: '
              'expected a text, found 7 (int).',
        ),
      ),
    );
    await expectLater(
      Assets.data.brokenShops.get(),
      throwsA(
        isA<GenAssetException>().having(
          (error) => error.message,
          'message',
          'assets/data/broken_shops.json does not fit its model at '
              '[1].name: expected a text, found 7 (int).',
        ),
      ),
    );
  });

  test('fonts, sounds, animations and other files have their types', () async {
    expect(Assets.fonts.poppins.family, 'Poppins');
    expect(Assets.animations.dot, isA<GenAssetLottie>());
    expect(await Assets.sounds.ding.bytes(), [1, 2, 3]);
    expect(Assets.videos.intro.path, 'assets/videos/intro.mp4');
  });

  testWidgets('the images build their widgets', (tester) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Column(
          children: [
            Assets.images.logo.png.image(height: 10),
            Assets.images.logo.svg.svg(height: 10),
          ],
        ),
      ),
    );
    expect(find.byType(Image), findsOneWidget);
    expect(Assets.allImages, [Assets.images.logo.png]);
  });
}
''';

/// A model of the app, read the way the code fiber_json writes reads it.
const String _shopModel = '''
import 'package:fiber_json/json.dart';

final class Shop {
  final String name;

  const Shop({required this.name});

  factory Shop.fromJson(Object? json) =>
      JsonModel.readObject(json: json, create: _fromObject);

  static Shop _fromObject(Map<String, Object?> json) =>
      Shop(name: const JsonString().read(json: json, key: 'name'));
}
''';

void main() {
  test('an app generates, compiles and reads its typed assets', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..writeAll({
        'pubspec.yaml':
            'name: shop\n'
            'publish_to: none\n'
            'environment:\n  sdk: ">=3.13.0 <4.0.0"\n'
            'dependencies:\n'
            '  flutter:\n    sdk: flutter\n'
            '  fiber_app:\n    path: ${Directory.current.path}\n'
            '  fiber_json:\n'
            '    path: ${p.normalize(p.join(Directory.current.path, '../../packages/services/json'))}\n'
            'dev_dependencies:\n'
            '  flutter_test:\n    sdk: flutter\n'
            'fiber_app:\n'
            '  assets:\n'
            '    json:\n'
            '      assets/data/shop.json:\n'
            '        model: Shop\n'
            '        import: package:shop/shop.dart\n'
            '      assets/data/broken_shop.json:\n'
            '        model: Shop\n'
            '        import: package:shop/shop.dart\n'
            '      assets/data/broken_shops.json:\n'
            '        model: Shop\n'
            '        import: package:shop/shop.dart\n',
        'lib/shop.dart': _shopModel,
        'assets/data/shop.json': '{"name": "Tea house"}',
        'assets/data/broken_shop.json': '{"name": 7}',
        'assets/data/broken_shops.json': '[{"name": "Tea"}, {"name": 7}]',
        'assets/images/logo.svg':
            '<svg xmlns="http://www.w3.org/2000/svg" width="4" height="4"/>',
        'assets/data/products.json': '[{"id": 1}, {"id": 2}]',
        'assets/data/prices.csv': 'name;price\ntea;"3,50"\n',
        'assets/data/codes.tsv': 'a,b\tc\n',
        'assets/legal/terms.md': '# Terms\n',
        'assets/videos/intro.mp4': '',
        'test/assets_test.dart': _appTest,
      })
      ..writeBytes(file: 'assets/images/logo.png', bytes: onePixelPng)
      ..writeBytes(
        file: 'assets/fonts/Poppins-Bold.ttf',
        bytes: fixtureBytes('fonts/Poppins-Bold.ttf'),
      )
      ..writeBytes(
        file: 'assets/animations/dot.json',
        bytes: fixtureBytes('lottie/dot.json'),
      )
      ..writeBytes(file: 'assets/sounds/ding.mp3', bytes: [1, 2, 3]);
    final pubGet = await Process.run(flutterTool, [
      'pub',
      'get',
      '--offline',
    ], workingDirectory: app.path);

    // Act
    final generate = await Process.run(dartTool, [
      'run',
      'fiber_app:assets',
    ], workingDirectory: app.path);
    final analysis = await Process.run(flutterTool, [
      'analyze',
      '--no-fatal-infos',
    ], workingDirectory: app.path);
    final tests = await Process.run(flutterTool, [
      'test',
    ], workingDirectory: app.path);

    // Assert
    expect(pubGet.exitCode, 0, reason: '${pubGet.stderr}');
    expect(generate.exitCode, 0, reason: '${generate.stderr}');
    expect(
      app.read('lib/gen/assets.g.dart'),
      contains("import 'package:fiber_app/fiber_app.dart';"),
    );
    expect(analysis.exitCode, 0, reason: '${analysis.stdout}');
    expect(tests.exitCode, 0, reason: '${tests.stdout}${tests.stderr}');
  });
}
