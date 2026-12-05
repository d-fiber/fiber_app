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

import 'package:fiber_analytika/testing.dart';
import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_logan/logan.dart' show Logan;
import 'package:fiber_logan/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';

const LogTag _cartTag = LogTag('cart');

final class _CartPaid extends AnalytikaEvent {
  static const AnalytikaEventName eventName = AnalytikaEventName('cart_paid');

  const _CartPaid();

  @override
  AnalytikaEventName get name => eventName;

  @override
  Map<String, Object?> toJson() => const {};
}

final class _CartState {
  int payments = 0;
}

final class _CartViewModel extends ProviderNotifier<_CartState> {
  _CartViewModel() : super(_CartState());

  void pay() {
    state.payments += 1;
    logan.info(message: 'Cart paid.', tag: _cartTag);
    analytika.track(const _CartPaid());
    notifyListeners();
  }
}

void main() {
  setUp(() => FiberApp.debugServicesInitialized = true);

  tearDown(() async {
    await FiberApp.dispose();
    FiberApp.debugServicesInitialized = null;
  });

  test('a ViewModel has the analytika writer of a service', () {
    // Arrange
    final viewModel = _CartViewModel();
    addTearDown(viewModel.dispose);

    // Act
    final analytika = viewModel.analytika;

    // Assert
    expect(identical(analytika, const AnalytikaWriter()), isTrue);
  });

  test('a ViewModel reads logan, the writer with no tag', () {
    // Act
    const writer = logan;

    // Assert
    expect(writer.tag, isNull);
    expect(identical(writer, const LogWriter()), isTrue);
  });

  testWidgets('a ViewModel writes to the logs and the analytics', (
    tester,
  ) async {
    // Arrange
    final database = sqlite3.openInMemory();
    await tester.runAsync(() async {
      await startLoganForTest(database: database);
      await startAnalytikaForTest(database: database);
      await FiberApp.initialize();
    });
    addTearDown(
      () => tester.runAsync(() async {
        await FiberApp.dispose();
        await Analytika.dispose();
        await Logan.dispose();
      }),
    );
    Analytika.consent.set(AnalytikaConsent.granted);
    final viewModel = _CartViewModel();
    addTearDown(viewModel.dispose);

    // Act
    viewModel.pay();

    // Assert
    final entry = Logan.logs.latest(1).value.single;
    expect(entry.message, 'Cart paid.');
    expect(entry.tag, _cartTag);
    final events = Analytika.events
        .ofSession(Analytika.sessions.currentId!)
        .value;
    expect(events.map((event) => event.name), [_CartPaid.eventName]);
  });
}
