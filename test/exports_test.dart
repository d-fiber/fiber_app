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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const LogTag _cartTag = LogTag('cart');

final class _CartState {
  int opens = 0;
}

final class _CartViewModel extends ProviderNotifier<_CartState> {
  static const LogWriter _log = LogWriter(_cartTag);

  _CartViewModel() : super(_CartState());

  void open() {
    state.opens += 1;
    _log.info(message: 'Cart opened.');
    notifyListeners();
  }
}

final class _CartView extends StatelessWidget {
  final _CartViewModel viewModel;

  const _CartView(this.viewModel);

  @override
  Widget build(BuildContext context) => MaterialApp(
    home: Tracked(
      id: const AnalytikaId('open_cart'),
      child: TextButton(
        onPressed: () {
          logan.info(message: 'Cart tapped.', tag: _cartTag);
          viewModel.open();
        },
        child: const Text('cart'),
      ),
    ),
  );
}

final class _CartLine with Parity {
  final String product;
  final List<int> sizes;

  const _CartLine({required this.product, required this.sizes});

  @override
  void props(ParityProps props) => props
    ..value('product', product)
    ..value('sizes', sizes);
}

void main() {
  test('the one import gives the writer of logan and the capture', () {
    // Arrange
    const writer = LogWriter(_cartTag);

    // Act
    const screen = ScreenDescription(name: ScreenName('/cart'));

    // Assert
    expect(writer.tag, _cartTag);
    expect(screen.name.value, '/cart');
    expect(const AnalytikaId('open_cart').name, 'open_cart');
    expect(CapturePart.every, isNotEmpty);
  });

  testWidgets('a view and its ViewModel log and record with the one import', (
    tester,
  ) async {
    // Arrange
    final viewModel = _CartViewModel();
    addTearDown(viewModel.dispose);
    await tester.pumpWidget(_CartView(viewModel));

    // Act
    await tester.tap(find.text('cart'));
    await tester.pump();

    // Assert
    expect(tester.takeException(), isNull);
    expect(viewModel.state.opens, 1);
  });

  test('of logan, the library exports only the writing', () {
    // Arrange
    final library = File('lib/fiber_app.dart').readAsLinesSync();

    // Act
    final loganExports = library.where(
      (line) => line.startsWith("export 'package:fiber_logan/"),
    );

    // Assert
    expect(loganExports, ["export 'package:fiber_logan/write.dart';"]);
  });

  test('of analytika, the library exports only the capture', () {
    // Arrange
    final library = File('lib/fiber_app.dart').readAsLinesSync();

    // Act
    final analytikaExports = library.where(
      (line) => line.startsWith("export 'package:fiber_analytika"),
    );

    // Assert
    expect(analytikaExports, [
      "export 'package:fiber_analytika_capture/analytika_capture.dart';",
    ]);
  });

  test('the one import gives the value equality of parity', () {
    // Arrange
    final line = _CartLine(product: 'tea', sizes: List<int>.of(<int>[1, 2]));

    // Act
    final same = _CartLine(product: 'tea', sizes: List<int>.of(<int>[1, 2]));

    // Assert
    expect(line, same);
    expect(line.hashCode, same.hashCode);
    expect(line.toString(), "_CartLine(product: 'tea', sizes: [1, 2])");
    expect(const DeepEquality().equals(<int>{1, 2}, <int>{2, 1}), isTrue);
  });

  testWidgets('the one import gives the typed assets of assets.g.dart', (
    tester,
  ) async {
    // Arrange
    const logo = GenAssetImage('assets/images/logo.png');
    const icon = GenAssetSvg('assets/icons/cart.svg');
    const files = <GenAssetFile<GenAssetContent>>[
      GenAssetJsonFile('assets/data/products.json'),
      GenAssetCsvFile(
        'assets/data/codes.tsv',
        delimiter: GenAssetCsvDelimiter.tab,
      ),
      GenAssetTextFile('assets/legal/terms.md'),
    ];

    // Act
    await tester.pumpWidget(
      Column(
        children: [
          logo.image(
            height: 24,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const SizedBox(),
          ),
          icon.svg(
            height: 24,
            placeholderBuilder: (context) => const SizedBox(),
          ),
        ],
      ),
    );

    // Assert
    expect(find.byType(Image), findsOneWidget);
    expect(files.map((file) => file.path), hasLength(3));
  });
}
