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
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

final class _S {
  int a = 0;
}

final class _P extends ProviderNotifier<_S> {
  int listeners = 0;

  _P() : super(_S());

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);
    listeners++;
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
    listeners--;
  }

  void setA(int v) {
    state.a = v;
    notifyListeners();
  }
}

final class _Disposal extends ProviderNotifier<_S> {
  final String name;
  final List<String> disposals;
  final bool throwsOnDispose;

  _Disposal({
    required this.name,
    required this.disposals,
    this.throwsOnDispose = false,
  }) : super(_S());

  @override
  void dispose() {
    disposals.add(name);
    super.dispose();
    if (throwsOnDispose) {
      throw StateError('$name failed to dispose');
    }
  }
}

final class _First extends _Disposal {
  _First({required super.disposals}) : super(name: 'first');
}

final class _Failing extends _Disposal {
  _Failing({required super.disposals})
    : super(name: 'failing', throwsOnDispose: true);
}

final class _Last extends _Disposal {
  _Last({required super.disposals}) : super(name: 'last');
}

final class _Started extends ProviderNotifier<_S> {
  int starts = 0;

  _Started() : super(_S());

  @override
  void initState(BuildContext context) => starts++;
}

Widget _screenOf<T extends ChangeNotifier>(T Function() create) => Provider<T>(
  create: (_) => create(),
  builder: (context, provider, child) => const SizedBox(),
);

Widget _wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

void main() {
  testWidgets('follows Provider.value to another instance, child not rebuilt', (
    tester,
  ) async {
    // Arrange
    final first = _P()..state.a = 1;
    final second = _P()..state.a = 2;
    final reader = ProviderBuilder<_P>(
      select: (p) => p.state.a,
      builder: (p) => Text('${p.state.a}'),
    );
    Widget app(_P vm) => _wrap(
      Provider<_P>.value(
        value: vm,
        builder: (context, provider, child) => reader,
      ),
    );
    await tester.pumpWidget(app(first));

    // Assert
    expect(find.text('1'), findsOneWidget);

    // Act
    await tester.pumpWidget(app(second));

    // Assert
    expect(find.text('2'), findsOneWidget);
    expect(first.listeners, 0);
    expect(second.listeners, 1);

    // Act
    second.setA(3);
    await tester.pump();

    // Assert
    expect(find.text('3'), findsOneWidget);
  });

  group('dispose', () {
    testWidgets('a notifier created on first read is disposed on unmount', (
      tester,
    ) async {
      // Arrange
      _P? created;
      late BuildContext below;
      await tester.pumpWidget(
        _wrap(
          ProviderStateNotifier<_P>(
            create: (_) => created = _P(),
            child: Builder(
              builder: (context) {
                below = context;
                return const SizedBox();
              },
            ),
          ),
        ),
      );
      final read = below.read<_P>();

      // Act
      await tester.pumpWidget(const SizedBox());

      // Assert
      expect(read, same(created));
      expect(read.disposed, isTrue);
    });

    testWidgets(
      'a created notifier replaced by a value is disposed, the value never',
      (tester) async {
        // Arrange
        late _P created;
        final given = _P()..state.a = 5;
        final child = ProviderBuilder<_P>(builder: (p) => Text('${p.state.a}'));
        await tester.pumpWidget(
          _wrap(
            ProviderStateNotifier<_P>(
              create: (_) => created = _P(),
              child: child,
            ),
          ),
        );

        // Act
        await tester.pumpWidget(
          _wrap(ProviderStateNotifier<_P>.value(value: given, child: child)),
        );

        // Assert
        expect(find.text('5'), findsOneWidget);
        expect(created.disposed, isTrue);
        expect(created.listeners, 0);

        // Act
        await tester.pumpWidget(const SizedBox());

        // Assert
        expect(given.disposed, isFalse);
        given.dispose();
      },
    );

    testWidgets('a value replaced by another value is not disposed', (
      tester,
    ) async {
      // Arrange
      final first = _P();
      final second = _P();
      Widget app(_P vm) => _wrap(
        Provider<_P>.value(
          value: vm,
          builder: (context, provider, child) => const SizedBox(),
        ),
      );
      await tester.pumpWidget(app(first));

      // Act
      await tester.pumpWidget(app(second));
      await tester.pumpWidget(const SizedBox());

      // Assert
      expect(first.disposed, isFalse);
      expect(second.disposed, isFalse);
      first.dispose();
      second.dispose();
    });
  });

  testWidgets('a create reading its own type throws a clear error', (
    tester,
  ) async {
    // Act
    await tester.pumpWidget(
      _wrap(
        Provider<_P>(
          create: (context) {
            context.read<_P>();
            return _P();
          },
          builder: (context, provider, child) => const SizedBox(),
        ),
      ),
    );

    // Assert
    expect(
      tester.takeException(),
      isA<ProviderSelfReadError>().having(
        (e) => e.message,
        'message',
        contains(
          'The create function of Provider<_P> read a _P from its own '
          'context',
        ),
      ),
    );
  });

  testWidgets(
    'a hot reload keeps the created notifier and does not run create again',
    (tester) async {
      // Arrange
      var creates = 0;
      late _P created;
      await tester.pumpWidget(
        _wrap(
          Provider<_P>(
            create: (_) {
              creates++;
              return created = _P();
            },
            builder: (context, provider, child) => ProviderBuilder<_P>(
              select: (p) => p.state.a,
              builder: (p) => Text('${p.state.a}'),
            ),
          ),
        ),
      );

      // Act
      final reassembled = tester.binding.reassembleApplication();
      await tester.pump();
      await reassembled;
      created.setA(4);
      await tester.pump();

      // Assert
      expect(creates, 1);
      expect(created.disposed, isFalse);
      expect(find.text('4'), findsOneWidget);
    },
  );

  testWidgets('the widget tree dump shows the notifier, or that it is not '
      'created yet', (tester) async {
    // Arrange
    late BuildContext below;
    await tester.pumpWidget(
      _wrap(
        ProviderStateNotifier<_P>(
          create: (_) => _P(),
          child: Builder(
            builder: (context) {
              below = context;
              return const SizedBox();
            },
          ),
        ),
      ),
    );
    String inspectorProperties() => [
      for (final element
          in find
              .descendant(
                of: find.byType(ProviderStateNotifier<_P>),
                matching: find.byWidgetPredicate((_) => true),
                matchRoot: true,
              )
              .evaluate())
        for (final property in element.toDiagnosticsNode().getProperties())
          property.toString(),
    ].join('\n');

    // Assert
    expect(inspectorProperties(), contains('created on first read'));
    expect(inspectorProperties(), contains('notifier: not created yet'));

    // Act
    below.read<_P>();

    // Assert
    expect(inspectorProperties(), contains("notifier: Instance of '_P'"));
    expect(inspectorProperties(), isNot(contains('not created yet')));
  });

  group('twisted cases', () {
    testWidgets(
      'a dispose that throws is reported and the other screens are still disposed',
      (tester) async {
        // Arrange
        final disposals = <String>[];
        await tester.pumpWidget(
          _wrap(
            Column(
              children: [
                _screenOf(() => _First(disposals: disposals)),
                _screenOf(() => _Failing(disposals: disposals)),
                _screenOf(() => _Last(disposals: disposals)),
              ],
            ),
          ),
        );

        // Act
        await tester.pumpWidget(const SizedBox());

        // Assert
        expect(
          tester.takeException().toString(),
          contains('failing failed to dispose'),
        );
        expect(disposals, unorderedEquals(['first', 'failing', 'last']));
      },
    );

    testWidgets(
      'a created notifier replaced by a value is reported when its dispose throws',
      (tester) async {
        // Arrange
        final disposals = <String>[];
        final child = ProviderBuilder<_Failing>(
          builder: (p) => Text('${p.state.a}'),
        );
        await tester.pumpWidget(
          _wrap(
            ProviderStateNotifier<_Failing>(
              create: (_) => _Failing(disposals: disposals),
              child: child,
            ),
          ),
        );
        final given = _Failing(disposals: [])..state.a = 3;

        // Act
        await tester.pumpWidget(
          _wrap(
            ProviderStateNotifier<_Failing>.value(value: given, child: child),
          ),
        );

        // Assert
        expect(
          tester.takeException().toString(),
          contains('failing failed to dispose'),
        );
        expect(disposals, ['failing']);
        expect(find.text('3'), findsOneWidget);
      },
    );

    testWidgets('a create that throws is reported, then tried again', (
      tester,
    ) async {
      // Arrange
      var attempts = 0;
      late _P created;
      Widget app(String label) => _wrap(
        ProviderStateNotifier<_P>(
          lazy: false,
          create: (_) {
            attempts++;
            if (attempts == 1) throw StateError('no network');
            return created = _P();
          },
          child: Text(label),
        ),
      );
      await tester.pumpWidget(app('first'));

      // Assert
      expect(tester.takeException().toString(), contains('no network'));

      // Act
      await tester.pumpWidget(app('second'));

      // Assert
      expect(tester.takeException(), isNull);
      expect(find.text('second'), findsOneWidget);
      expect(attempts, 2);
      expect(created.disposed, isFalse);
    });

    testWidgets(
      'a value replaced by a create starts the created notifier once',
      (tester) async {
        // Arrange
        final given = _Started();
        final created = <_Started>[];
        final child = ProviderBuilder<_Started>(
          builder: (p) => Text(identical(p, given) ? 'given' : 'created'),
        );
        await tester.pumpWidget(
          _wrap(
            ProviderStateNotifier<_Started>.value(value: given, child: child),
          ),
        );

        // Act
        await tester.pumpWidget(
          _wrap(
            ProviderStateNotifier<_Started>(
              create: (_) {
                final notifier = _Started();
                created.add(notifier);
                return notifier;
              },
              child: child,
            ),
          ),
        );

        // Assert
        expect(find.text('created'), findsOneWidget);
        expect(created, hasLength(1));
        expect(created.single.starts, 1);
        expect(given.starts, 0, reason: 'a value is started by its owner');

        // Act
        await tester.pumpWidget(const SizedBox());

        // Assert
        expect(created.single.disposed, isTrue);
        expect(given.disposed, isFalse);
        given.dispose();
      },
    );

    testWidgets('a disposed value fails with a message naming its type', (
      tester,
    ) async {
      // Arrange
      final given = _P()..dispose();

      // Act
      await tester.pumpWidget(
        _wrap(
          Provider<_P>.value(
            value: given,
            builder: (context, provider, child) =>
                ProviderBuilder<_P>(builder: (p) => const SizedBox()),
          ),
        ),
      );

      // Assert
      expect(
        tester.takeException().toString(),
        contains('A _P was used after being disposed'),
      );
    });

    testWidgets('a lazy notifier never read is never created nor disposed', (
      tester,
    ) async {
      // Arrange
      var creations = 0;

      // Act
      await tester.pumpWidget(
        _wrap(
          ProviderStateNotifier<_P>(
            create: (_) {
              creations++;
              return _P();
            },
            child: const Text('never read'),
          ),
        ),
      );
      await tester.pumpWidget(const SizedBox());

      // Assert
      expect(creations, 0);
      expect(tester.takeException(), isNull);
    });
  });
}
