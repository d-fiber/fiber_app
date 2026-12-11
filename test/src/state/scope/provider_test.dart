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

const _initialTitle = 'title';
const _initialSubtitle = 'subtitle';

final class _ViewState {
  final String title;
  final String subtitle;

  const _ViewState({this.title = _initialTitle, this.subtitle = _initialSubtitle});
}

final class _ProviderMyView extends ChangeNotifier {
  _ViewState state = const _ViewState();
  bool isDisposed = false;

  void setTitle(String title) {
    state = _ViewState(title: title, subtitle: state.subtitle);
    notifyListeners();
  }

  void setSubtitle(String subtitle) {
    state = _ViewState(title: state.title, subtitle: subtitle);
    notifyListeners();
  }

  @override
  void dispose() {
    isDisposed = true;
    super.dispose();
  }
}

final class _ListNotifier extends ChangeNotifier {
  final List<int> items = [2];

  void add(int item) {
    items.add(item);
    notifyListeners();
  }
}

void main() {
  late int screenBuilds;
  late int titleBuilds;
  late int subtitleBuilds;
  late _ProviderMyView vm;

  setUp(() {
    screenBuilds = 0;
    titleBuilds = 0;
    subtitleBuilds = 0;
  });

  Widget screen(bool isSelecting) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Provider(
        create: (_) => vm = _ProviderMyView(),
        builder: (context, provider, child) {
          screenBuilds++;
          return Column(
            children: [
              ProviderBuilder<_ProviderMyView>(
                select: isSelecting ? (p) => p.state.title : null,
                builder: (p) {
                  titleBuilds++;
                  return Text(p.state.title);
                },
              ),
              ProviderBuilder<_ProviderMyView>(
                select: isSelecting ? (p) => p.state.subtitle : null,
                builder: (p) {
                  subtitleBuilds++;
                  return Text(p.state.subtitle);
                },
              ),
            ],
          );
        },
      ),
    );
  }

  testWidgets('the screen builder never rebuilds, the consumers without select all rebuild', (tester) async {
    // Arrange
    await tester.pumpWidget(screen(false));

    // Assert
    expect(screenBuilds, 1);
    expect(titleBuilds, 1);
    expect(subtitleBuilds, 1);

    // Act
    vm.setTitle('new title');
    await tester.pump();

    // Assert
    expect(find.text('new title'), findsOneWidget);
    expect(screenBuilds, 1);
    expect(titleBuilds, 2, reason: 'without select, every consumer rebuilds');
    expect(subtitleBuilds, 2, reason: 'without select, every consumer rebuilds');
  });

  testWidgets('select rebuilds only the concerned consumer', (tester) async {
    // Arrange
    await tester.pumpWidget(screen(true));

    // Act
    vm.setTitle('new title');
    await tester.pump();

    // Assert
    expect(find.text('new title'), findsOneWidget);
    expect(find.text('subtitle'), findsOneWidget);
    expect(screenBuilds, 1);
    expect(titleBuilds, 2);
    expect(subtitleBuilds, 1);

    // Act
    vm.setSubtitle('new subtitle');
    await tester.pump();

    // Assert
    expect(find.text('new subtitle'), findsOneWidget);
    expect(screenBuilds, 1);
    expect(titleBuilds, 2);
    expect(subtitleBuilds, 2);
  });

  testWidgets('notifyListeners without a change does not rebuild the consumers with select', (tester) async {
    // Arrange
    await tester.pumpWidget(screen(true));

    // Act
    vm.setTitle(_initialTitle);
    await tester.pump();

    // Assert
    expect(titleBuilds, 1);
    expect(subtitleBuilds, 1);
  });

  testWidgets('several notifications in one frame rebuild once', (tester) async {
    // Arrange
    await tester.pumpWidget(screen(false));

    // Act
    vm
      ..setTitle('a')
      ..setTitle('b')
      ..setSubtitle('c');
    await tester.pump();

    // Assert
    expect(find.text('b'), findsOneWidget);
    expect(find.text('c'), findsOneWidget);
    expect(titleBuilds, 2);
    expect(subtitleBuilds, 2);
  });

  testWidgets('select compares collections by content', (tester) async {
    // Arrange
    final notifier = _ListNotifier();
    var builds = 0;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Provider.value(
          value: notifier,
          builder: (context, provider, child) => ProviderBuilder<_ListNotifier>(
            select: (p) => p.items.where((e) => e.isEven).toList(),
            builder: (p) {
              builds++;
              return Text('${p.items.length}');
            },
          ),
        ),
      ),
    );

    // Act
    notifier.add(3);
    await tester.pump();

    // Assert
    expect(builds, 1, reason: 'the selected even items are still [2]');

    // Act
    notifier.add(4);
    await tester.pump();

    // Assert
    expect(builds, 2);
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('a Provider from create is disposed, a Provider from value is not', (tester) async {
    // Arrange
    await tester.pumpWidget(screen(false));
    final created = vm;

    // Act
    await tester.pumpWidget(const SizedBox());

    // Assert
    expect(created.isDisposed, isTrue);

    // Arrange
    final external = _ProviderMyView();
    await tester.pumpWidget(Provider.value(value: external, builder: (context, provider, child) => const SizedBox()));

    // Act
    await tester.pumpWidget(const SizedBox());

    // Assert
    expect(external.isDisposed, isFalse);
    external.dispose();
  });

  testWidgets('the builder receives the created provider, also found by context.read', (tester) async {
    // Arrange
    _ProviderMyView? received;
    late BuildContext screenContext;

    // Act
    await tester.pumpWidget(
      Provider(
        create: (_) => _ProviderMyView(),
        builder: (context, provider, child) {
          received = provider;
          screenContext = context;
          return const SizedBox();
        },
      ),
    );

    // Assert
    expect(received, isNotNull);
    expect(screenContext.read<_ProviderMyView>(), same(received));
  });

  testWidgets('with select, a useless notify does not call the builder', (tester) async {
    // Arrange
    await tester.pumpWidget(screen(true));

    // Act
    vm.setTitle(_initialTitle);
    await tester.pump();

    // Assert
    expect(titleBuilds, 1);
  });

  testWidgets('with select, the builder follows a new notifier instance and leaves the old one', (tester) async {
    // Arrange
    final first = _ProviderMyView();
    final second = _ProviderMyView()..state = const _ViewState(title: 'second');
    var builds = 0;

    Widget app(_ProviderMyView value) => Directionality(
      textDirection: TextDirection.ltr,
      child: Provider.value(
        value: value,
        builder: (context, provider, child) => ProviderBuilder<_ProviderMyView>(
          select: (p) => p.state.title,
          builder: (p) {
            builds++;
            return Text(p.state.title);
          },
        ),
      ),
    );

    await tester.pumpWidget(app(first));

    // Act
    await tester.pumpWidget(app(second));

    // Assert
    expect(find.text('second'), findsOneWidget);
    expect(builds, 2);
    expect(
      // ignore: invalid_use_of_protected_member
      first.hasListeners,
      isFalse,
      reason: 'the old instance is no longer listened to',
    );

    // Act
    first.setTitle('ignored');
    await tester.pump();

    // Assert
    expect(builds, 2);

    // Act
    second.setTitle('updated');
    await tester.pump();

    // Assert
    expect(find.text('updated'), findsOneWidget);
    expect(builds, 3, reason: 'the new instance is listened to');

    // Act
    await tester.pumpWidget(const SizedBox());

    // Assert
    // ignore: invalid_use_of_protected_member
    expect(second.hasListeners, isFalse);
    first.dispose();
    second.dispose();
  });

  testWidgets('select can be added and removed dynamically', (tester) async {
    // Arrange
    final notifier = _ProviderMyView();
    var builds = 0;

    Widget app(bool isSelecting) => Directionality(
      textDirection: TextDirection.ltr,
      child: Provider.value(
        value: notifier,
        builder: (context, provider, child) => ProviderBuilder<_ProviderMyView>(
          select: isSelecting ? (p) => p.state.title : null,
          builder: (p) {
            builds++;
            return Text('${p.state.title} ${p.state.subtitle}');
          },
        ),
      ),
    );

    await tester.pumpWidget(app(true));
    await tester.pumpWidget(app(false));
    final buildsBefore = builds;

    // Act
    notifier.setSubtitle('sub2');
    await tester.pump();

    // Assert
    expect(find.text('title sub2'), findsOneWidget);
    expect(builds, buildsBefore + 1, reason: 'the subtitle is not selected, but select was removed');
    await tester.pumpWidget(const SizedBox());
    notifier.dispose();
  });

  test('a Provider from create describes its factory and holds no value', () {
    // Arrange
    final provider = Provider(
      create: (_) => _ProviderMyView(),
      builder: (context, provider, child) => const SizedBox(),
    );

    // Act
    final description = provider.toDiagnosticsNode().getProperties().map((property) => property.name).toList();

    // Assert
    expect(description, contains('create'));
    expect(description, isNot(contains('value')));
  });

  test('a Provider from value describes its notifier and has no factory', () {
    // Arrange
    final notifier = _ProviderMyView();
    final provider = Provider.value(value: notifier, builder: (context, provider, child) => const SizedBox());

    // Act
    final description = provider.toDiagnosticsNode().getProperties().map((property) => property.name).toList();

    // Assert
    expect(description, contains('value'));
    expect(description, isNot(contains('create')));
    notifier.dispose();
  });
}
