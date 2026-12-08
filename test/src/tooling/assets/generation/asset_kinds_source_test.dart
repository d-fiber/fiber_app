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

import 'package:fiber_app/src/tooling/assets/generation/assets_source.dart';
import 'package:fiber_app/src/tooling/assets/input/runtime_import.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../assets/scenarios/scenario_project.dart';
import '../../../../assets/support/fixtures.dart';

/// The source generated for [app], importing the typed assets from the
/// library of the assets package.
String _sourceOf(ScenarioProject app) => assetsSourceOf(
  root: readAssetTree(project: app.path, root: 'assets'),
  runtimeImport: fiberAppLibrary,
);

/// An app whose pubspec is [pubspec].
ScenarioProject _appWith({String pubspec = 'name: shop\n'}) =>
    ScenarioProject.create()..write(file: 'pubspec.yaml', text: pubspec);

void main() {
  test('gives one getter per font family, named after the family', () {
    // Arrange
    final app = _appWith()
      ..writeBytes(
        file: 'assets/fonts/Poppins-Regular.ttf',
        bytes: fixtureBytes('fonts/Poppins-Regular.ttf'),
      )
      ..writeBytes(
        file: 'assets/fonts/Poppins-Bold.ttf',
        bytes: fixtureBytes('fonts/Poppins-Bold.ttf'),
      )
      ..writeBytes(
        file: 'assets/fonts/brand.ttf',
        bytes: fixtureBytes('fonts/Poppins-SemiBoldItalic.ttf'),
      )
      ..touch([
        'assets/fonts/Inter-Bold.otf',
        'assets/fonts/Inter-Regular.otf',
      ]);

    // Act
    final code = _sourceOf(app);

    // Assert
    expect(
      code,
      contains(
        '  /// The font family Inter: assets/fonts/Inter-Bold.otf, '
        'assets/fonts/Inter-Regular.otf.\n'
        "  GenAssetFont get inter => const GenAssetFont('Inter');\n",
      ),
    );
    expect(
      code,
      contains("GenAssetFont get poppins => const GenAssetFont('Poppins');"),
    );
    expect(
      code,
      contains(
        'The font family Poppins: assets/fonts/Poppins-Bold.ttf, '
        'assets/fonts/Poppins-Regular.ttf, assets/fonts/brand.ttf.',
      ),
      reason: 'brand.ttf says it is Poppins in its tables',
    );
    expect(code, contains("    'assets/fonts/brand.ttf',\n"));
  });

  test('a font declared by hand keeps the family the pubspec gives it', () {
    // Arrange
    final app = _appWith(
      pubspec:
          'name: shop\nflutter:\n  fonts:\n    - family: Brand\n      fonts:\n'
          '        - asset: assets/fonts/Poppins-Bold.ttf\n',
    )..touch(['assets/fonts/Poppins-Bold.ttf']);

    // Act
    final code = _sourceOf(app);

    // Assert
    expect(
      code,
      contains("GenAssetFont get brand => const GenAssetFont('Brand');"),
    );
  });

  test('a font family and a file of the same name collide', () {
    // Arrange
    final app = _appWith()
      ..touch(['assets/fonts/Inter-Bold.ttf', 'assets/fonts/inter.png']);

    // Act
    String generate() => _sourceOf(app);

    // Assert
    expect(
      generate,
      throwsA(
        isA<AssetNameCollision>().having(
          (error) => error.chain,
          'chain',
          'Assets.fonts.inter',
        ),
      ),
    );
  });

  test('types shaders, sounds, Lottie animations and other files', () {
    // Arrange
    final app = _appWith()
      ..writeBytes(
        file: 'assets/animations/dot.json',
        bytes: fixtureBytes('lottie/dot.json'),
      )
      ..writeBytes(
        file: 'assets/animations/dot_archive.lottie',
        bytes: fixtureBytes('lottie/dot.lottie'),
      )
      ..writeAll({'assets/data/menu.json': '{"v": 1, "layers": []}'})
      ..touch([
        'assets/shaders/ripple.frag',
        'assets/sounds/ding.mp3',
        'assets/sounds/rain.FLAC',
        'assets/videos/intro.mp4',
      ]);

    // Act
    final code = _sourceOf(app);

    // Assert
    expect(
      code,
      contains(
        "GenAssetLottie get dot => const GenAssetLottie('assets/animations/dot.json');",
      ),
    );
    expect(
      code,
      contains("const GenAssetLottie('assets/animations/dot_archive.lottie')"),
    );
    expect(
      code,
      contains(
        "GenAssetJsonFile get menu => const GenAssetJsonFile('assets/data/menu.json');",
      ),
    );
    expect(
      code,
      contains("const GenAssetShader('assets/shaders/ripple.frag')"),
    );
    expect(
      code,
      contains(
        "GenAssetAudio get ding => const GenAssetAudio('assets/sounds/ding.mp3');",
      ),
    );
    expect(code, contains("const GenAssetAudio('assets/sounds/rain.FLAC')"));
    expect(code, contains("const GenAssetBinary('assets/videos/intro.mp4')"));
  });

  test('a Rive file gives its bytes, like any unknown file', () {
    // Arrange
    final app = _appWith()..touch(['assets/anims/hero.riv']);

    // Act
    final code = _sourceOf(app);

    // Assert
    expect(code, contains("const GenAssetBinary('assets/anims/hero.riv')"));
  });

  test('reads a JSON mapped to a model into the model or a list of them', () {
    // Arrange
    final app =
        _appWith(
          pubspec:
              'name: shop\n'
              'fiber_app:\n'
              '  assets:\n'
              '    json:\n'
              '      assets/data/shop.json:\n'
              '        model: Shop\n'
              '        import: package:services/services.dart\n'
              '      assets/data/products.json:\n'
              '        model: Product\n'
              '        import: package:shop/src/product.dart\n',
        )..writeAll({
          'assets/data/shop.json': '{"name": "Tea"}',
          'assets/data/products.json': '[{"id": 1}]',
          'assets/data/raw.json': '[{"id": 1}]',
        });

    // Act
    final code = _sourceOf(app);

    // Assert
    expect(
      code,
      contains(
        "import 'package:fiber_app/fiber_app.dart';\n"
        "import 'package:services/services.dart' as models1;\n"
        "import 'package:shop/src/product.dart' as models2;\n",
      ),
    );
    expect(
      code,
      contains(
        'GenAssetModelFile<models1.Shop> get shop => const GenAssetModelFile(\n'
        "    'assets/data/shop.json',\n"
        '    decode: models1.Shop.fromJson,\n'
        '  );',
      ),
    );
    expect(
      code,
      contains(
        'GenAssetModelListFile<models2.Product> get products =>\n'
        '      const GenAssetModelListFile(\n'
        "        'assets/data/products.json',\n"
        '        decode: models2.Product.fromJson,\n'
        '      );',
      ),
    );
    expect(
      code,
      contains(
        "GenAssetJsonFile get raw => const GenAssetJsonFile('assets/data/raw.json');",
      ),
    );
  });

  test('a JSON mapped to a model must hold an object or an array', () {
    // Arrange
    final app = _appWith(
      pubspec:
          'name: shop\nfiber_app:\n  assets:\n    json:\n      assets/count.json:\n'
          '        model: Count\n        import: package:shop/count.dart\n',
    )..writeAll({'assets/count.json': '42'});

    // Act
    String generate() => _sourceOf(app);

    // Assert
    expect(
      generate,
      throwsA(
        isA<InvalidJsonModelAsset>().having(
          (error) => error.message,
          'message',
          contains('assets/count.json holds neither an object nor an array'),
        ),
      ),
    );
  });

  test('a JSON mapping must name a file of the assets folder', () {
    // Arrange
    final app = _appWith(
      pubspec:
          'name: shop\nfiber_app:\n  assets:\n    json:\n      assets/gone.json:\n'
          '        model: Gone\n        import: package:shop/gone.dart\n',
    )..writeAll({'assets/here.json': '{}'});

    // Act
    String generate() => _sourceOf(app);

    // Assert
    expect(generate, throwsA(isA<MissingJsonModelAsset>()));
  });
}
