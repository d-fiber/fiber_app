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

final class _ServerState {
  String status = 'idle';

  _ServerState();
}

final class _ProviderServer extends ProviderNotifier<_ServerState> {
  _ProviderServer() : super(_ServerState());

  void setStatus(String status) {
    state.status = status;
    notifyListeners();
  }
}

final class _AbState {
  int a = 0;
  int b = 0;
}

final class _ProviderAb extends ProviderNotifier<_AbState> {
  int listeners = 0;

  _ProviderAb() : super(_AbState());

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

/// A notifier that records its hooks in [events].
final class _ProviderHooked extends ProviderNotifier<_ServerState> {
  final List<String> events;

  _ProviderHooked(this.events) : super(_ServerState());

  @override
  void initState(BuildContext context) => events.add('initState');

  @override
  void lifeCycle({
    required BuildContext context,
    required AppLifecycleState lifecycle,
  }) => events.add('lifeCycle ${lifecycle.name}');
}

Widget _wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

void main() {
  late _ProviderServer server;

  testWidgets(
    'ProviderBuilder dependents are notified, the created provider is disposed',
    (tester) async {
      // Arrange
      var builds = 0;
      await tester.pumpWidget(
        _wrap(
          ProviderStateNotifier<_ProviderServer>(
            create: (_) => server = _ProviderServer(),
            child: ProviderBuilder<_ProviderServer>(
              builder: (provider) {
                builds++;
                return Text(provider.state.status);
              },
            ),
          ),
        ),
      );

      // Act
      server.setStatus('running');
      await tester.pump();

      // Assert
      expect(find.text('running'), findsOneWidget);
      expect(builds, 2);

      // Act
      await tester.pumpWidget(const SizedBox());

      // Assert
      expect(server.disposed, isTrue);
    },
  );

  testWidgets(
    'a notify during build does not throw, dependents are updated next frame',
    (tester) async {
      // Act
      await tester.pumpWidget(
        _wrap(
          ProviderStateNotifier<_ProviderServer>(
            create: (_) => server = _ProviderServer(),
            child: Column(
              children: [
                ProviderBuilder<_ProviderServer>(
                  builder: (provider) => Text(provider.state.status),
                ),
                LayoutBuilder(
                  builder: (context, _) {
                    if (server.state.status == 'idle') {
                      server.setStatus('running');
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
      expect(find.text('running'), findsOneWidget);
    },
  );

  testWidgets('ProviderStateNotifier.value does not dispose', (tester) async {
    // Arrange
    final external = _ProviderServer();
    await tester.pumpWidget(
      _wrap(
        ProviderStateNotifier.value(
          value: external,
          child: ProviderBuilder<_ProviderServer>(
            select: (p) => p.state.status,
            builder: (p) => Text(p.state.status),
          ),
        ),
      ),
    );

    // Act
    external.setStatus('running');
    await tester.pump();

    // Assert
    expect(find.text('running'), findsOneWidget);

    // Act
    await tester.pumpWidget(const SizedBox());

    // Assert
    expect(external.disposed, isFalse);
    external.dispose();
  });

  testWidgets(
    'a lazy ProviderStateNotifier is not created when nothing reads it',
    (tester) async {
      // Arrange
      var created = 0;

      // Act
      await tester.pumpWidget(
        _wrap(
          ProviderStateNotifier<_ProviderAb>(
            create: (_) {
              created++;
              return _ProviderAb();
            },
            child: const Text('nothing reads it'),
          ),
        ),
      );

      // Assert
      expect(created, 0);
    },
  );

  testWidgets('refuses ChangeNotifier as its type argument, in debug', (
    tester,
  ) async {
    // Act
    await tester.pumpWidget(
      _wrap(
        ProviderStateNotifier<ChangeNotifier>(
          create: (_) => _ProviderServer(),
          child: const SizedBox(),
        ),
      ),
    );

    // Assert
    expect(
      tester.takeException(),
      isA<AssertionError>().having(
        (e) => e.message,
        'message',
        contains(
          'the type argument is missing or was inferred as '
          'ChangeNotifier',
        ),
      ),
    );
  });

  testWidgets('throws a ProviderMissingContentError without child or builder', (
    tester,
  ) async {
    // Act
    await tester.pumpWidget(
      _wrap(
        ProviderStateNotifier<_ProviderServer>(
          create: (_) => _ProviderServer(),
        ),
      ),
    );

    // Assert
    expect(
      tester.takeException(),
      isA<ProviderMissingContentError>()
          .having((e) => e.notifierType, 'notifierType', _ProviderServer)
          .having(
            (e) => e.message,
            'message',
            'ProviderStateNotifier<_ProviderServer> must specify a child or a '
                'builder.',
          ),
    );
  });

  testWidgets(
    'a lazy ProviderStateNotifier starts initState and lifeCycle at the first read',
    (tester) async {
      // Arrange
      addTearDown(
        () => tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        ),
      );
      final events = <String>[];
      late BuildContext below;
      await tester.pumpWidget(
        _wrap(
          ProviderStateNotifier<_ProviderHooked>(
            create: (_) {
              events.add('create');
              return _ProviderHooked(events);
            },
            child: Builder(
              builder: (context) {
                below = context;
                return const SizedBox();
              },
            ),
          ),
        ),
      );
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      final beforeRead = List.of(events);

      // Act
      below.read<_ProviderHooked>();
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);

      // Assert
      expect(beforeRead, isEmpty);
      expect(events, ['create', 'initState', 'lifeCycle hidden']);
    },
  );

  testWidgets(
    'ProviderStateNotifier.value gets neither initState nor lifeCycle',
    (tester) async {
      // Arrange
      addTearDown(
        () => tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        ),
      );
      final events = <String>[];
      final external = _ProviderHooked(events);
      addTearDown(external.dispose);
      await tester.pumpWidget(
        _wrap(
          ProviderStateNotifier<_ProviderHooked>.value(
            value: external,
            child: ProviderBuilder<_ProviderHooked>(
              builder: (p) => Text(p.state.status),
            ),
          ),
        ),
      );

      // Act
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);

      // Assert
      expect(events, isEmpty);
    },
  );
}
