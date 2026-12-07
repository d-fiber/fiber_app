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

import 'package:fiber_app/src/navigator/builder/model/view_parameter.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/view_fixture.dart';

void main() {
  late ViewFixture fixture;

  setUpAll(() async => fixture = await ViewFixture.create());
  tearDownAll(() => fixture.dispose());

  group('arity', () {
    test('a view with no parameter opens with no argument', () async {
      // Arrange
      final files = {'home_view.dart': simpleView(className: 'HomeView')};

      // Act
      final outcome = await fixture.build(
        scenario: 'no_parameter',
        files: files,
        usage: usageOf(
          scenario: 'no_parameter',
          body: 'context.navigator.home(); AppLocations.home();',
        ),
      );

      // Assert
      expect(outcome.error, isNull);
      expect(outcome.compileErrors, isEmpty);
    });

    test('a view with one path parameter takes it positionally', () async {
      // Arrange
      final files = {
        'order_view.dart': simpleView(
          className: 'OrderView',
          parameters: 'required this.id',
          fields: 'final int id;',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'one_path',
        files: files,
        usage: usageOf(
          scenario: 'one_path',
          body:
              'context.navigator.order(3); '
              'final String location = AppLocations.order(3);',
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(
        outcome.code,
        contains('Future<T?> order<T extends Object?>(int id)'),
      );
    });

    test('a view with one query parameter takes it as an optional '
        'positional', () async {
      // Arrange
      final files = {
        'map_view.dart': simpleView(
          className: 'MapView',
          parameters: 'this.zoom',
          fields: 'final int? zoom;',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'one_query',
        files: files,
        usage: usageOf(
          scenario: 'one_query',
          body:
              'context.navigator.map(); context.navigator.map(4); '
              'AppLocations.map(); AppLocations.map(4);',
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.code, contains('String map([int? zoom])'));
    });

    test('a view with two parameters takes them named', () async {
      // Arrange
      final files = {
        'product_view.dart': simpleView(
          className: 'ProductView',
          parameters: 'required this.id, this.tab',
          fields: 'final String id; final int? tab;',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'two_parameters',
        files: files,
        usage: usageOf(
          scenario: 'two_parameters',
          body:
              "context.navigator.product(id: '1', tab: 2); "
              "AppLocations.product(id: '1');",
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });

    test('the location takes the same parameters as the method', () async {
      // Arrange
      final files = {
        'store_view.dart': simpleView(
          className: 'StoreView',
          parameters: 'required this.id, this.tab',
          fields: 'final String id; final int? tab;',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'same_signature',
        files: files,
        usage: usageOf(
          scenario: 'same_signature',
          body:
              "context.navigator.store(id: '1', tab: 2); "
              "final String location = AppLocations.store(id: '1', tab: 2);",
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });

    test('a required nullable parameter goes in the query', () async {
      // Arrange
      final files = {
        'search_view.dart': simpleView(
          className: 'SearchView',
          parameters: 'required this.query',
          fields: 'final String? query;',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'required_nullable',
        files: files,
        usage: usageOf(
          scenario: 'required_nullable',
          body: "context.navigator.search(); context.navigator.search('a');",
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.views.single.parameters.single, isA<QueryParameter>());
    });
  });

  group('default values', () {
    test('a literal default is used when the URL lacks the value', () async {
      // Arrange
      final files = {
        'cart_view.dart': simpleView(
          className: 'CartView',
          parameters: 'this.count = 2',
          fields: 'final int count;',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'literal_default',
        files: files,
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.code, contains('?? 2'));
    });

    test('a default named by a private constant compiles', () async {
      // Arrange
      final files = {
        'cart_view.dart': simpleView(
          className: 'CartView',
          parameters: 'this.count = _start',
          fields: 'final int count; static const int _start = 3;',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'private_default',
        files: files,
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });

    test('a default named by a constant of another library compiles', () async {
      // Arrange
      final files = {
        'limits.dart':
            'const int startCount = 4;\n'
            "const String startName = 'it\\'s';\n",
        'cart_view.dart': simpleView(
          className: 'CartView',
          parameters: 'this.count = startCount, this.name = startName',
          fields: 'final int count; final String name;',
          imports: ['package:app/imported_default/limits.dart'],
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'imported_default',
        files: files,
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });

    test('a default enum value of another library compiles', () async {
      // Arrange
      final files = {
        'currency.dart':
            'enum Currency { euro, dollar }\n'
            'const Currency home = Currency.dollar;\n',
        'cart_view.dart': simpleView(
          className: 'CartView',
          parameters: 'this.currency = home',
          fields: 'final Currency currency;',
          imports: ['package:app/enum_default/currency.dart'],
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'enum_default',
        files: files,
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });

    test('a default of an extension type over an enum compiles', () async {
      // Arrange
      final files = {
        'kind.dart':
            'enum Kind { a, b }\n'
            'extension type const Wrapped(Kind value) {}\n'
            'const Wrapped start = Wrapped(Kind.b);\n',
        'kind_view.dart': simpleView(
          className: 'KindView',
          parameters: 'this.kind = start',
          fields: 'final Wrapped kind;',
          imports: ['package:app/wrapped_enum_default/kind.dart'],
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'wrapped_enum_default',
        files: files,
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(
        outcome.views.single.parameters.single,
        isA<QueryParameter>().having(
          (parameter) => parameter.defaultValue,
          'defaultValue',
          isNotNull,
        ),
      );
    });
  });

  group('types', () {
    test('every type a URL can hold goes in the URL and compiles', () async {
      // Arrange
      final files = {
        'kinds.dart':
            'enum Color { red, green }\n'
            'extension type const Name(String value) {}\n'
            'extension type const Count(int value) {}\n',
        'all_view.dart': simpleView(
          className: 'AllView',
          parameters:
              'this.i, this.d, this.n, this.b, this.s, this.e, this.t, '
              'this.u, this.dur, this.name, this.count',
          fields:
              'final int? i; final double? d; final num? n; final bool? b; '
              'final String? s; final Color? e; final DateTime? t; '
              'final Uri? u; final Duration? dur; final Name? name; '
              'final Count? count;',
          imports: ['package:app/all_types/kinds.dart'],
        ),
      };

      // Act
      final outcome = await fixture.build(scenario: 'all_types', files: files);

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(
        outcome.views.single.parameters,
        everyElement(isA<QueryParameter>()),
      );
    });

    test('every type a URL can hold goes in the path and compiles', () async {
      // Arrange
      final files = {
        'kinds.dart':
            'enum Color { red, green }\n'
            'extension type const Name(String value) {}\n',
        'all_view.dart': simpleView(
          className: 'AllView',
          parameters:
              'required this.i, required this.d, required this.n, '
              'required this.b, required this.s, required this.e, '
              'required this.t, required this.u, required this.dur, '
              'required this.name',
          fields:
              'final int i; final double d; final num n; final bool b; '
              'final String s; final Color e; final DateTime t; '
              'final Uri u; final Duration dur; final Name name;',
          imports: ['package:app/all_path_types/kinds.dart'],
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'all_path_types',
        files: files,
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(
        outcome.views.single.parameters,
        everyElement(isA<PathParameter>()),
      );
    });

    test('a type alias from another library compiles', () async {
      // Arrange
      final files = {
        'alias.dart': 'typedef Code = String;\n',
        'code_view.dart': simpleView(
          className: 'CodeView',
          parameters: 'this.code',
          fields: 'final Code? code;',
          imports: ['package:app/type_alias/alias.dart'],
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'type_alias',
        files: files,
        usage: usageOf(
          scenario: 'type_alias',
          body: "context.navigator.code('a');",
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });

    test('a private enum is refused with a message', () async {
      // Arrange
      final files = {
        'secret_view.dart':
            simpleView(
              className: 'SecretView',
              parameters: 'this.secret',
              fields: 'final _Secret? secret;',
            ).replaceFirst(
              '@NavigatorView',
              'enum _Secret { a }\n\n@NavigatorView',
            ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'private_type',
        files: files,
      );

      // Assert
      expect(outcome.error, contains('private'));
    });

    test('an extension type over a nullable value is refused', () async {
      // Arrange
      final files = {
        'maybe.dart': 'extension type const Maybe(String? value) {}\n',
        'maybe_view.dart': simpleView(
          className: 'MaybeView',
          parameters: 'required this.maybe',
          fields: 'final Maybe maybe;',
          imports: ['package:app/nullable_representation/maybe.dart'],
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'nullable_representation',
        files: files,
      );

      // Assert
      expect(outcome.error ?? outcome.compileErrors.join(), isNot(isEmpty));
      expect(outcome.compileErrors, isEmpty);
    });

    test('an extension type over an enum goes in the URL', () async {
      // Arrange
      final files = {
        'kind.dart':
            'enum Kind { a, b }\n'
            'extension type const Wrapped(Kind value) {}\n',
        'kind_view.dart': simpleView(
          className: 'KindView',
          parameters: 'this.kind',
          fields: 'final Wrapped? kind;',
          imports: ['package:app/wrapped_enum/kind.dart'],
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'wrapped_enum',
        files: files,
        usage: usageOf(
          scenario: 'wrapped_enum',
          body:
              'context.navigator.kind(const Wrapped(Kind.b)); '
              'final String location = AppLocations.kind(const Wrapped(Kind.a));',
          imports: ['package:app/wrapped_enum/kind.dart'],
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.views.single.parameters.single, isA<QueryParameter>());
    });

    test('two types of the same name from two libraries compile', () async {
      // Arrange
      final files = {
        'a/tab.dart': 'enum Tab { one, two }\n',
        'b/tab.dart': 'enum Tab { left, right }\n',
        'a/first_view.dart': simpleView(
          className: 'FirstView',
          parameters: 'this.tab',
          fields: 'final Tab? tab;',
          imports: ['package:app/same_type_name/a/tab.dart'],
        ),
        'b/second_view.dart': simpleView(
          className: 'SecondView',
          parameters: 'this.tab',
          fields: 'final Tab? tab;',
          imports: ['package:app/same_type_name/b/tab.dart'],
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'same_type_name',
        files: files,
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });

    test('two views of the same class name in two folders compile', () async {
      // Arrange
      final files = {
        'a/detail_view.dart': simpleView(
          className: 'DetailView',
          name: 'detail',
        ),
        'b/detail_view.dart': simpleView(
          className: 'DetailView',
          name: 'detail',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'same_class_name',
        files: files,
        usage: usageOf(
          scenario: 'same_class_name',
          body: 'context.navigator.a.detail(); context.navigator.b.detail();',
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });

    test('a view library that declares a name a parameter type also has '
        'compiles', () async {
      // Arrange
      final files = {
        'tab.dart': 'enum Tab { one, two }\n',
        'a/first_view.dart':
            '${simpleView(className: 'FirstView')}\nenum Tab { x }\n',
        'b/second_view.dart': simpleView(
          className: 'SecondView',
          parameters: 'this.tab',
          fields: 'final Tab? tab;',
          imports: ['package:app/shadowed_type/tab.dart'],
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'shadowed_type',
        files: files,
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });
  });

  group('types a URL cannot hold', () {
    for (final refusal in _refusals) {
      test('${refusal.description} stops the build with a message', () async {
        // Arrange
        final files = {
          'types.dart': _refusalTypes,
          'bad_view.dart': simpleView(
            className: 'BadView',
            parameters: refusal.parameter,
            fields: refusal.field,
            imports: [
              'package:app/${refusal.scenario}/types.dart',
              'package:flutter/foundation.dart',
            ],
          ),
        };

        // Act
        final outcome = await fixture.build(
          scenario: refusal.scenario,
          files: files,
        );

        // Assert
        expect(outcome.code, isNull);
        expect(
          outcome.error,
          startsWith(
            'The parameter "value" of BadView has the type '
            '${refusal.typeName}, which a URL cannot hold.',
          ),
        );
        expect(
          outcome.error,
          contains(
            'String, int, double, num, bool, DateTime, Duration, Uri, an '
            'enum, or an extension type over one of them',
          ),
        );
        expect(outcome.error, contains('Pass an id in the URL instead'));
      });
    }

    test('an object gets the whole message', () async {
      // Arrange
      final files = {
        'item.dart': 'final class Item { const Item(); }\n',
        'bag_view.dart': simpleView(
          className: 'BagView',
          parameters: 'required this.item',
          fields: 'final Item item;',
          imports: ['package:app/object_message/item.dart'],
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'object_message',
        files: files,
      );

      // Assert
      expect(
        outcome.error,
        'The parameter "item" of BagView has the type Item, which a URL '
        'cannot hold. A @NavigatorView takes only String, int, double, num, '
        'bool, DateTime, Duration, Uri, an enum, or an extension type over '
        'one of them (extension type ProductId(String value)), so that the '
        'screen opens the same from a link, a reload of the page or the '
        'browser history. Pass an id in the URL instead (required '
        'this.itemId) and load the object in the screen, through its '
        'ViewModel or a service.',
      );
    });

    test('one refused view stops the build of every view', () async {
      // Arrange
      final files = {
        'home_view.dart': simpleView(className: 'HomeView'),
        'tags_view.dart': simpleView(
          className: 'TagsView',
          parameters: 'this.tags',
          fields: 'final List<String>? tags;',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'one_refused',
        files: files,
      );

      // Assert
      expect(outcome.error, contains('TagsView'));
      expect(outcome.code, isNull);
    });
  });

  group('parameter names', () {
    test('names that are built-in identifiers compile', () async {
      // Arrange
      final files = {
        'odd_view.dart': simpleView(
          className: 'OddView',
          parameters:
              'this.get, this.late, this.required, this.async, this.await, '
              'this.dynamic, this.on',
          fields:
              'final int? get; final int? late; final int? required; '
              'final int? async; final int? await; final int? dynamic; '
              'final int? on;',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'builtin_names',
        files: files,
        usage: usageOf(
          scenario: 'builtin_names',
          body: 'context.navigator.odd(get: 1, late: 2, required: 3);',
        ),
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });

    for (final name in [
      'T',
      'routeLocation',
      'routeSegment',
      'encodeRouteValue',
    ]) {
      test('a parameter named $name compiles or is refused', () async {
        // Arrange
        final files = {
          'odd_view.dart': simpleView(
            className: 'OddView',
            parameters: 'required this.$name, this.other',
            fields: 'final String $name; final int? other;',
          ),
        };

        // Act
        final outcome = await fixture.build(
          scenario: 'name_$name',
          files: files,
        );

        // Assert
        expect(outcome.compileErrors, isEmpty);
      });
    }

    test(r'a parameter named with a $ is refused', () async {
      // Arrange
      final files = {
        'odd_view.dart': simpleView(
          className: 'OddView',
          parameters: r'this.$state',
          fields: r'final String? $state;',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'dollar_name',
        files: files,
      );

      // Assert
      expect(outcome.error, contains(r'$'));
    });

    test('a key parameter that is not a Key goes in the URL', () async {
      // Arrange
      final files = {
        'entry_view.dart': viewFile(
          body: '''
@NavigatorView(name: 'entry')
final class EntryView extends StatelessWidget {
  const EntryView({required this.code}) : super(key: null);

  final String code;

  @override
  Widget build(BuildContext context) => const SizedBox();
}
''',
        ),
      };

      // Act
      final outcome = await fixture.build(scenario: 'no_key', files: files);

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });
  });

  group('classes', () {
    test('a class that is not a widget is refused', () async {
      // Arrange
      final files = {
        'plain_view.dart': viewFile(
          body: '''
@NavigatorView(name: 'plain')
final class PlainView {
  const PlainView();
}
''',
        ),
      };

      // Act
      final outcome = await fixture.build(scenario: 'not_widget', files: files);

      // Assert
      expect(outcome.error, contains('Widget'));
    });

    test('a generic view is refused', () async {
      // Arrange
      final files = {
        'list_view.dart': viewFile(
          body: '''
@NavigatorView(name: 'items')
final class ItemsView<T> extends StatelessWidget {
  const ItemsView({super.key, this.items});

  final List<T>? items;

  @override
  Widget build(BuildContext context) => const SizedBox();
}
''',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'generic_view',
        files: files,
      );

      // Assert
      expect(outcome.error, contains('generic'));
    });

    test('a private class is refused', () async {
      // Arrange
      final files = {
        'hidden_view.dart': simpleView(
          className: '_HiddenView',
          name: 'hidden',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'private_class',
        files: files,
      );

      // Assert
      expect(outcome.error, contains('private'));
    });

    test('a sealed class is refused', () async {
      // Arrange
      final files = {
        'sealed_view.dart': viewFile(
          body: '''
@NavigatorView(name: 'sealed')
sealed class SealedView extends StatelessWidget {
  const SealedView({super.key});
}
''',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'sealed_class',
        files: files,
      );

      // Assert
      expect(outcome.error, isNotNull);
    });

    test('a positional parameter is refused', () async {
      // Arrange
      final files = {
        'item_view.dart': viewFile(
          body: '''
@NavigatorView(name: 'item')
final class ItemView extends StatelessWidget {
  const ItemView(this.id, {super.key});

  final int id;

  @override
  Widget build(BuildContext context) => const SizedBox();
}
''',
        ),
      };

      // Act
      final outcome = await fixture.build(scenario: 'positional', files: files);

      // Assert
      expect(outcome.error, contains('must be named'));
    });

    test('a view with only a named constructor is refused', () async {
      // Arrange
      final files = {
        'item_view.dart': viewFile(
          body: '''
@NavigatorView(name: 'item')
final class ItemView extends StatelessWidget {
  const ItemView.make({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox();
}
''',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'named_constructor',
        files: files,
      );

      // Assert
      expect(outcome.error, contains('unnamed constructor'));
    });

    test('a view built by a factory constructor compiles', () async {
      // Arrange
      final files = {
        'item_view.dart': viewFile(
          body: '''
@NavigatorView(name: 'item')
final class ItemView extends StatelessWidget {
  factory ItemView({Key? key, required int id}) => ItemView._(key, id);

  const ItemView._(Key? key, this.id) : super(key: key);

  final int id;

  @override
  Widget build(BuildContext context) => const SizedBox();
}
''',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'factory_constructor',
        files: files,
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
    });

    test('a private named parameter is read by its public name', () async {
      // Arrange
      final files = {
        'item_view.dart': viewFile(
          body: '''
@NavigatorView(name: 'item')
final class ItemView extends StatelessWidget {
  const ItemView({super.key, required this._id});

  final int _id;

  @override
  Widget build(BuildContext context) => Text(_id.toString());
}
''',
        ),
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'private_named',
        files: files,
        usage: usageOf(
          scenario: 'private_named',
          body: 'context.navigator.item(1);',
        ),
      );

      // Assert
      expect(outcome.error, isNull);
      expect(outcome.compileErrors, isEmpty);
    });
  });
}

/// The types the refused parameters of [_refusals] use.
const String _refusalTypes =
    'final class Item { const Item(); }\n'
    'final class Box<T> { const Box(); }\n'
    'extension type const Basket(List<int> ids) {}\n';

/// A parameter `value` whose type a URL cannot hold.
final class _Refusal {
  /// What the parameter is, in the name of the test.
  final String description;

  /// The folder of the scenario.
  final String scenario;

  /// The declaration of the field (`final Item? value;`).
  final String field;

  /// The parameter in the constructor.
  final String parameter;

  /// The type as the message names it.
  final String typeName;

  const _Refusal({
    required this.description,
    required this.scenario,
    required this.field,
    required this.typeName,
    this.parameter = 'this.value',
  });
}

/// Every kind of parameter the build refuses.
const List<_Refusal> _refusals = [
  _Refusal(
    description: 'an object',
    scenario: 'refused_object',
    field: 'final Item value;',
    parameter: 'required this.value',
    typeName: 'Item',
  ),
  _Refusal(
    description: 'a nullable object',
    scenario: 'refused_nullable_object',
    field: 'final Item? value;',
    typeName: 'Item?',
  ),
  _Refusal(
    description: 'a List<int>',
    scenario: 'refused_list',
    field: 'final List<int>? value;',
    typeName: 'List<int>?',
  ),
  _Refusal(
    description: 'a Map',
    scenario: 'refused_map',
    field: 'final Map<String, int>? value;',
    typeName: 'Map<String, int>?',
  ),
  _Refusal(
    description: 'a callback',
    scenario: 'refused_callback',
    field: 'final void Function(int)? value;',
    typeName: 'void Function(int)?',
  ),
  _Refusal(
    description: 'a callback through a typedef',
    scenario: 'refused_typedef_callback',
    field: 'final VoidCallback? value;',
    typeName: 'void Function()?',
  ),
  _Refusal(
    description: 'a record',
    scenario: 'refused_record',
    field: 'final (int, int)? value;',
    typeName: '(int, int)?',
  ),
  _Refusal(
    description: 'a dynamic',
    scenario: 'refused_dynamic',
    field: 'final dynamic value;',
    typeName: 'dynamic',
  ),
  _Refusal(
    description: 'an Object?',
    scenario: 'refused_object_type',
    field: 'final Object? value;',
    typeName: 'Object?',
  ),
  _Refusal(
    description: 'an extension type over a list',
    scenario: 'refused_wrapped_list',
    field: 'final Basket? value;',
    typeName: 'Basket?, an extension type over List<int>',
  ),
  _Refusal(
    description: 'a generic class',
    scenario: 'refused_generic',
    field: 'final Box<String>? value;',
    typeName: 'Box<String>?',
  ),
];
