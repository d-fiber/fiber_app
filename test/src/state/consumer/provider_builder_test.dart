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

import '../../../provider/support/state_view.dart';
import '../../../provider/support/test_watch.dart';

Widget _ltr(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

final class _Pair {
  int a = 0;
  int b = 0;
}

final class _ProviderPair extends ProviderNotifier<_Pair> {
  _ProviderPair() : super(_Pair());

  void setA(int v) {
    state.a = v;
    notifyListeners();
  }

  void setB(int v) {
    state.b = v;
    notifyListeners();
  }
}

final class _CountedBuilds extends StatelessWidget {
  final List<int> builds;

  const _CountedBuilds(this.builds);

  @override
  Widget build(BuildContext context) {
    builds[0]++;
    return const SizedBox(width: 10, height: 10);
  }
}

final class _Rebuilder extends StatefulWidget {
  final WidgetBuilder builder;

  const _Rebuilder({super.key, required this.builder});

  @override
  State<_Rebuilder> createState() => _RebuilderState();
}

final class _RebuilderState extends State<_Rebuilder> {
  void rebuild() => setState(() {});

  @override
  Widget build(BuildContext context) => widget.builder(context);
}

final class _Todo {
  final int id;
  String title;
  bool done = false;

  _Todo({required this.id, required this.title});
}

final class _TodoState {
  final List<_Todo> todos;

  _TodoState(int count)
    : todos = [for (var i = 0; i < count; i++) _Todo(id: i, title: 't$i')];
}

final class _ProviderTodo extends ProviderNotifier<_TodoState> {
  _ProviderTodo(int count) : super(_TodoState(count));

  void rename({required int index, required String title}) {
    state.todos[index].title = title;
    notifyListeners();
  }

  void toggle(int index) {
    state.todos[index].done = !state.todos[index].done;
    notifyListeners();
  }

  void insertFirst(_Todo todo) {
    state.todos.insert(0, todo);
    notifyListeners();
  }

  void removeLast() {
    state.todos.removeLast();
    notifyListeners();
  }
}

int? _indexOfMovedRow({required List<_Todo> todos, required Key key}) {
  final id = (key as ValueKey<int>).value;
  final i = todos.indexWhere((t) => t.id == id);
  return i < 0 ? null : i;
}

enum Status { idle, running, stopped }

final class _ServerState {
  Status status = Status.idle;
  String name = 'server';
  final List<String> logs = [];
  final Map<String, List<int>> ports = {};

  _ServerState();
}

final class _ProviderServer extends ProviderNotifier<_ServerState> {
  _ProviderServer() : super(_ServerState());

  void setStatus(Status status) {
    state.status = status;
    notifyListeners();
  }

  void rename(String name) {
    state.name = name;
    notifyListeners();
  }

  void addLine(String line) {
    state.logs.add(line);
    notifyListeners();
  }

  void openPort({required String host, required int port}) {
    state.ports.putIfAbsent(host, () => []).add(port);
    notifyListeners();
  }

  // ignore: invalid_use_of_protected_member
  bool get listened => hasListeners;
}

final class _Bag {
  double d = 0;
  num n = 1;
  int i = 0;
  final Set<int> set = {};
  final Map<String, int> map = {};
  final List<int> list = [];
  final List<Object?> mixed = [1];
}

final class _BagNotifier extends ProviderNotifier<_Bag> {
  _BagNotifier() : super(_Bag());

  void change(void Function(_Bag bag) apply) {
    apply(state);
    notifyListeners();
  }
}

void main() {
  group('ProviderBuilder.child', () {
    testWidgets(
      'the child, even not const, is not rebuilt when the builder rebuilds',
      (tester) async {
        // Arrange
        final p = _ProviderPair();
        final childBuilds = [0];
        var builds = 0;
        Widget? received;
        await tester.pumpWidget(
          _ltr(
            Provider<_ProviderPair>.value(
              value: p,
              builder: (context, provider, child) =>
                  ProviderBuilder<_ProviderPair>.child(
                    select: (p) => p.state.a,
                    child: _CountedBuilds(childBuilds),
                    builder: (provider, child) {
                      builds++;
                      received = child;
                      return Column(
                        children: [Text('a=${provider.state.a}'), child],
                      );
                    },
                  ),
            ),
          ),
        );
        final first = received;

        // Assert
        expect(builds, 1);
        expect(childBuilds[0], 1);

        for (var i = 1; i <= 5; i++) {
          // Act
          p.setA(i);
          await tester.pump();

          // Assert
          expect(find.text('a=$i'), findsOneWidget);
        }

        // Assert
        expect(builds, 6);
        expect(childBuilds[0], 1, reason: 'child built once');
        expect(identical(received, first), isTrue);

        // Act
        p.setB(1);
        await tester.pump();

        // Assert
        expect(builds, 6, reason: 'b is not selected');
      },
    );

    testWidgets(
      'without select, the builder rebuilds on every notify and the child is kept',
      (tester) async {
        // Arrange
        final p = _ProviderPair();
        final childBuilds = [0];
        var builds = 0;
        await tester.pumpWidget(
          _ltr(
            Provider<_ProviderPair>.value(
              value: p,
              builder: (context, provider, child) =>
                  ProviderBuilder<_ProviderPair>.child(
                    child: _CountedBuilds(childBuilds),
                    builder: (provider, child) {
                      builds++;
                      return Row(
                        children: [Text('b=${provider.state.b}'), child],
                      );
                    },
                  ),
            ),
          ),
        );

        // Act
        p.setB(3);
        await tester.pump();

        // Assert
        expect(find.text('b=3'), findsOneWidget);
        expect(builds, 2);
        expect(childBuilds[0], 1);
      },
    );

    testWidgets('a rebuild of the parent passes the new child', (tester) async {
      // Arrange
      final p = _ProviderPair();
      var label = 'one';
      late StateSetter setOuter;
      await tester.pumpWidget(
        _ltr(
          Provider<_ProviderPair>.value(
            value: p,
            builder: (context, provider, child) => StatefulBuilder(
              builder: (context, set) {
                setOuter = set;
                return ProviderBuilder<_ProviderPair>.child(
                  select: (p) => p.state.a,
                  child: Text(label),
                  builder: (provider, child) =>
                      Column(children: [Text('${provider.state.a}'), child]),
                );
              },
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('one'), findsOneWidget);

      // Act
      setOuter(() => label = 'two');
      await tester.pump();

      // Assert
      expect(find.text('two'), findsOneWidget);
    });
  });

  group('one ProviderBuilder per row of a list', () {
    late _ProviderTodo vm;
    late Map<int, int> rowBuildsByIndex;
    late int listBuilds;

    setUp(() {
      rowBuildsByIndex = {};
      listBuilds = 0;
    });

    Widget app({required int count, bool keyed = false}) => _ltr(
      Provider(
        create: (_) => vm = _ProviderTodo(count),
        builder: (context, provider, child) => ProviderBuilder<_ProviderTodo>(
          select: (p) => p.state.todos.length,
          builder: (p) {
            listBuilds++;
            return ListView.builder(
              itemExtent: 20,
              itemCount: p.state.todos.length,
              findChildIndexCallback: keyed
                  ? (key) => _indexOfMovedRow(todos: p.state.todos, key: key)
                  : null,
              itemBuilder: (context, i) => ProviderBuilder<_ProviderTodo>(
                key: keyed ? ValueKey(p.state.todos[i].id) : null,
                select: (p) => [p.state.todos[i].title, p.state.todos[i].done],
                builder: (p) {
                  rowBuildsByIndex[i] = (rowBuildsByIndex[i] ?? 0) + 1;
                  final todo = p.state.todos[i];
                  return Text('${todo.title}${todo.done ? ' ✓' : ''}');
                },
              ),
            );
          },
        ),
      ),
    );

    int totalRowBuilds() => rowBuildsByIndex.values.fold(0, (a, b) => a + b);

    testWidgets('a change in place rebuilds only that row', (tester) async {
      // Arrange
      await tester.pumpWidget(app(count: 1000));
      final mounted = rowBuildsByIndex.length;
      final before = totalRowBuilds();

      // Assert
      expect(mounted, lessThan(60), reason: 'only the visible rows are built');

      // Act
      vm.rename(index: 3, title: 'renamed');
      await tester.pump();

      // Assert
      expect(find.text('renamed'), findsOneWidget);
      expect(totalRowBuilds(), before + 1);
      expect(rowBuildsByIndex[3], 2);

      // Act
      vm.toggle(5);
      await tester.pump();

      // Assert
      expect(find.text('t5 ✓'), findsOneWidget);
      expect(totalRowBuilds(), before + 2);
      expect(listBuilds, 1);
    });

    testWidgets('a notify with the same title rebuilds nothing', (
      tester,
    ) async {
      // Arrange
      const sameTitle = 't1';
      await tester.pumpWidget(app(count: 100));
      final before = totalRowBuilds();

      // Act
      vm.rename(index: 1, title: sameTitle);
      await tester.pump();

      // Assert
      expect(totalRowBuilds(), before);
      expect(listBuilds, 1);
    });

    testWidgets('a change of an off-screen row builds nothing until visible', (
      tester,
    ) async {
      // Arrange
      await tester.pumpWidget(app(count: 1000));
      final before = totalRowBuilds();

      // Act
      vm.rename(index: 900, title: 'far');
      await tester.pump();

      // Assert
      expect(totalRowBuilds(), before);

      // Act
      await tester.drag(find.byType(ListView), const Offset(0, -18000));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('far'), findsOneWidget);
    });

    testWidgets('insert and remove keep the list correct', (tester) async {
      // Arrange
      await tester.pumpWidget(app(count: 5));

      // Act
      vm.insertFirst(_Todo(id: 99, title: 'new'));
      await tester.pump();

      // Assert
      expect(listBuilds, 2);
      expect(tester.widgetList<Text>(find.byType(Text)).map((t) => t.data), [
        'new',
        't0',
        't1',
        't2',
        't3',
        't4',
      ]);

      // Act
      vm
        ..removeLast()
        ..removeLast();
      await tester.pump();

      // Assert
      expect(tester.takeException(), isNull);
      expect(tester.widgetList<Text>(find.byType(Text)).map((t) => t.data), [
        'new',
        't0',
        't1',
        't2',
      ]);
    });

    testWidgets('with keyed rows, the element follows its item on insert', (
      tester,
    ) async {
      // Arrange
      await tester.pumpWidget(app(count: 3, keyed: true));
      final elementOfT0 = tester.element(find.text('t0'));

      // Act
      vm.insertFirst(_Todo(id: 99, title: 'new'));
      await tester.pump();

      // Assert
      expect(tester.element(find.text('t0')), same(elementOfT0));
    });

    testWidgets('a list in the state changed in place is detected', (
      tester,
    ) async {
      // Arrange
      var builds = 0;
      await tester.pumpWidget(
        _ltr(
          Provider(
            create: (_) => vm = _ProviderTodo(2),
            builder: (context, provider, child) =>
                ProviderBuilder<_ProviderTodo>(
                  select: (p) => p.state.todos.map((t) => t.title).toList(),
                  builder: (p) {
                    builds++;
                    return Text(p.state.todos.map((t) => t.title).join(','));
                  },
                ),
          ),
        ),
      );

      // Act
      vm.rename(index: 1, title: 'b');
      await tester.pump();

      // Assert
      expect(find.text('t0,b'), findsOneWidget);
      expect(builds, 2);
    });
  });

  group('Provider with watch', () {
    late _ProviderServer vm;
    late int screenBuilds;
    late int statusBuilds;
    late int nameBuilds;
    late int logsBuilds;

    setUp(() {
      screenBuilds = statusBuilds = nameBuilds = logsBuilds = 0;
    });

    Widget view() => _ltr(
      stateView<_ProviderServer, _ServerState>(
        create: () => vm = _ProviderServer(),
        builder: (context, provider, state) {
          screenBuilds++;
          return Column(
            children: [
              provider.watch(
                select: (s) => s.status,
                builder: (status) {
                  statusBuilds++;
                  return Text('status ${status.name}');
                },
              ),
              provider.watch(
                select: (s) => s.name,
                builder: (name) {
                  nameBuilds++;
                  return Text('name $name');
                },
              ),
              provider.watch(
                select: (s) => s.logs,
                builder: (logs) {
                  logsBuilds++;
                  return Text('logs ${logs.join(',')}');
                },
              ),
            ],
          );
        },
      ),
    );

    testWidgets('the screen is built once and only the changed part rebuilds', (
      tester,
    ) async {
      // Act
      await tester.pumpWidget(view());

      // Assert
      expect(
        [screenBuilds, statusBuilds, nameBuilds, logsBuilds],
        [1, 1, 1, 1],
      );

      // Act
      vm.setStatus(Status.running);
      await tester.pump();

      // Assert
      expect(find.text('status running'), findsOneWidget);
      expect(
        [screenBuilds, statusBuilds, nameBuilds, logsBuilds],
        [1, 2, 1, 1],
      );
    });

    testWidgets('a list changed in place is detected', (tester) async {
      // Arrange
      await tester.pumpWidget(view());

      // Act
      vm.addLine('a');
      await tester.pump();

      // Assert
      expect(find.text('logs a'), findsOneWidget);

      // Act
      vm.addLine('b');
      await tester.pump();

      // Assert
      expect(find.text('logs a,b'), findsOneWidget);
      expect(logsBuilds, 3);
      expect(statusBuilds, 1);
    });

    testWidgets('a list inside a map changed in place is detected', (
      tester,
    ) async {
      // Arrange
      var builds = 0;
      await tester.pumpWidget(
        _ltr(
          stateView<_ProviderServer, _ServerState>(
            create: () => vm = _ProviderServer(),
            builder: (context, provider, state) => provider.watch(
              select: (s) => s.ports,
              builder: (ports) {
                builds++;
                return Text('$ports');
              },
            ),
          ),
        ),
      );

      // Act
      vm.openPort(host: 'a', port: 80);
      await tester.pump();
      vm.openPort(host: 'a', port: 443);
      await tester.pump();

      // Assert
      expect(find.text('{a: [80, 443]}'), findsOneWidget);
      expect(builds, 3);
    });

    testWidgets(
      'several values selected as a list rebuild only when one of them changes',
      (tester) async {
        // Arrange
        var builds = 0;
        await tester.pumpWidget(
          _ltr(
            stateView<_ProviderServer, _ServerState>(
              create: () => vm = _ProviderServer(),
              builder: (context, provider, state) => provider.watch(
                select: (s) => [s.status, s.logs],
                builder: (values) {
                  builds++;
                  return Text('$values');
                },
              ),
            ),
          ),
        );

        // Act
        vm.rename('other');
        await tester.pump();

        // Assert
        expect(builds, 1, reason: 'the name is not selected');

        // Act
        vm.addLine('x');
        await tester.pump();

        // Assert
        expect(find.text('[Status.idle, [x]]'), findsOneWidget);
        expect(builds, 2);
      },
    );

    testWidgets('a notify without change rebuilds nothing', (tester) async {
      // Arrange
      await tester.pumpWidget(view());

      // Act
      vm
        ..setStatus(Status.idle)
        ..rename('server')
        // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
        ..notifyListeners();
      await tester.pump();

      // Assert
      expect(
        [screenBuilds, statusBuilds, nameBuilds, logsBuilds],
        [1, 1, 1, 1],
      );
    });

    testWidgets('several notifies in one frame rebuild once', (tester) async {
      // Arrange
      await tester.pumpWidget(view());

      // Act
      vm
        ..setStatus(Status.running)
        ..setStatus(Status.stopped)
        ..addLine('a')
        ..addLine('b');
      await tester.pump();

      // Assert
      expect(find.text('status stopped'), findsOneWidget);
      expect(find.text('logs a,b'), findsOneWidget);
      expect([statusBuilds, logsBuilds], [2, 2]);
    });

    testWidgets(
      'a notify during build of a notifier not exposed by a Provider is '
      'deferred to the next frame',
      (tester) async {
        // Arrange
        final notifierWithoutProvider = _ProviderServer();

        // Act
        await tester.pumpWidget(
          _ltr(
            Column(
              children: [
                notifierWithoutProvider.watch(
                  select: (s) => s.status,
                  builder: (s) => Text('status ${s.name}'),
                ),
                LayoutBuilder(
                  builder: (context, _) {
                    if (notifierWithoutProvider.state.status == Status.idle) {
                      notifierWithoutProvider.setStatus(Status.running);
                    }
                    return const SizedBox();
                  },
                ),
              ],
            ),
          ),
        );

        // Assert
        expect(tester.takeException(), isNull);

        // Act
        await tester.pump();

        // Assert
        expect(find.text('status running'), findsOneWidget);
        await tester.pumpWidget(const SizedBox());
        notifierWithoutProvider.dispose();
      },
    );

    testWidgets('a select that throws shows the error, then recovers', (
      tester,
    ) async {
      // Arrange
      final errors = <FlutterErrorDetails>[];
      final previous = FlutterError.onError;
      FlutterError.onError = errors.add;

      try {
        await tester.pumpWidget(
          _ltr(
            stateView<_ProviderServer, _ServerState>(
              create: () => vm = _ProviderServer(),
              builder: (context, provider, state) => provider.watch(
                select: (s) {
                  if (s.status == Status.stopped) {
                    throw StateError('boom');
                  }
                  return s.status;
                },
                builder: (status) => Text('status ${status.name}'),
              ),
            ),
          ),
        );

        // Act
        vm.setStatus(Status.stopped);
        await tester.pump();

        // Assert
        expect(errors, isNotEmpty);

        // Act
        vm.setStatus(Status.running);
        await tester.pump();
      } finally {
        FlutterError.onError = previous;
      }

      // Assert
      expect(find.text('status running'), findsOneWidget);
    });

    testWidgets('the Provider is reachable with context.read', (tester) async {
      // Arrange
      late BuildContext below;
      await tester.pumpWidget(
        _ltr(
          stateView<_ProviderServer, _ServerState>(
            create: () => vm = _ProviderServer(),
            builder: (context, provider, state) => Builder(
              builder: (context) {
                below = context;
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      // Act
      final read = below.read<_ProviderServer>();

      // Assert
      expect(read, same(vm));
    });

    testWidgets(
      'unmount removes the listeners and disposes the Provider, and a later '
      'notify is ignored instead of throwing',
      (tester) async {
        // Arrange
        await tester.pumpWidget(view());
        final created = vm;

        // Assert
        expect(created.listened, isTrue);

        // Act
        await tester.pumpWidget(const SizedBox());

        // Assert
        expect(created.disposed, isTrue);

        // Act
        created.setStatus(Status.running);
      },
    );

    testWidgets('a watch removed from the tree stops listening', (
      tester,
    ) async {
      // Arrange
      final notifier = _ProviderServer();
      var show = true;
      late StateSetter setOuter;
      await tester.pumpWidget(
        _ltr(
          StatefulBuilder(
            builder: (context, setState) {
              setOuter = setState;
              return show
                  ? notifier.watch(
                      select: (s) => s.status,
                      builder: (s) => Text('$s'),
                    )
                  : const SizedBox();
            },
          ),
        ),
      );

      // Assert
      expect(notifier.listened, isTrue);

      // Act
      setOuter(() => show = false);
      await tester.pump();

      // Assert
      expect(notifier.listened, isFalse);
      notifier.dispose();
    });

    testWidgets('a watch follows a new Provider instance', (tester) async {
      // Arrange
      final first = _ProviderServer();
      final second = _ProviderServer()..state.name = 'second';
      Widget app(_ProviderServer n) =>
          _ltr(n.watch(select: (s) => s.name, builder: Text.new));
      await tester.pumpWidget(app(first));

      // Act
      await tester.pumpWidget(app(second));

      // Assert
      expect(find.text('second'), findsOneWidget);
      expect(first.listened, isFalse);

      // Act
      second.rename('renamed');
      await tester.pump();

      // Assert
      expect(find.text('renamed'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      first.dispose();
      second.dispose();
    });
  });

  group('select regressions found by the fuzz', () {
    late _BagNotifier bag;
    late int builds;

    setUp(() {
      bag = _BagNotifier();
      builds = 0;
    });

    tearDown(() => bag.dispose());

    Future<void> show<V>({
      required WidgetTester tester,
      required V Function(_Bag bag) select,
      String Function(V value)? render,
    }) {
      return tester.pumpWidget(
        _ltr(
          bag.watch<V>(
            select: select,
            builder: (value) {
              builds++;
              return Text(render == null ? '$value' : render(value));
            },
          ),
        ),
      );
    }

    Future<void> change({
      required WidgetTester tester,
      required void Function(_Bag) apply,
    }) async {
      bag.change(apply);
      await tester.pump();
    }

    group('values that are equal but render differently', () {
      testWidgets('0.0 then -0.0 rebuilds', (tester) async {
        // Arrange
        await show(tester: tester, select: (b) => b.d);

        // Act
        await change(tester: tester, apply: (b) => b.d = -0.0);

        // Assert
        expect(find.text('-0.0'), findsOneWidget);
      });

      testWidgets('1 then 1.0 rebuilds', (tester) async {
        // Arrange
        await show(tester: tester, select: (b) => b.n);

        // Act
        await change(tester: tester, apply: (b) => b.n = 1.0);

        // Assert
        expect(find.text('1.0'), findsOneWidget);
      });

      testWidgets('1 then 1.0 inside a list rebuilds', (tester) async {
        // Arrange
        await show(tester: tester, select: (b) => b.mixed);

        // Act
        await change(tester: tester, apply: (b) => b.mixed[0] = 1.0);

        // Assert
        expect(find.text('[1.0]'), findsOneWidget);
      });

      testWidgets('NaN then NaN does not rebuild', (tester) async {
        // Arrange
        bag.state.d = double.nan;
        await show(tester: tester, select: (b) => b.d);

        // Act
        await change(tester: tester, apply: (b) => b.d = double.nan);

        // Assert
        expect(builds, 1);
      });
    });

    group('iteration order of sets and maps', () {
      testWidgets('a set with the same elements in another order rebuilds', (
        tester,
      ) async {
        // Arrange
        bag.state.set.addAll([1, 2]);
        await show(tester: tester, select: (b) => b.set);

        // Act
        await change(
          tester: tester,
          apply: (b) => b.set
            ..remove(1)
            ..add(1),
        );

        // Assert
        expect(find.text('{2, 1}'), findsOneWidget);
      });

      testWidgets('a map with the same entries in another order rebuilds', (
        tester,
      ) async {
        // Arrange
        bag.state.map.addAll({'a': 1, 'b': 2});
        await show(tester: tester, select: (b) => b.map);

        // Act
        await change(
          tester: tester,
          apply: (b) => b.map['a'] = b.map.remove('a')!,
        );

        // Assert
        expect(find.text('{b: 2, a: 1}'), findsOneWidget);
      });
    });

    group('lazy iterables and views', () {
      testWidgets('a where() iterable rebuilds when its source changes', (
        tester,
      ) async {
        // Arrange
        await show(
          tester: tester,
          select: (b) => b.list.where((e) => e.isEven),
        );

        // Act
        await change(tester: tester, apply: (b) => b.list.add(2));

        // Assert
        expect(find.text('(2)'), findsOneWidget);
      });

      testWidgets('map.keys and map.values rebuild when the map changes', (
        tester,
      ) async {
        // Arrange
        await show(tester: tester, select: (b) => [b.map.keys, b.map.values]);

        // Act
        await change(tester: tester, apply: (b) => b.map['a'] = 1);

        // Assert
        expect(find.text('[(a), (1)]'), findsOneWidget);
      });

      testWidgets('map.entries is compared, not rebuilt every time', (
        tester,
      ) async {
        // Arrange
        bag.state.map['a'] = 1;
        await show(tester: tester, select: (b) => b.map.entries);

        // Act
        await change(tester: tester, apply: (_) {});

        // Assert
        expect(builds, 1);

        // Act
        await change(tester: tester, apply: (b) => b.map['a'] = 2);

        // Assert
        expect(find.text('(MapEntry(a: 2))'), findsOneWidget);
      });
    });

    group('errors', () {
      testWidgets(
        'a select that throws, then returns the value of the last successful '
        'build, shows that value again',
        (tester) async {
          // Arrange
          final errors = <FlutterErrorDetails>[];
          final previous = FlutterError.onError;
          FlutterError.onError = errors.add;
          try {
            await show(
              tester: tester,
              select: (b) {
                if (b.i == 1) {
                  throw StateError('boom');
                }
                return b.i;
              },
            );

            // Act
            await change(tester: tester, apply: (b) => b.i = 1);

            // Assert
            expect(errors, isNotEmpty);
            expect(find.byType(ErrorWidget), findsOneWidget);

            // Act
            await change(tester: tester, apply: (b) => b.i = 0);
          } finally {
            FlutterError.onError = previous;
          }

          // Assert
          expect(find.byType(ErrorWidget), findsNothing);
          expect(find.text('0'), findsOneWidget);
        },
      );

      testWidgets(
        'a new builder closure that throws, then the same value notified '
        'again, shows the value',
        (tester) async {
          // Arrange
          var fail = false;
          final errors = <FlutterErrorDetails>[];
          final previous = FlutterError.onError;
          FlutterError.onError = errors.add;
          late StateSetter setOuter;
          try {
            await tester.pumpWidget(
              _ltr(
                StatefulBuilder(
                  builder: (context, setState) {
                    setOuter = setState;
                    return bag.watch(
                      select: (b) => b.i,
                      builder: (i) {
                        if (fail) {
                          throw StateError('boom');
                        }
                        return Text('$i');
                      },
                    );
                  },
                ),
              ),
            );

            // Act
            setOuter(() => fail = true);
            await tester.pump();

            // Assert
            expect(errors, isNotEmpty);

            // Act
            fail = false;
            await change(tester: tester, apply: (_) {});
          } finally {
            FlutterError.onError = previous;
          }

          // Assert
          expect(find.text('0'), findsOneWidget);
        },
      );
    });

    group('notify while the tree is being built', () {
      testWidgets(
        'a notify from a LayoutBuilder under a Provider does not throw',
        (tester) async {
          // Arrange
          late _BagNotifier created;

          // Act
          await tester.pumpWidget(
            _ltr(
              stateView<_BagNotifier, _Bag>(
                create: () => created = _BagNotifier(),
                builder: (context, provider, state) => Column(
                  children: [
                    provider.watch(
                      select: (b) => b.i,
                      builder: (i) => Text('watch $i'),
                    ),
                    LayoutBuilder(
                      builder: (context, _) {
                        if (provider.state.i == 0) {
                          provider.change((b) => b.i = 1);
                        }
                        return const SizedBox();
                      },
                    ),
                  ],
                ),
              ),
            ),
          );

          // Assert
          expect(tester.takeException(), isNull);

          // Act
          await tester.pump();

          // Assert
          expect(find.text('watch 1'), findsOneWidget);

          // Act
          await tester.pumpWidget(const SizedBox());

          // Assert
          expect(created.disposed, isTrue);
        },
      );
    });
  });

  group('notify during build', () {
    testWidgets(
      'a builder also rebuilt by its parent builds once, with no extra frame',
      (tester) async {
        // Arrange
        var builds = 0;
        var notifyOnce = false;
        final key = GlobalKey<_RebuilderState>();
        await tester.pumpWidget(
          _ltr(
            Provider<_ProviderPair>(
              create: (_) => _ProviderPair(),
              builder: (context, provider, child) => _Rebuilder(
                key: key,
                builder: (context) => Column(
                  children: [
                    Builder(
                      builder: (context) {
                        if (notifyOnce) {
                          notifyOnce = false;
                          provider.setA(1);
                        }
                        return const SizedBox();
                      },
                    ),
                    ProviderBuilder<_ProviderPair>(
                      select: (p) => p.state.a,
                      builder: (p) {
                        builds++;
                        return Text('${p.state.a}');
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );

        // Act
        notifyOnce = true;
        key.currentState!.rebuild();
        await tester.pump();

        // Assert
        expect(find.text('1'), findsOneWidget);
        expect(builds, 2);

        // Act
        await tester.pump();

        // Assert
        expect(builds, 2, reason: 'no second build in an extra frame');
      },
    );

    testWidgets(
      'a notify from the builder itself, like a normalisation done in build, '
      'is not lost',
      (tester) async {
        // Arrange
        late _ProviderPair vm;
        await tester.pumpWidget(
          _ltr(
            Provider<_ProviderPair>(
              create: (_) => vm = _ProviderPair(),
              builder: (context, provider, child) =>
                  ProviderBuilder<_ProviderPair>(
                    select: (p) => p.state.a,
                    builder: (p) {
                      final shown = p.state.a;
                      if (shown == 1) {
                        p.setA(2);
                      }
                      return Text('$shown');
                    },
                  ),
            ),
          ),
        );

        // Act
        vm.setA(1);
        await tester.pump();
        await tester.pump();

        // Assert
        expect(find.text('2'), findsOneWidget);
      },
    );
  });
}
