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
import 'package:fiber_app/src/provider/notifier/lifecycle/notify_after_dispose.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

final class _FeedState {
  String status = 'idle';
  String? error;
}

final class _Feed extends ProviderNotifier<_FeedState> {
  _Feed({required Stream<String> statuses}) : super(_FeedState()) {
    statuses
        .listen(
          (status) {
            state
              ..status = status
              ..error = null;
            notifyListeners();
          },
          onError: (Object error) {
            state.error = '$error';
            notifyListeners();
          },
        )
        .store(this);
  }

  void startPolling() {
    Timer(const Duration(seconds: 1), () {
      state.status = 'polled';
      notifyListeners();
    });
  }

  Future<void> load(Future<String> request) async {
    state.status = await request;
    notifyListeners();
  }
}

Widget _screen({required _Feed Function() create}) => Directionality(
  textDirection: TextDirection.ltr,
  child: Provider<_Feed>(
    create: (_) => create(),
    builder: (context, provider, child) => ProviderBuilder<_Feed>(
      select: (p) => [p.state.status, p.state.error],
      builder: (p) => Text('${p.state.status} ${p.state.error}'),
    ),
  ),
);

/// Records the notifies received after dispose until the test ends.
List<String> _recordNotifiesAfterDispose() {
  final sites = <String>[];
  final remove = debugAddNotifyAfterDisposeListener(
    (_, site) => sites.add(site),
  );
  addTearDown(remove);
  return sites;
}

void main() {
  late bool previousWarning;

  setUp(() {
    previousWarning = ProviderNotifier.debugWarnNotifyAfterDispose;
    ProviderNotifier.debugWarnNotifyAfterDispose = false;
  });

  tearDown(() {
    ProviderNotifier.debugWarnNotifyAfterDispose = previousWarning;
  });

  testWidgets(
    'an error of a stored stream is shown, the next value clears it',
    (tester) async {
      // Arrange
      final statuses = StreamController<String>();
      await tester.pumpWidget(
        _screen(create: () => _Feed(statuses: statuses.stream)),
      );

      // Act
      statuses.addError('offline');
      await tester.pump(Duration.zero);

      // Assert
      expect(find.text('idle offline'), findsOneWidget);

      // Act
      statuses.add('online');
      await tester.pump(Duration.zero);

      // Assert
      expect(find.text('online null'), findsOneWidget);
      await statuses.close();
    },
  );

  testWidgets(
    'a stored stream that emits after the screen closed reaches nothing',
    (tester) async {
      // Arrange
      final sites = _recordNotifiesAfterDispose();
      final statuses = StreamController<String>.broadcast();
      await tester.pumpWidget(
        _screen(create: () => _Feed(statuses: statuses.stream)),
      );

      // Act
      await tester.pumpWidget(const SizedBox());
      statuses
        ..add('late')
        ..addError('late error');
      await tester.pump(Duration.zero);

      // Assert
      expect(statuses.hasListener, isFalse);
      expect(sites, isEmpty);
      expect(tester.takeException(), isNull);
      await statuses.close();
    },
  );

  testWidgets(
    'a timer that fires after the screen closed is ignored and named',
    (tester) async {
      // Arrange
      final sites = _recordNotifiesAfterDispose();
      late _Feed feed;
      await tester.pumpWidget(
        _screen(
          create: () =>
              feed = _Feed(statuses: const Stream<String>.empty())
                ..startPolling(),
        ),
      );

      // Act
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 2));

      // Assert
      expect(tester.takeException(), isNull);
      expect(feed.disposed, isTrue);
      expect(sites.single, contains('_Feed.startPolling'));
    },
  );

  testWidgets(
    'two loads completing in reverse order show the stale answer last',
    (tester) async {
      // Arrange
      late _Feed feed;
      final slow = Completer<String>();
      final fast = Completer<String>();
      await tester.pumpWidget(
        _screen(
          create: () => feed = _Feed(statuses: const Stream<String>.empty()),
        ),
      );
      final slowLoad = feed.load(slow.future);
      final fastLoad = feed.load(fast.future);

      // Act
      fast.complete('fast');
      await fastLoad;
      await tester.pump();
      slow.complete('slow');
      await slowLoad;
      await tester.pump();

      // Assert
      expect(
        find.text('slow null'),
        findsOneWidget,
        reason:
            'provider does not cancel a stale request: the notifier must '
            'ignore it itself',
      );
    },
  );

  testWidgets(
    'a load completing after the screen closed is ignored and named',
    (tester) async {
      // Arrange
      final sites = _recordNotifiesAfterDispose();
      late _Feed feed;
      final request = Completer<String>();
      await tester.pumpWidget(
        _screen(
          create: () => feed = _Feed(statuses: const Stream<String>.empty()),
        ),
      );
      final loading = feed.load(request.future);

      // Act
      await tester.pumpWidget(const SizedBox());
      request.complete('too late');
      await loading;

      // Assert
      expect(tester.takeException(), isNull);
      expect(feed.state.status, 'too late');
      expect(sites.single, contains('_Feed.load'));
    },
  );
}
