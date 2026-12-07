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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../assets/support/fake_asset_bundle.dart';

const GenAssetImage _logo = GenAssetImage('assets/images/logo.png');

void main() {
  testWidgets('image() builds an Image.asset with the options it is given', (
    tester,
  ) async {
    // Arrange
    final bundle = FakeAssetBundle({_logo.path: onePixelPng});

    // Act
    await tester.pumpWidget(
      MaterialApp(
        home: _logo.image(
          width: 48,
          height: 24,
          fit: BoxFit.cover,
          color: Colors.red,
          semanticLabel: 'Logo',
          bundle: bundle,
        ),
      ),
    );

    // Assert
    final image = tester.widget<Image>(find.byType(Image));
    expect(image.width, 48);
    expect(image.height, 24);
    expect(image.fit, BoxFit.cover);
    expect(image.color, Colors.red);
    expect(image.semanticLabel, 'Logo');
    expect(image.image, isA<AssetImage>());
    expect((image.image as AssetImage).assetName, _logo.path);
    expect(tester.takeException(), isNull);
  });

  testWidgets('image() decodes at the cache size it is given', (tester) async {
    // Act
    await tester.pumpWidget(_logo.image(cacheWidth: 10));

    // Assert
    expect(tester.widget<Image>(find.byType(Image)).image, isA<ResizeImage>());
  });

  test('provider gives the AssetImage of the path', () {
    // Act
    final provider = _logo.provider;

    // Assert
    expect(provider, const AssetImage('assets/images/logo.png'));
  });

  testWidgets('precache() loads the image into the image cache', (
    tester,
  ) async {
    // Arrange
    PaintingBinding.instance.imageCache.clear();
    final bundle = FakeAssetBundle({_logo.path: onePixelPng});
    late BuildContext context;
    await tester.pumpWidget(
      DefaultAssetBundle(
        bundle: bundle,
        child: Builder(
          builder: (built) {
            context = built;
            return const SizedBox();
          },
        ),
      ),
    );

    // Act
    await tester.runAsync(() => _logo.precache(context));

    // Assert
    expect(PaintingBinding.instance.imageCache.currentSize, 1);
  });

  test('two images of one path are equal and print their path', () {
    // Act
    const same = GenAssetImage('assets/images/logo.png');

    // Assert
    expect(same, _logo);
    expect(same.hashCode, _logo.hashCode);
    expect(_logo.toString(), "GenAssetImage(path: 'assets/images/logo.png')");
  });
}
