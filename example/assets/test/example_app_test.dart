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

import 'package:assets_example/gen/assets.g.dart';
import 'package:assets_example/main.dart';
import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('the screen draws its images and shows its data files', (
    tester,
  ) async {
    // Arrange
    await tester.pumpWidget(
      const ExampleApp(
        message: GenAssetText('message.txt', text: 'Hello'),
        products: GenAssetJson(
          'products.json',
          value: [
            {'name': 'Tea'},
          ],
        ),
        cities: GenAssetCsv(
          'cities.csv',
          header: ['city'],
          rows: [
            ['Lyon'],
          ],
        ),
      ),
    );

    // Act
    final shown = [
      for (final image in tester.widgetList<Image>(find.byType(Image)))
        if (image.image case final AssetImage asset) asset.assetName,
    ];

    // Assert
    expect(shown, [Assets.images.logo.png.path, Assets.images.icons.star.path]);
    expect(find.byType(SvgPicture), findsOneWidget);
    expect(find.text('Hello'), findsOneWidget);
    expect(find.text('Tea'), findsOneWidget);
    expect(find.text('Lyon'), findsOneWidget);
    expect(
      tester.widget<Text>(find.text('A')).style?.fontFamily,
      Assets.fonts.poppins.family,
    );
    expect(find.text(Assets.images.logo.svg.path), findsOneWidget);
  });
}
