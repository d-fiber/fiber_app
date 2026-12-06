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
import 'package:fiber_app/testing.dart';
import 'package:flutter/widgets.dart';

final class _Basket {
  int items = 0;
}

final class _BasketViewModel extends ProviderNotifier<_Basket> {
  _BasketViewModel() : super(_Basket());

  void add() {
    state.items += 1;
    notifyListeners();
  }
}

AppRouter _router() => AppRouter(
  initialLocation: '/home',
  routes: [
    ViewRoute(path: '/home', view: Text, build: (_) => const Text('home')),
  ],
);

void main() {
  notifierTest<_BasketViewModel>(
    'the test kit of provider comes with this import',
    build: _BasketViewModel.new,
    act: (basket) => basket.add(),
    expectNotifies: 1,
    verify: (basket) => expect(basket.state.items, 1),
  );

  testWidgets('flutter_test comes with this import', (tester) async {
    // Arrange
    final basket = _BasketViewModel();
    addTearDown(basket.dispose);

    // Act
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Provider<_BasketViewModel>.value(
          value: basket,
          builder: (context, provider, child) =>
              ProviderBuilder<_BasketViewModel>(
                builder: (basket) => Text('${basket.state.items}'),
              ),
        ),
      ),
    );

    // Assert
    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('pumpFiberApp starts the app side and shows the app without '
      'its services', (tester) async {
    // Arrange
    var servicesStarted = false;
    Future<void> services() async => servicesStarted = true;
    addTearDown(() => expect(FiberApp.isInitialized.value, isFalse));

    // Act
    await tester.pumpFiberApp(FiberApp(services: services, router: _router));

    // Assert
    expect(servicesStarted, isFalse);
    expect(FiberApp.isInitialized.value, isTrue);
    expect(find.text('home'), findsOneWidget);
  });
}
