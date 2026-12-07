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

import 'dart:async';

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final class _HookState {
  String title = 'empty';
}

/// A notifier that records its hooks in [log].
final class _Hooked extends ProviderNotifier<_HookState> {
  final List<String> log;
  final String name;
  final bool throwInInitState;

  _Hooked({required this.log, this.name = 'a', this.throwInInitState = false})
    : super(_HookState());

  @override
  void initState(BuildContext context) {
    log.add('$name initState');
    if (throwInInitState) {
      throw StateError('initState failed');
    }
    state.title = 'ready';
    notifyListeners();
  }

  @override
  void lifeCycle({
    required BuildContext context,
    required AppLifecycleState lifecycle,
  }) {
    log.add('$name lifeCycle ${lifecycle.name}');
  }

  @override
  void ready(BuildContext context) {
    log.add('$name ready');
  }

  @override
  void dispose() {
    log.add('$name dispose');
    super.dispose();
  }
}

/// A second type, so that two notifiers can be nested.
final class _OtherHooked extends _Hooked {
  _OtherHooked(List<String> log) : super(log: log, name: 'b');
}

/// A notifier whose [lifeCycle] throws.
final class _ThrowingLifeCycle extends ProviderNotifier<_HookState> {
  _ThrowingLifeCycle() : super(_HookState());

  @override
  void lifeCycle({
    required BuildContext context,
    required AppLifecycleState lifecycle,
  }) {
    throw StateError('lifeCycle failed');
  }
}

/// A plain [ChangeNotifier] with methods of the same names, not hooks.
final class _Plain extends ChangeNotifier {
  final List<String> log = [];

  void initState() => log.add('initState');

  void lifeCycle(AppLifecycleState lifecycle) => log.add('lifeCycle');
}

/// A notifier that uses the context given to its hooks.
final class _ContextUser extends ProviderNotifier<_HookState> {
  final List<String> contexts;

  _ContextUser(this.contexts) : super(_HookState());

  @override
  void initState(BuildContext context) {
    contexts.add('initState ${context.read<_Hooked>().name}');
  }

  @override
  void ready(BuildContext context) {
    contexts.add('ready ${context.widget.runtimeType}');
    unawaited(
      showGeneralDialog<void>(
        context: context,
        pageBuilder: (_, _, _) => const Text('dialog'),
      ),
    );
  }

  @override
  void lifeCycle({
    required BuildContext context,
    required AppLifecycleState lifecycle,
  }) {
    contexts.add('lifeCycle mounted ${context.mounted}');
  }
}

Widget _wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

Widget _screen({required List<String> log, bool throwInInitState = false}) =>
    Provider<_Hooked>(
      create: (_) {
        log.add('create');
        return _Hooked(log: log, throwInInitState: throwInInitState);
      },
      builder: (context, provider, child) {
        log.add('build ${provider.state.title}');
        return ProviderBuilder<_Hooked>(
          select: (p) => p.state.title,
          builder: (p) => Text(p.state.title),
        );
      },
    );

/// Sends [lifecycle] to the binding, as the platform would.
void _sendLifecycle({
  required WidgetTester tester,
  required AppLifecycleState lifecycle,
}) {
  tester.binding.handleAppLifecycleStateChanged(lifecycle);
}

/// Puts the app back in the resumed state at the end of the test.
void _resumeAfterTest(WidgetTester tester) {
  addTearDown(
    () => tester.binding.handleAppLifecycleStateChanged(
      AppLifecycleState.resumed,
    ),
  );
}

void main() {
  group('initState', () {
    testWidgets('runs once, after create and before the first build', (
      tester,
    ) async {
      // Arrange
      final log = <String>[];

      // Act
      await tester.pumpWidget(_wrap(_screen(log: log)));
      await tester.pump();

      // Assert
      expect(log, ['create', 'a initState', 'build ready', 'a ready']);
      expect(find.text('ready'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('does not run again when the parent rebuilds or reassembles', (
      tester,
    ) async {
      // Arrange
      final log = <String>[];
      await tester.pumpWidget(_wrap(_screen(log: log)));
      log.clear();

      // Act
      await tester.pumpWidget(_wrap(_screen(log: log)));
      unawaited(tester.binding.reassembleApplication());
      await tester.pump();

      // Assert
      expect(log.where((e) => e.contains('initState')), isEmpty);
    });

    testWidgets('is not called for a notifier given with .value', (
      tester,
    ) async {
      // Arrange
      _resumeAfterTest(tester);
      final log = <String>[];
      final notifier = _Hooked(log: log);
      addTearDown(notifier.dispose);

      // Act
      await tester.pumpWidget(
        _wrap(
          Provider<_Hooked>.value(
            value: notifier,
            builder: (context, provider, child) => const SizedBox(),
          ),
        ),
      );
      _sendLifecycle(tester: tester, lifecycle: AppLifecycleState.inactive);

      // Assert
      expect(log, isEmpty);
    });

    testWidgets('reports an exception and still builds the screen', (
      tester,
    ) async {
      // Arrange
      final log = <String>[];

      // Act
      await tester.pumpWidget(_wrap(_screen(log: log, throwInInitState: true)));

      // Assert
      expect(
        tester.takeException(),
        isA<StateError>().having(
          (e) => e.message,
          'message',
          'initState failed',
        ),
      );
      expect(log, ['create', 'a initState', 'build empty', 'a ready']);
      expect(find.text('empty'), findsOneWidget);
    });

    testWidgets('is not called on a plain ChangeNotifier', (tester) async {
      // Arrange
      _resumeAfterTest(tester);
      late _Plain plain;

      // Act
      await tester.pumpWidget(
        _wrap(
          Provider<_Plain>(
            create: (_) => plain = _Plain(),
            builder: (context, provider, child) => const SizedBox(),
          ),
        ),
      );
      _sendLifecycle(tester: tester, lifecycle: AppLifecycleState.inactive);

      // Assert
      expect(plain.log, isEmpty);
    });
  });

  group('lifeCycle', () {
    testWidgets('receives each change of the app lifecycle, in order', (
      tester,
    ) async {
      // Arrange
      _resumeAfterTest(tester);
      final log = <String>[];
      await tester.pumpWidget(_wrap(_screen(log: log)));
      log.clear();

      // Act
      for (final lifecycle in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
        AppLifecycleState.detached,
        AppLifecycleState.resumed,
      ]) {
        _sendLifecycle(tester: tester, lifecycle: lifecycle);
      }

      // Assert
      expect(log, [
        'a lifeCycle inactive',
        'a lifeCycle hidden',
        'a lifeCycle paused',
        'a lifeCycle detached',
        'a lifeCycle resumed',
      ]);
    });

    testWidgets('stops before the notifier is disposed', (tester) async {
      // Arrange
      _resumeAfterTest(tester);
      final log = <String>[];
      await tester.pumpWidget(_wrap(_screen(log: log)));
      log.clear();

      // Act
      await tester.pumpWidget(const SizedBox());
      _sendLifecycle(tester: tester, lifecycle: AppLifecycleState.inactive);

      // Assert
      expect(log, ['a dispose']);
    });

    testWidgets('reports an exception, the other notifiers still receive it', (
      tester,
    ) async {
      // Arrange
      _resumeAfterTest(tester);
      final log = <String>[];
      await tester.pumpWidget(
        _wrap(
          Provider<_Hooked>(
            create: (_) => _Hooked(log: log),
            builder: (context, provider, child) => Provider<_ThrowingLifeCycle>(
              create: (_) => _ThrowingLifeCycle(),
              builder: (context, provider, child) => Provider<_OtherHooked>(
                create: (_) => _OtherHooked(log),
                builder: (context, provider, child) => const SizedBox(),
              ),
            ),
          ),
        ),
      );
      log.clear();

      // Act
      _sendLifecycle(tester: tester, lifecycle: AppLifecycleState.inactive);

      // Assert
      expect(
        tester.takeException(),
        isA<StateError>().having(
          (e) => e.message,
          'message',
          'lifeCycle failed',
        ),
      );
      expect(log, ['a lifeCycle inactive', 'b lifeCycle inactive']);
    });
  });

  group('ready', () {
    testWidgets('runs once, after the first frame', (tester) async {
      // Arrange
      final log = <String>[];

      // Act
      await tester.pumpWidget(_wrap(_screen(log: log)));
      await tester.pumpWidget(_wrap(_screen(log: log)));
      await tester.pump();

      // Assert
      expect(log.where((e) => e == 'a ready'), hasLength(1));
      expect(log.indexOf('a ready'), greaterThan(log.indexOf('build ready')));
    });

    testWidgets('a lazy notifier created in a callback gets it next frame', (
      tester,
    ) async {
      // Arrange
      final log = <String>[];
      await tester.pumpWidget(
        _wrap(
          ProviderStateNotifier<_Hooked>(
            create: (_) => _Hooked(log: log),
            child: Builder(builder: (context) => const SizedBox()),
          ),
        ),
      );
      final context = tester.element(find.byType(SizedBox));

      // Act
      context.read<_Hooked>();
      final beforeFrame = List.of(log);
      await tester.pump();

      // Assert
      expect(beforeFrame, ['a initState']);
      expect(log, ['a initState', 'a ready']);
    });

    testWidgets('is not called when the widget leaves before the frame ends', (
      tester,
    ) async {
      // Arrange
      final log = <String>[];
      await tester.pumpWidget(
        _wrap(
          ProviderStateNotifier<_Hooked>(
            create: (_) => _Hooked(log: log),
            child: const SizedBox(),
          ),
        ),
      );
      tester.element(find.byType(SizedBox)).read<_Hooked>();

      // Act
      await tester.pumpWidget(const SizedBox());

      // Assert
      expect(log, ['a initState', 'a dispose']);
    });
  });

  group('context', () {
    testWidgets(
      'initState may read another notifier with context.read during the '
      'build',
      (tester) async {
        // Arrange
        final contexts = <String>[];

        // Act
        await tester.pumpWidget(_contextScreen(contexts));

        // Assert
        expect(tester.takeException(), isNull);
        expect(contexts.first, 'initState a');
      },
    );

    testWidgets('ready receives the context of the Provider and can open a '
        'dialog', (tester) async {
      // Arrange
      final contexts = <String>[];

      // Act
      await tester.pumpWidget(_contextScreen(contexts));
      await tester.pumpAndSettle();

      // Assert
      expect(contexts, contains('ready NotifierScope<_ContextUser>'));
      expect(find.text('dialog'), findsOneWidget);
    });

    testWidgets('lifeCycle receives a mounted context', (tester) async {
      // Arrange
      _resumeAfterTest(tester);
      final contexts = <String>[];
      await tester.pumpWidget(_contextScreen(contexts));

      // Act
      _sendLifecycle(tester: tester, lifecycle: AppLifecycleState.inactive);

      // Assert
      expect(contexts.last, 'lifeCycle mounted true');
    });
  });
}

Widget _contextScreen(List<String> contexts) => MaterialApp(
  home: Provider<_Hooked>(
    create: (_) => _Hooked(log: []),
    builder: (context, provider, child) => Provider<_ContextUser>(
      create: (_) => _ContextUser(contexts),
      builder: (context, provider, child) => const SizedBox(),
    ),
  ),
);
