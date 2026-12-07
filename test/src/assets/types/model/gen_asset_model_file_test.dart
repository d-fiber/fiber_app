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
import 'package:flutter_test/flutter_test.dart';

import '../../../../assets/support/fake_asset_bundle.dart';

/// What the `fromJson` of a `@Json` model throws: its text names the key at
/// fault, then what is wrong.
final class _ModelFault implements Exception {
  final String key;
  final String problem;

  const _ModelFault({required this.key, required this.problem});

  @override
  String toString() => 'JsonException(wrongType) at $key: $problem.';
}

/// A product, whose `fromJson` throws as the one of a `@Json` model does.
final class _Product {
  final String name;
  final int price;

  const _Product({required this.name, required this.price});

  factory _Product.fromJson(Object? json) {
    final object = json! as Map<String, Object?>;
    return switch (object['price']) {
      final int price => _Product(name: '${object['name']}', price: price),
      null => throw const _ModelFault(
        key: 'price',
        problem: 'the key "price" is missing',
      ),
      final Object other => throw _ModelFault(
        key: 'price',
        problem: 'expected a whole number, found "$other" (String)',
      ),
    };
  }
}

/// A `fromJson` written by hand, which refuses every JSON with an exception
/// that names no key.
_Product _refuse(Object? json) => throw const FormatException('no product');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('GenAssetModelFile', () {
    test('reads an object into its model', () async {
      // Arrange
      const file = GenAssetModelFile(
        'assets/data/tea.json',
        decode: _Product.fromJson,
      );
      final bundle = FakeAssetBundle.texts({
        file.path: '{"name": "tea", "price": 3}',
      });

      // Act
      final product = await file.get(bundle: bundle);

      // Assert
      expect(product.name, 'tea');
      expect(product.price, 3);
    });

    test('names the file and the key that do not fit the model', () async {
      // Arrange
      const file = GenAssetModelFile(
        'assets/data/tea.json',
        decode: _Product.fromJson,
      );
      final bundle = FakeAssetBundle.texts({
        file.path: '{"name": "tea", "price": "free"}',
      });

      // Act
      final product = file.get(bundle: bundle);

      // Assert
      await expectLater(
        product,
        throwsA(
          isA<GenAssetException>()
              .having(
                (error) => error.code,
                'code',
                GenAssetErrorCode.jsonModelMismatch,
              )
              .having(
                (error) => error.message,
                'message',
                'assets/data/tea.json does not fit its model at price: '
                    'expected a whole number, found "free" (String).',
              ),
        ),
      );
    });

    test('keeps what fromJson threw, and where it threw it', () async {
      // Arrange
      const file = GenAssetModelFile(
        'assets/data/tea.json',
        decode: _Product.fromJson,
      );
      final bundle = FakeAssetBundle.texts({file.path: '{"name": "tea"}'});
      GenAssetException? failure;
      StackTrace? stackTrace;

      // Act
      try {
        await file.get(bundle: bundle);
      } on GenAssetException catch (error, trace) {
        failure = error;
        stackTrace = trace;
      }

      // Assert
      expect(failure?.cause, isA<_ModelFault>());
      expect('$stackTrace', contains('_Product.fromJson'));
    });

    test('shows whole an exception that names no key', () async {
      // Arrange
      const file = GenAssetModelFile('assets/data/tea.json', decode: _refuse);
      final bundle = FakeAssetBundle.texts({file.path: '{"name": "tea"}'});

      // Act
      final product = file.get(bundle: bundle);

      // Assert
      await expectLater(
        product,
        throwsA(
          isA<GenAssetException>().having(
            (error) => error.message,
            'message',
            r'assets/data/tea.json does not fit its model at $: '
                'FormatException: no product.',
          ),
        ),
      );
    });

    test('lets an error of fromJson through', () async {
      // Arrange
      const file = GenAssetModelFile(
        'assets/data/tea.json',
        decode: _Product.fromJson,
      );
      final bundle = FakeAssetBundle.texts({file.path: '["tea"]'});

      // Act
      final product = file.get(bundle: bundle);

      // Assert
      await expectLater(product, throwsA(isA<TypeError>()));
    });

    test('names the line of a file that is not JSON', () async {
      // Arrange
      const file = GenAssetModelFile(
        'assets/data/tea.json',
        decode: _Product.fromJson,
      );
      final bundle = FakeAssetBundle.texts({file.path: '{\n  "name": \n}'});

      // Act
      final product = file.get(bundle: bundle);

      // Assert
      await expectLater(
        product,
        throwsA(
          isA<GenAssetException>().having(
            (error) => error.code,
            'code',
            GenAssetErrorCode.invalidJson,
          ),
        ),
      );
    });
  });

  group('GenAssetModelListFile', () {
    test('reads each item of an array into its model', () async {
      // Arrange
      const file = GenAssetModelListFile(
        'assets/data/products.json',
        decode: _Product.fromJson,
      );
      final bundle = FakeAssetBundle.texts({
        file.path:
            '[{"name": "tea", "price": 3}, {"name": "cake", "price": 5}]',
      });

      // Act
      final products = await file.get(bundle: bundle);

      // Assert
      expect([for (final product in products) product.name], ['tea', 'cake']);
      expect(() => products.add(products.first), throwsUnsupportedError);
    });

    test('names the item and the key that do not fit the model', () async {
      // Arrange
      const file = GenAssetModelListFile(
        'assets/data/products.json',
        decode: _Product.fromJson,
      );
      final bundle = FakeAssetBundle.texts({
        file.path: '[{"name": "tea", "price": 3}, {"name": "cake"}]',
      });

      // Act
      final products = file.get(bundle: bundle);

      // Assert
      await expectLater(
        products,
        throwsA(
          isA<GenAssetException>()
              .having(
                (error) => error.code,
                'code',
                GenAssetErrorCode.jsonModelMismatch,
              )
              .having(
                (error) => error.message,
                'message',
                'assets/data/products.json does not fit its model at '
                    '[1].price: the key "price" is missing.',
              ),
        ),
      );
    });

    test('names the item of an exception that names no key', () async {
      // Arrange
      const file = GenAssetModelListFile(
        'assets/data/products.json',
        decode: _refuse,
      );
      final bundle = FakeAssetBundle.texts({file.path: '[{"name": "tea"}]'});

      // Act
      final products = file.get(bundle: bundle);

      // Assert
      await expectLater(
        products,
        throwsA(
          isA<GenAssetException>().having(
            (error) => error.message,
            'message',
            'assets/data/products.json does not fit its model at [0]: '
                'FormatException: no product.',
          ),
        ),
      );
    });

    test('names the file that holds an object instead of an array', () async {
      // Arrange
      const file = GenAssetModelListFile(
        'assets/data/products.json',
        decode: _Product.fromJson,
      );
      final bundle = FakeAssetBundle.texts({file.path: '{"name": "tea"}'});

      // Act
      final products = file.get(bundle: bundle);

      // Assert
      await expectLater(
        products,
        throwsA(
          isA<GenAssetException>().having(
            (error) => error.code,
            'code',
            GenAssetErrorCode.unexpectedJsonShape,
          ),
        ),
      );
    });
  });
}
