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

import 'dart:io';

import 'package:assets_example/gen/assets.g.dart';
import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('each getter gives the typed asset of its file, by folder', () {
    // Arrange
    final paths = [
      Assets.data.cities.path,
      Assets.data.message.path,
      Assets.data.products.path,
      Assets.images.logo.png.path,
      Assets.images.logo.svg.path,
      Assets.images.icons.star.path,
      Assets.animations.dot.path,
    ];

    // Act
    final existing = [
      for (final path in paths)
        if (File(path).existsSync()) path,
    ];

    // Assert
    expect(existing, paths);
    expect(Assets.images.logo.png, isA<GenAssetImage>());
    expect(Assets.images.logo.svg, isA<GenAssetSvg>());
    expect(Assets.data.products, isA<GenAssetJsonFile>());
    expect(Assets.data.cities, isA<GenAssetCsvFile>());
    expect(Assets.data.message, isA<GenAssetTextFile>());
    expect(Assets.animations.dot, isA<GenAssetLottie>());
    expect(Assets.fonts.poppins.family, 'Poppins');
  });

  test('Assets.all lists every file but the resolution variants', () {
    // Arrange
    final files = [
      for (final entity in Directory('assets').listSync(recursive: true))
        if (entity is File && !entity.path.contains('/2.0x/')) entity.path,
    ];

    // Act
    const all = Assets.all;

    // Assert
    expect(all, unorderedEquals(files));
  });

  test('Assets.allImages lists the PNG files, not the SVG', () {
    // Act
    const images = Assets.allImages;

    // Assert
    expect(images, [Assets.images.logo.png, Assets.images.icons.star]);
  });

  test('the files load and decode from the bundle of the app', () async {
    // Act
    final message = await Assets.data.message.get();
    final products = await Assets.data.products.get();
    final cities = await Assets.data.cities.get();

    // Assert
    expect(message.text.trim(), 'Hello from the bundle.');
    expect(products.list, [
      {'name': 'Tea', 'price': 3.5},
      {'name': 'Coffee', 'price': 4},
    ]);
    expect(cities.header, ['city', 'country']);
    expect(cities.rows, [
      ['Lyon', 'France'],
      ['Saint-Malo; port', 'France'],
    ]);
  });

  test('the 2.0x logo is bundled as a variant of the generated path', () async {
    // Arrange
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);

    // Act
    final variants = manifest.getAssetVariants(Assets.images.logo.png.path)!;

    // Assert
    expect([
      for (final variant in variants) variant.key,
    ], containsAll(['assets/images/logo.png', 'assets/images/2.0x/logo.png']));
  });
}
