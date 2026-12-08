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
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final class _AuthState {
  String? userId;
  int ping = 0;
  final List<String> roles = [];
}

final class _AuthVM extends ProviderNotifier<_AuthState> {
  int listeners = 0;

  _AuthVM() : super(_AuthState());

  @override
  void addListener(VoidCallback listener) {
    listeners++;
    super.addListener(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    listeners--;
    super.removeListener(listener);
  }

  void login(String id) {
    state.userId = id;
    notifyListeners();
  }

  void logout() {
    state.userId = null;
    notifyListeners();
  }

  void touch() {
    state.ping++;
    notifyListeners();
  }

  void addRole(String role) {
    state.roles.add(role);
    notifyListeners();
  }
}

final class _CartState {
  final List<String?> loadedFor = [];
  final List<List<String>> roles = [];
}

final class _CartVM extends ProviderNotifier<_CartState> {
  final _AuthVM auth;
  late final VoidCallback removeRoles;

  _CartVM({required this.auth, bool fireImmediately = false})
    : super(_CartState()) {
    listenTo(
      source: auth,
      select: (a) => a.state.userId,
      onChange: loadCart,
      fireImmediately: fireImmediately,
    );
    removeRoles = listenTo(
      source: auth,
      select: (a) => a.state.roles,
      onChange: (roles) => state.roles.add(List.of(roles)),
    );
  }

  void loadCart(String? userId) {
    state.loadedFor.add(userId);
    notifyListeners();
  }
}

final class _Ping extends ProviderNotifier<List<int>> {
  _Ping() : super([0]);

  void follow({required _Ping other, required int limit}) {
    listenTo(
      source: other,
      select: (o) => o.state[0],
      onChange: (v) {
        if (v < limit) {
          state[0] = v + 1;
          notifyListeners();
        }
      },
    );
  }

  void set(int v) {
    state[0] = v;
    notifyListeners();
  }
}

void main() {
  group('listenTo', () {
    test('fires on change only, with select semantics', () {
      // Arrange
      final auth = _AuthVM();
      final cart = _CartVM(auth: auth);

      // Assert
      expect(cart.state.loadedFor, isEmpty);

      // Act
      auth.touch();

      // Assert
      expect(cart.state.loadedFor, isEmpty);

      // Act
      auth.login('u1');

      // Assert
      expect(cart.state.loadedFor, ['u1'], reason: 'synchronous');

      // Act
      auth.login('u1');

      // Assert
      expect(cart.state.loadedFor, ['u1']);

      // Act
      auth.logout();

      // Assert
      expect(cart.state.loadedFor, ['u1', null]);

      // Act
      auth.addRole('admin');
      auth.touch();
      auth.addRole('dev');

      // Assert
      expect(cart.state.roles, [
        ['admin'],
        ['admin', 'dev'],
      ], reason: 'collections are copied: an in-place change is seen');
      cart.dispose();
      auth.dispose();
    });

    test(
      'fireImmediately calls onChange right away with the current value',
      () {
        // Arrange
        final auth = _AuthVM()..login('u0');

        // Act
        final cart = _CartVM(auth: auth, fireImmediately: true);

        // Assert
        expect(cart.state.loadedFor, ['u0']);
        cart.dispose();
        auth.dispose();
      },
    );

    test('the listener is removed on dispose (no leak), or by the returned function, which can be called twice', () {
      // Arrange
      final auth = _AuthVM();
      final cart = _CartVM(auth: auth);

      // Assert
      expect(auth.listeners, 2);

      // Act
      cart.removeRoles();
      cart.removeRoles();

      // Assert
      expect(auth.listeners, 1);

      // Act
      auth.addRole('x');

      // Assert
      expect(cart.state.roles, isEmpty);

      // Act
      cart.dispose();

      // Assert
      expect(auth.listeners, 0);

      // Act
      auth.login('u1');

      // Assert
      expect(cart.state.loadedFor, isEmpty);
      auth.dispose();
    });

    test('disposing the listener after its source does not throw', () {
      // Arrange
      final auth = _AuthVM();
      final cart = _CartVM(auth: auth);

      // Act
      void disposeSourceFirst() {
        auth.dispose();
        cart.dispose();
      }

      // Assert
      expect(disposeSourceFirst, returnsNormally);
    });

    test('listenTo after dispose does nothing', () {
      // Arrange
      final auth = _AuthVM();
      final ping = _Ping()..dispose();

      // Act
      ping.follow(other: _Ping(), limit: 1);

      // Assert
      expect(auth.listeners, 0);
      auth.dispose();
    });

    test('works with any ChangeNotifier', () {
      // Arrange
      final source = ValueNotifier<int>(0);
      final ping = _Ping();
      final seen = <int>[];
      // ignore: invalid_use_of_protected_member
      ping.listenTo(
        source: source,
        select: (s) => s.value.isEven,
        onChange: (even) {
          seen.add(source.value);
        },
      );

      // Act
      source
        ..value = 2
        ..value = 3
        ..value = 5
        ..value = 6;

      // Assert
      expect(seen, [3, 6]);
      ping.dispose();
      source.dispose();
    });

    test(
      'mutual listeners converge; re-notify during onChange is replayed',
      () {
        // Arrange
        final a = _Ping();
        final b = _Ping();
        a.follow(other: b, limit: 5);
        b.follow(other: a, limit: 5);

        // Act
        a.set(1);

        // Assert
        expect(
          [a.state[0], b.state[0]],
          [5, 4],
          reason: 'a=1, b=2, a=3, b=4, a=5',
        );
        a.dispose();
        b.dispose();
      },
    );

    test('a cycle that never settles is stopped (assert in debug)', () {
      // Arrange
      final a = _Ping();
      final b = _Ping();
      a.follow(other: b, limit: 1 << 30);
      b.follow(other: a, limit: 1 << 30);
      final errors = <FlutterErrorDetails>[];
      final previous = FlutterError.onError;
      FlutterError.onError = errors.add;
      addTearDown(() => FlutterError.onError = previous);

      // Act
      a.set(1);

      // Assert
      expect(
        errors.map((e) => e.exception),
        contains(
          isA<AssertionError>().having(
            (e) => e.message,
            'message',
            contains('cycle'),
          ),
        ),
      );
      a.dispose();
      b.dispose();
    });
  });

  group('dependencies between ViewModels (DI)', () {
    testWidgets(
      'a Provider creating CartVM with context.read of the AuthVM above it listens to it until it is closed',
      (tester) async {
        // Arrange
        late _AuthVM auth;
        late _CartVM cart;
        final show = ValueNotifier<bool>(true);
        addTearDown(show.dispose);

        // Act
        await tester.pumpWidget(
          MaterialApp(
            home: Provider(
              create: (_) => auth = _AuthVM(),
              builder: (context, provider, child) =>
                  ValueListenableBuilder<bool>(
                    valueListenable: show,
                    builder: (context, visible, _) => !visible
                        ? const SizedBox()
                        : Provider(
                            create: (context) =>
                                cart = _CartVM(auth: context.read<_AuthVM>()),
                            builder: (context, provider, child) =>
                                ProviderBuilder<_CartVM>(
                                  select: (p) => p.state.loadedFor.length,
                                  builder: (p) => Text(
                                    'cart for ${p.state.loadedFor.lastOrNull}',
                                  ),
                                ),
                          ),
                  ),
            ),
          ),
        );

        // Assert
        expect(identical(cart.auth, auth), isTrue);
        expect(find.text('cart for null'), findsOneWidget);

        // Act
        auth.login('u1');
        await tester.pump();

        // Assert
        expect(find.text('cart for u1'), findsOneWidget);
        expect(auth.listeners, greaterThanOrEqualTo(2));

        // Act
        final before = auth.listeners;
        show.value = false;
        await tester.pump();

        // Assert
        expect(cart.disposed, isTrue);
        expect(
          auth.listeners,
          before - 2,
          reason: 'closing the cart screen removes its listeners from the auth',
        );

        // Act
        auth.login('u2');
        await tester.pump();
      },
    );

    testWidgets(
      'a Provider nested in a ProviderMulti2 reads its notifiers, all are disposed together',
      (tester) async {
        // Arrange
        late _CartVM cart;
        await tester.pumpWidget(
          MaterialApp(
            home: ProviderMulti2(
              create1: _AuthVM.new,
              create2: _Ping.new,
              builder: (context, provider1, provider2) => Provider(
                create: (context) =>
                    cart = _CartVM(auth: context.read<_AuthVM>()),
                builder: (context, provider, child) => ProviderBuilder<_CartVM>(
                  builder: (p) => Text('${p.state.loadedFor}'),
                ),
              ),
            ),
          ),
        );
        final auth = cart.auth;

        // Act
        auth.login('u1');
        await tester.pump();

        // Assert
        expect(find.text('[u1]'), findsOneWidget);

        // Act
        await tester.pumpWidget(const SizedBox());

        // Assert
        expect(cart.disposed, isTrue);
        expect(auth.disposed, isTrue);
      },
    );
  });
}
