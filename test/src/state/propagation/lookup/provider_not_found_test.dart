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

base class _Base extends ChangeNotifier {}

final class _Sub extends _Base {}

final class _Other extends ChangeNotifier {}

Widget _wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

/// The message of what [read] throws (a FlutterError is expected).
String _errorOf(void Function() read) {
  try {
    read();
  } on Object catch (e) {
    return e.toString();
  }
  return 'no error';
}

void main() {
  testWidgets('a ProviderBuilder names the type and itself', (tester) async {
    // Act
    await tester.pumpWidget(
      _wrap(ProviderBuilder<_Other>(builder: (_) => const SizedBox())),
    );

    // Assert
    expect(
      tester.takeException(),
      isA<FlutterError>().having(
        (e) => e.toString(),
        'message',
        allOf(
          contains(
            'No Provider<_Other> found above this ProviderBuilder<_Other> '
            'widget.',
          ),
          contains('No Provider<_Other> is mounted. Add a Provider<_Other>'),
          contains('hot restart'),
        ),
      ),
    );
  });

  testWidgets('a missing type argument is named as the cause', (tester) async {
    // Act
    await tester.pumpWidget(
      _wrap(
        Provider<_Other>(
          create: (_) => _Other(),
          builder: (context, provider, child) =>
              ProviderBuilder(builder: (_) => const SizedBox()),
        ),
      ),
    );

    // Assert
    expect(
      tester.takeException().toString(),
      contains('The type argument is ChangeNotifier: it is missing'),
    );
  });

  testWidgets(
    'the context of the widget creating the Provider is named as the cause',
    (tester) async {
      // Arrange
      late BuildContext outer;
      await tester.pumpWidget(
        _wrap(
          Builder(
            builder: (context) {
              outer = context;
              return Provider<_Other>(
                create: (_) => _Other(),
                builder: (context, provider, child) => const SizedBox(),
              );
            },
          ),
        ),
      );

      // Act
      final message = _errorOf(() => outer.read<_Other>());

      // Assert
      expect(
        message,
        allOf(
          contains('No Provider<_Other> found above this Builder widget.'),
          contains('A Provider<_Other> is below this context'),
          contains('Use the context given to the builder of the Provider'),
        ),
      );
    },
  );

  testWidgets('a Provider in another route is named as the cause', (
    tester,
  ) async {
    // Arrange
    late BuildContext screen;
    BuildContext? pushed;
    await tester.pumpWidget(
      MaterialApp(
        home: Provider<_Other>(
          create: (_) => _Other(),
          builder: (context, provider, child) => Builder(
            builder: (context) {
              screen = context;
              return const SizedBox();
            },
          ),
        ),
      ),
    );
    unawaited(
      Navigator.of(screen).push(
        MaterialPageRoute<void>(
          builder: (context) {
            pushed = context;
            return const SizedBox();
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Act
    final message = _errorOf(() => pushed?.read<_Other>());

    // Assert
    expect(
      message,
      allOf(
        contains('A Provider<_Other> exists elsewhere in the tree'),
        contains('most likely in another route'),
        contains('Provider<_Other>.value(value: ...)'),
      ),
    );
  });

  testWidgets('a Provider of a subtype above is named as the cause', (
    tester,
  ) async {
    // Arrange
    late BuildContext below;
    await tester.pumpWidget(
      _wrap(
        Provider<_Sub>(
          create: (_) => _Sub(),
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
    final message = _errorOf(() => below.read<_Base>());

    // Assert
    expect(
      message,
      contains(
        'A Provider<_Sub> is above, and _Sub is a _Base, but the lookup is by '
        'exact type: ask for _Sub',
      ),
    );
  });

  testWidgets('a Provider declared with a supertype is named as the cause', (
    tester,
  ) async {
    // Arrange
    late BuildContext below;
    await tester.pumpWidget(
      _wrap(
        Provider<_Base>(
          create: (_) => _Sub(),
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
    final message = _errorOf(() => below.read<_Sub>());

    // Assert
    expect(
      message,
      contains(
        'A Provider<_Base> is above: its type argument is _Base, not _Sub, '
        'even if it creates a _Sub. Declare it as Provider<_Sub>',
      ),
    );
  });

  testWidgets('a ProviderOpacity without its Provider names itself', (
    tester,
  ) async {
    // Act
    await tester.pumpWidget(
      _wrap(
        ProviderOpacity<_Other>(opacity: (_) => 1, child: const SizedBox()),
      ),
    );

    // Assert
    expect(
      tester.takeException().toString(),
      contains(
        'No Provider<_Other> found above this ProviderOpacity<_Other> widget.',
      ),
    );
  });

  testWidgets('a ProviderPaint without its Provider names itself', (
    tester,
  ) async {
    // Act
    await tester.pumpWidget(
      _wrap(ProviderPaint<_Other>(painter: (provider, canvas, size) {})),
    );

    // Assert
    expect(
      tester.takeException().toString(),
      contains(
        'No Provider<_Other> found above this ProviderPaint<_Other> widget.',
      ),
    );
  });
}
