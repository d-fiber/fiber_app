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

import 'package:fiber_app/mobile.dart';
import 'package:fiber_app/src/navigation/routes/matching/route_matcher.dart';
import 'package:fiber_app/src/tooling/builders/navigator/errors/routes_refusal.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/view_declaration.dart';
import 'package:fiber_app/src/tooling/builders/navigator/naming/name_cases.dart';
import 'package:fiber_app/src/tooling/builders/navigator/routes_library_writer.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/view_fixture.dart';

/// The words Dart reserves only in some places, which a member may take.
const List<String> _contextualKeywords = [
  'abstract',
  'as',
  'async',
  'augment',
  'await',
  'base',
  'covariant',
  'deferred',
  'dynamic',
  'export',
  'extension',
  'external',
  'factory',
  'get',
  'hide',
  'implements',
  'import',
  'inout',
  'interface',
  'late',
  'library',
  'mixin',
  'native',
  'of',
  'on',
  'operator',
  'out',
  'part',
  'required',
  'sealed',
  'set',
  'show',
  'static',
  'sync',
  'type',
  'typedef',
  'when',
  'yield',
];

/// A view of the class [className], named [name], in the folders
/// [folders] from the root of the routes.
ViewDeclaration _declaration({required String className, required String name, required List<String> folders}) =>
    ViewDeclaration(
      className: className,
      library: Uri.parse('package:app/${[...folders, '${name}_view.dart'].join('/')}'),
      name: name,
      isInitial: false,
      folders: folders,
      parameters: const [],
    );

/// The paths of the routes of [code], in the order the router tries them.
List<String> _routeOrderOf(String code) =>
    RegExp(r"ViewRoute\(\s*path: '([^']*)'").allMatches(code).map((match) => match[1] ?? '').toList();

void main() {
  late ViewFixture fixture;

  setUpAll(() async => fixture = await ViewFixture.create());
  tearDownAll(() => fixture.dispose());

  group('repeated folder names', () {
    test('a folder named like its parent opens through both', () async {
      // Arrange
      final files = {
        'shop/home_view.dart': simpleView(className: 'HomeView'),
        'shop/shop/home_view.dart': simpleView(className: 'HomeView'),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'nested_twin',
        files: files,
        usage: usageOf(
          scenario: 'nested_twin',
          body:
              'context.navigator.shop.home(); '
              'context.navigator.shop.shop.home(); '
              'AppLocations.shop.shop.home();',
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.views.map((view) => view.path.pattern), unorderedEquals(['/shop/home', '/shop/shop/home']));
      expect(outcome.code, contains('final class AppNavigatorShopShop {'));
    });

    test('a pair of folders repeated deeper gives a route of its own', () async {
      // Arrange
      final files = {
        'a/b/x_view.dart': simpleView(className: 'XView'),
        'a/b/a/b/x_view.dart': simpleView(className: 'XView'),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'repeated_pair',
        files: files,
        usage: usageOf(
          scenario: 'repeated_pair',
          body:
              'context.navigator.a.b.x(); context.navigator.a.b.a.b.x(); '
              'AppLocations.a.b.a.b.x();',
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.views.map((view) => view.path.pattern), unorderedEquals(['/a/b/x', '/a/b/a/b/x']));
      expect(outcome.code, contains('final class AppNavigatorABAB {'));
    });

    test('a main view inside a folder of the same name is the main view of '
        'the inner folder', () async {
      // Arrange
      final files = {
        'shop/shop_view.dart': simpleView(className: 'ShopView'),
        'shop/shop/shop_view.dart': simpleView(className: 'ShopView'),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'nested_mains',
        files: files,
        usage: usageOf(
          scenario: 'nested_mains',
          body:
              'context.navigator.shop(); context.navigator.shop.shop(); '
              'AppLocations.shop(); AppLocations.shop.shop();',
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.views.map((view) => view.path.pattern), unorderedEquals(['/shop', '/shop/shop']));
    });

    test('ten levels of the same folder open through each of them', () async {
      // Arrange
      final files = {
        'a/a_view.dart': simpleView(className: 'AView'),
        '${List.filled(10, 'a').join('/')}/a_view.dart': simpleView(className: 'AView'),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'ten_levels',
        files: files,
        usage: usageOf(
          scenario: 'ten_levels',
          body:
              'context.navigator.a(); '
              'context.navigator${'.a' * 10}(); '
              'AppLocations${'.a' * 10}();',
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.views.map((view) => view.path.pattern), unorderedEquals(['/a', '/a${'/a' * 9}']));
      expect(outcome.code, contains('final class AppNavigator${'A' * 10} {'));
    });

    test('two folders swapped in two branches write two classes', () async {
      // Arrange
      final files = {
        'shop/cart/item_view.dart': simpleView(className: 'ItemView'),
        'cart/shop/item_view.dart': simpleView(className: 'ItemView'),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'swapped_branches',
        files: files,
        usage: usageOf(
          scenario: 'swapped_branches',
          body:
              'context.navigator.shop.cart.item(); '
              'context.navigator.cart.shop.item();',
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.code, contains('final class AppNavigatorShopCart {'));
      expect(outcome.code, contains('final class AppNavigatorCartShop {'));
    });

    test('a folder named like a member of the router below the root '
        'compiles', () async {
      // Arrange
      final files = {'shop/pop/item_view.dart': simpleView(className: 'ItemView')};

      // Act
      final outcome = await fixture.build(
        scenario: 'nested_router_name',
        files: files,
        usage: usageOf(
          scenario: 'nested_router_name',
          body: 'context.navigator.shop.pop.item(); context.navigator.pop();',
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });
  });

  group('names that collide', () {
    test('two main views of one folder are refused with both files', () async {
      // Arrange
      final files = {
        'store/store_view.dart': simpleView(
          className: 'StoreView',
          parameters: 'required this.id',
          fields: 'final int id;',
        ),
        'store/other_view.dart': simpleView(className: 'OtherView', name: 'store'),
      };

      // Act
      final outcome = await fixture.build(scenario: 'two_mains', files: files);

      // Assert
      expect(outcome.error, contains('share the name "store"'));
      expect(outcome.error, contains('two_mains/store/store_view.dart'));
      expect(outcome.error, contains('two_mains/store/other_view.dart'));
    });

    test('two views of the same class on the same path are refused with '
        'both files', () async {
      // Arrange
      final files = {
        'item_view.dart': simpleView(className: 'ItemView'),
        'item_copy.dart': simpleView(className: 'ItemView', name: 'item'),
      };

      // Act
      final outcome = await fixture.build(scenario: 'same_class_path', files: files);

      // Assert
      expect(outcome.error, contains('same path (/item)'));
      expect(outcome.error, contains('same_class_path/item_view.dart'));
      expect(outcome.error, contains('same_class_path/item_copy.dart'));
    });

    test('folders that differ only by case are refused', () {
      // Arrange
      final views = [
        _declaration(className: 'AView', name: 'a', folders: ['Shop']),
        _declaration(className: 'BView', name: 'b', folders: ['shop']),
      ];

      // Act
      String write() => writeRoutes(found: views);

      // Assert
      expect(write, throwsA(isA<FolderNameTakenRefusal>()));
    });

    test('folders that differ only by a hyphen or an underscore are '
        'refused', () async {
      // Arrange
      final files = {
        'product-view/a_view.dart': simpleView(className: 'AView'),
        'product_view/b_view.dart': simpleView(className: 'BView'),
      };

      // Act
      final outcome = await fixture.build(scenario: 'hyphen_folders', files: files);

      // Assert
      expect(outcome.error, contains('share the name "productView"'));
    });

    test(r'a folder with a $ is refused', () async {
      // Arrange
      final files = {r'a$b/item_view.dart': simpleView(className: 'ItemView')};

      // Act
      final outcome = await fixture.build(scenario: 'dollar_folder', files: files);

      // Assert
      expect(outcome.error, contains(r'The folder "a$b" cannot name a member'));
    });

    test(r'a view name with a $ is refused', () async {
      // Arrange
      final files = {'item_view.dart': simpleView(className: 'ItemView', name: r'a\$b')};

      // Act
      final outcome = await fixture.build(scenario: 'dollar_view', files: files);

      // Assert
      expect(outcome.error, contains('must be a snake_case name'));
    });

    for (final name in ['routeLocation', 'routeSegment', 'encodeRouteValue']) {
      test('a view named $name is refused', () async {
        // Arrange
        final files = {'item_view.dart': simpleView(className: 'ItemView', name: name.snakeCase)};

        // Act
        final outcome = await fixture.build(scenario: 'helper_view_$name', files: files);

        // Assert
        expect(outcome.error, contains('the generated code share the name'));
      });

      test('a folder named $name is refused', () async {
        // Arrange
        final files = {'$name/item_view.dart': simpleView(className: 'ItemView')};

        // Act
        final outcome = await fixture.build(scenario: 'helper_folder_$name', files: files);

        // Assert
        expect(outcome.error, contains('the generated code share the name'));
      });
    }

    test('views named like contextual keywords compile', () async {
      // Arrange
      final files = {
        for (final name in _contextualKeywords)
          '${name}_view.dart': simpleView(className: '${name[0].toUpperCase()}${name.substring(1)}View', name: name),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'keyword_views',
        files: files,
        usage: usageOf(
          scenario: 'keyword_views',
          body: _contextualKeywords
              .map((name) => 'context.navigator.$name(); AppLocations.$name();')
              .toList()
              .join(' '),
        ),
      );

      // Assert
      expect(outcome.error, isNull);
      expect(outcome.compileErrors, isEmpty);
    });

    test('folders named like contextual keywords compile', () async {
      // Arrange
      final files = {for (final name in _contextualKeywords) '$name/item_view.dart': simpleView(className: 'ItemView')};

      // Act
      final outcome = await fixture.build(
        scenario: 'keyword_folders',
        files: files,
        usage: usageOf(
          scenario: 'keyword_folders',
          body: _contextualKeywords
              .map((name) => 'context.navigator.$name.item(); AppLocations.$name.item();')
              .toList()
              .join(' '),
        ),
      );

      // Assert
      expect(outcome.error, isNull);
      expect(outcome.compileErrors, isEmpty);
    });

    test('parameters named like their view and in two spellings keep their '
        'own names in the query', () async {
      // Arrange
      final files = {
        'product_view.dart': simpleView(
          className: 'ProductView',
          parameters: 'this.product, this.productId, this.product_id',
          fields:
              'final int? product; final int? productId; '
              'final int? product_id;',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'parameter_spellings',
        files: files,
        usage: usageOf(
          scenario: 'parameter_spellings',
          body:
              'context.navigator.product(product: 1, productId: 2, '
              'product_id: 3);',
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.code, contains("'product': encodeRouteValue(product)"));
      expect(outcome.code, contains("'productId': encodeRouteValue(productId)"));
      expect(outcome.code, contains("'product_id': encodeRouteValue(product_id)"));
    });
  });

  group('annotations', () {
    test('a view marked twice is refused', () async {
      // Arrange
      final files = {
        'item_view.dart': viewFile(
          body: '''
@NavigatorView(name: 'one')
@NavigatorView(name: 'two')
final class ItemView extends StatelessWidget {
  const ItemView({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox();
}
''',
        ),
      };

      // Act
      final outcome = await fixture.build(scenario: 'marked_twice', files: files);

      // Assert
      expect(outcome.error, contains('ItemView has @NavigatorView more than once'));
    });

    for (final declaration in [
      'mixin ItemView on StatelessWidget {}',
      'enum ItemView { only }',
      'extension type ItemView(StatelessWidget widget) {}',
      'extension ItemView on StatelessWidget {}',
      'void ItemView() {}',
    ]) {
      test('the annotation on "$declaration" is refused', () async {
        // Arrange
        final files = {'item_view.dart': viewFile(body: "@NavigatorView(name: 'item')\n$declaration\n")};

        // Act
        final outcome = await fixture.build(scenario: 'not_class_${declaration.hashCode}', files: files);

        // Assert
        expect(outcome.error, contains('ItemView is not a class'));
      });
    }

    test('a view in a part of another folder takes the folder of its '
        'library', () async {
      // Arrange
      final files = {
        'shop/shop.dart':
            "import 'package:flutter/widgets.dart';\n"
            "import 'package:fiber_app/mobile.dart';\n\n"
            "part 'cart/cart_part.dart';\n",
        'shop/cart/cart_part.dart':
            "part of '../shop.dart';\n\n"
            "@NavigatorView(name: 'cart')\n"
            'final class CartView extends StatelessWidget {\n'
            '  const CartView({super.key});\n\n'
            '  @override\n'
            '  Widget build(BuildContext context) => const SizedBox();\n'
            '}\n',
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'part_elsewhere',
        files: files,
        usage: usageOf(scenario: 'part_elsewhere', body: 'context.navigator.shop.cart();'),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.views.single.path.pattern, '/shop/cart');
    });
  });

  group('paths', () {
    test('a fixed path is tried before a parameter at the same place, so '
        'each link opens its own view', () async {
      // Arrange
      final outcome = await fixture.build(
        scenario: 'fixed_before_parameter',
        files: {
          'product/product_view.dart': simpleView(
            className: 'ProductView',
            parameters: 'required this.id',
            fields: 'final String id;',
          ),
          'product/create_view.dart': simpleView(className: 'CreateView'),
        },
      );
      final matcher = RouteMatcher(
        _routeOrderOf(outcome.code ?? '')
            .map((path) => ViewRoute(path: path, view: Object, build: (_) => null))
            .toList(),
      );

      // Act
      final create = matcher.match(Uri.parse('/product/create'));
      final product = matcher.match(Uri.parse('/product/42'));

      // Assert
      expect(create?.route.pattern.path, '/product/create');
      expect(product?.route.pattern.path, '/product/:id');
      expect(product?.pathParameters, {'id': '42'});
    });
  });

  group('stable output', () {
    test('the same views in another order write the same file', () async {
      // Arrange
      final outcome = await fixture.build(
        scenario: 'order',
        files: {
          'b/one_view.dart': simpleView(className: 'OneView'),
          'a/two_view.dart': simpleView(className: 'TwoView'),
          'a/b/three_view.dart': simpleView(className: 'ThreeView'),
          'four_view.dart': simpleView(className: 'FourView'),
        },
      );

      // Act
      final reversed = writeRoutes(found: outcome.views.reversed.toList());

      // Assert
      expect(reversed, outcome.code);
    });

    test('building twice writes the same file', () async {
      // Arrange
      final files = {
        'shop/shop_view.dart': simpleView(className: 'ShopView'),
        'shop/item_view.dart': simpleView(
          className: 'ItemView',
          parameters: 'required this.id, this.tab',
          fields: 'final int id; final int? tab;',
        ),
      };
      final first = await fixture.build(scenario: 'twice', files: files);

      // Act
      final second = await fixture.build(scenario: 'twice', files: files);

      // Assert
      expect(second.code, first.code);
    });

    test('a view moved to another folder opens from there only', () async {
      // Arrange
      await fixture.build(
        scenario: 'moved',
        files: {'old/item_view.dart': simpleView(className: 'ItemView')},
      );

      // Act
      final outcome = await fixture.build(
        scenario: 'moved',
        files: {'fresh/item_view.dart': simpleView(className: 'ItemView')},
        usage: usageOf(scenario: 'moved', body: 'context.navigator.fresh.item();'),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.code, isNot(contains('/old/')));
      expect(outcome.views.single.path.pattern, '/fresh/item');
    });
  });

  group('imports', () {
    test('the routes import the library of the family they are given', () {
      // Arrange
      final views = [_declaration(className: 'AView', name: 'a', folders: <String>[])];

      // Act
      final code = writeRoutes(found: views, entryLibrary: 'package:fiber_app/desktop.dart');

      // Assert
      expect(code, contains("import 'package:fiber_app/desktop.dart';"));
      expect(code, isNot(contains("import 'package:fiber_app/mobile.dart';")));
    });
  });
}
