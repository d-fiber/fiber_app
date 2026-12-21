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

// The first test builds the analysis context of the Flutter SDK, which takes
// more than the default 30 seconds on a busy CI runner.
@Timeout(Duration(minutes: 2))
library;

import 'package:flutter_test/flutter_test.dart';

import 'support/view_fixture.dart';

void main() {
  late ViewFixture fixture;

  setUpAll(() async => fixture = await ViewFixture.create());
  tearDownAll(() => fixture.dispose());

  group('folders', () {
    test('a view deep in folders opens through each of them', () async {
      // Arrange
      final files = {'a/b/c/d/e/leaf_view.dart': simpleView(className: 'LeafView')};

      // Act
      final outcome = await fixture.build(
        scenario: 'deep',
        files: files,
        usage: usageOf(
          scenario: 'deep',
          body:
              'context.navigator.a.b.c.d.e.leaf(); '
              'AppLocations.a.b.c.d.e.leaf();',
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.views.single.path.pattern, '/a/b/c/d/e/leaf');
    });

    test('a folder named like a Dart keyword is refused with a message '
        'that says so', () async {
      // Arrange
      final files = {'class/item_view.dart': simpleView(className: 'ItemView')};

      // Act
      final outcome = await fixture.build(scenario: 'keyword_folder', files: files);

      // Assert
      expect(outcome.error, contains('reserved word'));
    });

    test('a folder with digits after a letter is accepted', () async {
      // Arrange
      final files = {'v2/item_view.dart': simpleView(className: 'ItemView')};

      // Act
      final outcome = await fixture.build(
        scenario: 'digit_folder',
        files: files,
        usage: usageOf(scenario: 'digit_folder', body: 'context.navigator.v2.item();'),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });

    test('a folder starting with a digit is refused', () async {
      // Arrange
      final files = {'2fa/code_view.dart': simpleView(className: 'CodeView')};

      // Act
      final outcome = await fixture.build(scenario: 'digit_start_folder', files: files);

      // Assert
      expect(outcome.error, contains('"2fa"'));
    });

    test('a folder with a space or an accent is refused with a message '
        'that says so', () async {
      // Arrange
      final files = {'my café/item_view.dart': simpleView(className: 'ItemView')};

      // Act
      final outcome = await fixture.build(scenario: 'odd_folder', files: files);

      // Assert
      expect(outcome.error, contains('letters'));
    });

    test('an upper case folder gives a lower case path', () async {
      // Arrange
      final files = {'Shop/item_view.dart': simpleView(className: 'ItemView')};

      // Act
      final outcome = await fixture.build(scenario: 'upper_folder', files: files);

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.views.single.path.pattern, '/shop/item');
    });

    test('two sibling folders of the same camelCase name are refused', () async {
      // Arrange
      final files = {
        'shop_cart/a_view.dart': simpleView(className: 'AView'),
        'shopCart/b_view.dart': simpleView(className: 'BView'),
      };

      // Act
      final outcome = await fixture.build(scenario: 'sibling_clash', files: files);

      // Assert
      expect(outcome.error, contains('share the name'));
    });

    test('two folders at different depths whose classes would share a name '
        'are refused', () async {
      // Arrange
      final files = {
        'a/b_c/one_view.dart': simpleView(className: 'OneView'),
        'a_b/c/two_view.dart': simpleView(className: 'TwoView'),
      };

      // Act
      final outcome = await fixture.build(scenario: 'class_clash', files: files);

      // Assert
      expect(outcome.error ?? '', contains('AppNavigatorABC'));
      expect(outcome.compileErrors, isEmpty);
    });

    test('a view named like its folder is the main view', () async {
      // Arrange
      final files = {
        'store/store_view.dart': simpleView(
          className: 'StoreView',
          parameters: 'required this.id',
          fields: 'final int id;',
        ),
        'store/map_view.dart': simpleView(className: 'MapView'),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'main_view',
        files: files,
        usage: usageOf(scenario: 'main_view', body: 'context.navigator.store(1); context.navigator.store.map();'),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });

    test('a view named like a sibling folder is refused', () async {
      // Arrange
      final files = {
        'shop/cart_view.dart': simpleView(className: 'CartView'),
        'shop/cart/summary_view.dart': simpleView(className: 'SummaryView'),
      };

      // Act
      final outcome = await fixture.build(scenario: 'view_folder_clash', files: files);

      // Assert
      expect(outcome.error, contains('cart'));
    });

    test('a project with no view writes nothing', () async {
      // Arrange
      final files = {'model.dart': 'final class Model {}\n'};

      // Act
      final outcome = await fixture.build(scenario: 'no_view', files: files);

      // Assert
      expect(outcome.error, isNull);
      expect(outcome.code, isNull);
    });
  });

  group('names and paths', () {
    test('two views on the same path are refused', () async {
      // Arrange
      final files = {
        'a/item_view.dart': simpleView(className: 'ItemView'),
        'a/item/item_view.dart': simpleView(className: 'ItemMainView', name: 'item'),
      };

      // Act
      final outcome = await fixture.build(scenario: 'same_path', files: files);

      // Assert
      expect(outcome.error, isNotNull);
    });

    test('two views whose paths differ only by the parameter names are '
        'refused', () async {
      // Arrange
      final files = {
        'a/a_view.dart': simpleView(
          className: 'AView',
          name: 'a',
          parameters: 'required this.x',
          fields: 'final int x;',
        ),
        'a/b_view.dart': simpleView(
          className: 'BView',
          name: 'a',
          parameters: 'required this.y',
          fields: 'final int y;',
        ),
      };

      // Act
      final outcome = await fixture.build(scenario: 'same_pattern', files: files);

      // Assert
      expect(outcome.error, contains('same path'));
    });

    for (final name in [
      '',
      'Product',
      'product-view',
      'class',
      'productURL',
      'productView',
      'product__view',
      'product_',
      '2fa',
      'do_',
    ]) {
      test('the name "$name" is refused', () async {
        // Arrange
        final files = {'item_view.dart': simpleView(className: 'ItemView', name: name)};

        // Act
        final outcome = await fixture.build(scenario: 'bad_name_${name.hashCode}', files: files);

        // Assert
        expect(outcome.error, contains('must be a snake_case name'));
      });
    }

    test('a name in camelCase is refused with its snake_case form', () async {
      // Arrange
      final files = {'item_view.dart': simpleView(className: 'ItemView', name: 'productURL')};

      // Act
      final outcome = await fixture.build(scenario: 'camel_name', files: files);

      // Assert
      expect(
        outcome.error,
        contains(
          "@NavigatorView(name: 'productURL') must be a snake_case name: write "
          "@NavigatorView(name: 'product_url'), which becomes the method context.navigator.productUrl().",
        ),
      );
    });

    test('a name that gives a reserved word is refused without a fix to write', () async {
      // Arrange
      final files = {'item_view.dart': simpleView(className: 'ItemView', name: 'switch')};

      // Act
      final outcome = await fixture.build(scenario: 'reserved_name', files: files);

      // Assert
      expect(outcome.error, contains("such as 'cart_review' ('switch' is a reserved word of Dart)"));
    });

    test('a name in snake_case becomes a method in lowerCamelCase', () async {
      // Arrange
      final files = {'shop/cart_review_view.dart': simpleView(className: 'CartReviewView', name: 'cart_review')};

      // Act
      final outcome = await fixture.build(
        scenario: 'snake_name',
        files: files,
        usage: usageOf(
          scenario: 'snake_name',
          body: 'context.navigator.shop.cartReview(); AppLocations.shop.cartReview();',
        ),
      );

      // Assert
      expect(outcome.views.single.memberName, 'cartReview');
      expect(outcome.views.single.path.pattern, '/shop/cart-review');
      expect(outcome.compileErrors, isEmpty);
    });

    for (final name in ['runtime_type', 'no_such_method', 'to_string', 'pop', 'call']) {
      test('the name "$name" taken by the generated classes is refused', () async {
        // Arrange
        final files = {'item_view.dart': simpleView(className: 'ItemView', name: name)};

        // Act
        final outcome = await fixture.build(scenario: 'taken_$name', files: files);

        // Assert
        expect(outcome.error, contains('share the name'));
      });
    }

    test('a name with a digit gives a kebab path', () async {
      // Arrange
      final files = {'item_view.dart': simpleView(className: 'ItemView', name: 'step_v2')};

      // Act
      final outcome = await fixture.build(scenario: 'digit_name', files: files);

      // Assert
      expect(outcome.views.single.path.pattern, '/step-v2');
      expect(outcome.compileErrors, isEmpty);
    });

    test('a file with two views gives two routes', () async {
      // Arrange
      final files = {
        'pair_view.dart':
            simpleView(className: 'FirstView') + simpleView(className: 'SecondView').split('\n').skip(2).join('\n'),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'two_in_file',
        files: files,
        usage: usageOf(scenario: 'two_in_file', body: 'context.navigator.first(); context.navigator.second();'),
      );

      // Assert
      expect(outcome.views, hasLength(2));
      expect(outcome.compileErrors, isEmpty);
    });

    test('a view declared in a part file is found', () async {
      // Arrange
      final files = {
        'screens.dart':
            "import 'package:flutter/widgets.dart';\n"
            "import 'package:fiber_app/fiber_app.dart';\n\n"
            "part 'screens_part.dart';\n",
        'screens_part.dart':
            "part of 'screens.dart';\n\n"
            "@NavigatorView(name: 'parted')\n"
            'final class PartedView extends StatelessWidget {\n'
            '  const PartedView({super.key});\n\n'
            '  @override\n'
            '  Widget build(BuildContext context) => const SizedBox();\n'
            '}\n',
      };

      // Act
      final outcome = await fixture.build(scenario: 'part_file', files: files);

      // Assert
      expect(outcome.views, hasLength(1));
      expect(outcome.compileErrors, isEmpty);
    });

    test('two initial views are refused', () async {
      // Arrange
      final files = {
        'a_view.dart': simpleView(className: 'AView', annotation: ', isInitial: true'),
        'b_view.dart': simpleView(className: 'BView', annotation: ', isInitial: true'),
      };

      // Act
      final outcome = await fixture.build(scenario: 'two_initial', files: files);

      // Assert
      expect(outcome.error, contains('Only one view can be initial'));
    });

    test('an initial view with a path parameter is refused', () async {
      // Arrange
      final files = {
        'a_view.dart': simpleView(
          className: 'AView',
          annotation: ', isInitial: true',
          parameters: 'required this.id',
          fields: 'final int id;',
        ),
      };

      // Act
      final outcome = await fixture.build(scenario: 'initial_path', files: files);

      // Assert
      expect(outcome.error, contains('initial view'));
    });
  });

  group('transitions', () {
    test('a transition through a constant of the app is accepted', () async {
      // Arrange
      final files = {
        'item_view.dart': simpleView(className: 'ItemView', annotation: ', transition: appFade').replaceFirst(
          '@NavigatorView',
          'const NavigatorTransition appFade = '
              'NavigatorTransition.fade;\n\n@NavigatorView',
        ),
      };

      // Act
      final outcome = await fixture.build(scenario: 'transition_constant', files: files);

      // Assert
      expect(outcome.error, isNull);
      expect(outcome.code, contains('NavigatorTransition.fade'));
    });

    test('a custom transition with a public static builder compiles', () async {
      // Arrange
      final files = {
        'item_view.dart':
            simpleView(
              className: 'ItemView',
              annotation:
                  ', transition: NavigatorTransition.custom( '
                  'builder: Grow.build, duration: Duration(milliseconds: 120), '
                  'reverseDuration: Duration(milliseconds: 80))',
            ).replaceFirst('@NavigatorView', '''
abstract final class Grow {
  static Widget build(BuildContext context, Animation<double> animation,
          Animation<double> secondary, Widget child) =>
      child;
}

@NavigatorView'''),
      };

      // Act
      final outcome = await fixture.build(scenario: 'transition_static', files: files);

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.code, contains('microseconds: 120000'));
      expect(outcome.code, contains('microseconds: 80000'));
    });

    test('a custom transition with a private builder is refused', () async {
      // Arrange
      final files = {
        'item_view.dart':
            simpleView(
              className: 'ItemView',
              annotation: ', transition: NavigatorTransition.custom(builder: _grow)',
            ).replaceFirst('@NavigatorView', '''
Widget _grow(BuildContext context, Animation<double> animation,
        Animation<double> secondary, Widget child) =>
    child;

@NavigatorView'''),
      };

      // Act
      final outcome = await fixture.build(scenario: 'transition_private', files: files);

      // Assert
      expect(outcome.error, contains('public'));
    });

    test('gesturePop false reaches the route', () async {
      // Arrange
      final files = {'pay_view.dart': simpleView(className: 'PayView', annotation: ', isGesturePopAllowed: false')};

      // Act
      final outcome = await fixture.build(scenario: 'gesture_pop', files: files);

      // Assert
      expect(outcome.code, contains('isGesturePopAllowed: false'));
    });
  });
}
