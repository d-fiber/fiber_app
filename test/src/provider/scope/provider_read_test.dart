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

final class _Auth extends ChangeNotifier {}

final class _Cart extends ChangeNotifier {
  final _Auth auth;

  _Cart(this.auth);
}

final class _ReadInInitState extends StatefulWidget {
  final void Function(_Auth auth) onRead;

  const _ReadInInitState(this.onRead);

  @override
  State<_ReadInInitState> createState() => _ReadInInitStateState();
}

final class _ReadInInitStateState extends State<_ReadInInitState> {
  @override
  void initState() {
    super.initState();
    widget.onRead(context.read<_Auth>());
  }

  @override
  Widget build(BuildContext context) => const SizedBox();
}

Widget _wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

void main() {
  testWidgets('finds the Provider above, from a callback', (tester) async {
    // Arrange
    late _Auth auth;
    late BuildContext below;
    await tester.pumpWidget(
      _wrap(
        Provider<_Auth>(
          create: (_) => auth = _Auth(),
          builder: (context, provider, child) => Builder(
            builder: (context) {
              below = context;
              return const SizedBox();
            },
          ),
        ),
      ),
    );

    // Act
    final read = below.read<_Auth>();

    // Assert
    expect(read, same(auth));
  });

  testWidgets('works in initState', (tester) async {
    // Arrange
    late _Auth created;
    _Auth? read;

    // Act
    await tester.pumpWidget(
      _wrap(
        Provider<_Auth>(
          create: (_) => created = _Auth(),
          builder: (context, provider, child) =>
              _ReadInInitState((auth) => read = auth),
        ),
      ),
    );

    // Assert
    expect(tester.takeException(), isNull);
    expect(read, same(created));
  });

  testWidgets('works in a create, which runs during the build', (tester) async {
    // Arrange
    late _Auth auth;
    _Cart? cart;

    // Act
    await tester.pumpWidget(
      _wrap(
        Provider<_Auth>(
          create: (_) => auth = _Auth(),
          builder: (context, provider, child) => Provider<_Cart>(
            create: (context) => _Cart(context.read<_Auth>()),
            builder: (context, provider, child) {
              cart = provider;
              return const SizedBox();
            },
          ),
        ),
      ),
    );

    // Assert
    expect(tester.takeException(), isNull);
    expect(cart?.auth, same(auth));
  });

  testWidgets('asserts when called while the widget builds', (tester) async {
    // Act
    await tester.pumpWidget(
      _wrap(
        Provider<_Auth>(
          create: (_) => _Auth(),
          builder: (context, provider, child) => Builder(
            builder: (context) {
              context.read<_Auth>();
              return const SizedBox();
            },
          ),
        ),
      ),
    );

    // Assert
    expect(
      tester.takeException(),
      isA<AssertionError>().having(
        (e) => e.message,
        'message',
        allOf(
          contains(
            'context.read<_Auth>() was called while Builder was '
            'building',
          ),
          contains('Use the Provider given to the builder'),
        ),
      ),
    );
  });

  testWidgets('asserts when called in the builder of a LayoutBuilder', (
    tester,
  ) async {
    // Act
    await tester.pumpWidget(
      _wrap(
        Provider<_Auth>(
          create: (_) => _Auth(),
          builder: (context, provider, child) => LayoutBuilder(
            builder: (context, _) {
              context.read<_Auth>();
              return const SizedBox();
            },
          ),
        ),
      ),
    );

    // Assert
    expect(
      tester.takeException(),
      isA<AssertionError>().having(
        (e) => e.message,
        'message',
        contains('context.read<_Auth>() was called while LayoutBuilder'),
      ),
    );
  });

  testWidgets('throws an error naming the type and the widget when not found', (
    tester,
  ) async {
    // Arrange
    late BuildContext context;
    await tester.pumpWidget(
      Builder(
        builder: (c) {
          context = c;
          return const SizedBox();
        },
      ),
    );

    // Act
    Object? error;
    try {
      context.read<_Auth>();
    } on Object catch (e) {
      error = e;
    }

    // Assert
    expect(
      error.toString(),
      allOf(
        contains('No Provider<_Auth> found above this Builder widget.'),
        contains('No Provider<_Auth> is mounted.'),
      ),
    );
  });
}
