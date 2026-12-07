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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../assets/support/fake_asset_bundle.dart';

const GenAssetSvg _icon = GenAssetSvg('assets/icons/cart.svg');

void main() {
  final bundle = FakeAssetBundle({_icon.path: utf8.encode(squareSvg)});

  testWidgets('svg() draws the file with the options it is given', (
    tester,
  ) async {
    // Arrange
    final widget = _icon.svg(
      width: 24,
      height: 12,
      fit: BoxFit.fill,
      color: Colors.indigo,
      semanticsLabel: 'Cart',
      bundle: bundle,
    );

    // Act
    await tester.runAsync(() async {
      await tester.pumpWidget(MaterialApp(home: Center(child: widget)));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pump();

    // Assert
    final picture = tester.widget<SvgPicture>(find.byType(SvgPicture));
    expect(picture.width, 24);
    expect(picture.height, 12);
    expect(picture.fit, BoxFit.fill);
    expect(
      picture.colorFilter,
      const ColorFilter.mode(Colors.indigo, BlendMode.srcIn),
    );
    expect(picture.semanticsLabel, 'Cart');
    expect(tester.takeException(), isNull);
  });

  testWidgets('svg() keeps the colors of the file without a color', (
    tester,
  ) async {
    // Act
    await tester.pumpWidget(_icon.svg(bundle: bundle));

    // Assert
    final picture = tester.widget<SvgPicture>(find.byType(SvgPicture));
    expect(picture.colorFilter, isNull);
    expect(picture.fit, BoxFit.contain);
  });

  testWidgets('precache() parses the file ahead into the SVG cache', (
    tester,
  ) async {
    // Arrange
    svg.cache.clear();
    late BuildContext context;
    await tester.pumpWidget(
      Builder(
        builder: (built) {
          context = built;
          return const SizedBox();
        },
      ),
    );

    // Act
    await tester.runAsync(() => _icon.precache(context, bundle: bundle));

    // Assert
    expect(svg.cache.count, 1);
  });

  test('two SVG images of one path are equal', () {
    // Act
    const same = GenAssetSvg('assets/icons/cart.svg');

    // Assert
    expect(same, _icon);
    expect(same, isNot(const GenAssetImage('assets/icons/cart.svg')));
  });
}
