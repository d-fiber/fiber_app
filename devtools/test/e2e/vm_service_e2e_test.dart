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

// The end-to-end test of VmProviderService against a real VM service:
// the test process opens its own VM service (dart:developer), connects to it
// with package:vm_service, wraps it in a DevTools ServiceManager, and talks
// to the real provider runtime running in the same isolate.
//
// It is skipped when the VM service cannot be started, which is the case
// without `flutter test --enable-vmservice`.
import 'dart:async';
import 'dart:developer' as developer;

import 'package:devtools_app_shared/service.dart';
import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_provider_devtools/src/model/events/provider_event.dart';
import 'package:fiber_provider_devtools/src/model/events/rebuild_time_source.dart';
import 'package:fiber_provider_devtools/src/model/reasons/rebuild_reason_kind.dart';
import 'package:fiber_provider_devtools/src/service/vm/vm_provider_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vm_service/vm_service.dart';
import 'package:vm_service/vm_service_io.dart';

/// How long a request over the real VM service may take before the test
/// fails, instead of hanging.
const requestTimeout = Duration(seconds: 15);

final class CounterVM extends ChangeNotifier {
  int value = 0;

  void increment() {
    value++;
    notifyListeners();
  }
}

/// Registers the `ext.provider.*` handlers in the real zone.
///
/// Registered from inside `testWidgets` (at the first `ProviderBuilder`
/// build), the async handlers would complete in the fake-async zone and
/// never answer.
void registerHandlersOutsideFakeAsync() {
  ProviderDebug.enable();
  ProviderDebug.disable();
}

/// A connection to the VM service of this process: the client and the
/// DevTools service manager opened on it.
final class OwnVmService {
  /// The VM service client.
  final VmService vm;

  /// The DevTools service manager opened on [vm].
  final ServiceManager<VmService> manager;

  /// Creates the connection of [manager] through [vm].
  const OwnVmService({required this.vm, required this.manager});
}

/// A DevTools service manager connected to the VM service of this process,
/// or `null` when the VM service cannot be started.
///
/// It must run with real async, outside the fake-async zone of
/// `testWidgets`: `ServiceManager.vmServiceOpened` hangs inside `runAsync`.
Future<OwnVmService?> connectToOwnVmService() async {
  final info = await developer.Service.controlWebServer(enable: true);
  final uri = info.serverWebSocketUri;
  if (uri == null) return null;
  final vm = await vmServiceConnectUri(uri.toString());
  final manager = ServiceManager<VmService>();
  await manager.vmServiceOpened(vm, onClosed: Completer<void>().future);
  return OwnVmService(vm: vm, manager: manager);
}

/// The result of [request], run with real async since the VM service is real
/// I/O, failing after [requestTimeout] with a [TimeoutException] named
/// [what].
Future<T?> runReal<T>({
  required WidgetTester tester,
  required String what,
  required Future<T> Function() request,
}) => tester.runAsync(
  () => request().timeout(
    requestTimeout,
    onTimeout: () => throw TimeoutException(what),
  ),
);

/// Waits, a second at most, until [events] holds [count] useless notifies:
/// they arrive through the `Extension` stream of the VM, after the frames.
Future<void> waitForUselessNotifies({
  required List<ProviderEvent> events,
  required int count,
}) async {
  for (
    var i = 0;
    i < 50 && events.whereType<UselessNotifyEvent>().length < count;
    i++
  ) {
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

void main() {
  VmService? vm;
  ServiceManager<VmService>? manager;

  setUpAll(() async {
    registerHandlersOutsideFakeAsync();
    final connection = await connectToOwnVmService();
    if (connection != null) {
      vm = connection.vm;
      manager = connection.manager;
    }
  });

  tearDownAll(() async => vm?.dispose());

  testWidgets('stats, events and controls over a real VM service', (
    tester,
  ) async {
    // Arrange
    final connectedManager = manager;
    if (connectedManager == null) {
      markTestSkipped(
        'No VM service: run with `flutter test --enable-vmservice test/e2e`.',
      );
      return;
    }
    final service = VmProviderService(connectedManager);
    addTearDown(() {
      service.dispose();
      ProviderDebug.showRebuildOverlay = false;
      ProviderDebug.disable();
      ProviderDebug.reset();
    });
    final events = <ProviderEvent>[];
    final subscription = service.events.listen(events.add);
    addTearDown(subscription.cancel);
    expect(service.connected.value, isTrue);

    // Act
    final enabled = await runReal(
      tester: tester,
      what: 'setEnabled',
      request: () => service.setTracking(true),
    );

    // Assert
    expect(enabled, isTrue);
    expect(ProviderDebug.enabled, isTrue);

    // Act
    final counter = CounterVM();
    await tester.pumpWidget(
      MaterialApp(
        home: Provider<CounterVM>.value(
          value: counter,
          builder: (context, provider, child) => ProviderBuilder<CounterVM>(
            debugLabel: 'tens',
            select: (c) => c.value ~/ 10,
            builder: (c) => Text('${c.value ~/ 10}'),
          ),
        ),
      ),
    );
    for (var i = 0; i < 10; i++) {
      counter.increment();
      await tester.pump();
    }
    final stats = await runReal(
      tester: tester,
      what: 'stats',
      request: service.fetchStats,
    );
    await runReal(
      tester: tester,
      what: 'events',
      request: () => waitForUselessNotifies(events: events, count: 9),
    );

    // Assert
    expect(stats?.isTracking, isTrue);
    final tens = stats?.consumers.singleWhere((c) => c.label == 'tens');
    expect(tens?.skippedNotifies, 9);
    expect(stats?.notifiers.single.uselessNotifies, 9);
    expect(events.whereType<UselessNotifyEvent>(), hasLength(9));
    final rebuild = events.whereType<RebuildEvent>().last;
    expect(rebuild.label, 'tens');
    expect(rebuild.reason, RebuildReasonKind.selectChanged);
    expect(rebuild.origin, startsWith('CounterVM.increment'));
    expect(rebuild.notifierId, stats?.notifiers.single.id);
    expect(rebuild.timeSource, RebuildTimeSource.build);

    // Act
    final overlay = await runReal(
      tester: tester,
      what: 'overlay',
      request: () => service.setOverlay(true),
    );

    // Assert
    expect(overlay?.isShown, isTrue);
    expect(ProviderDebug.showRebuildOverlay, isTrue);

    // Act
    final explainOn = await runReal(
      tester: tester,
      what: 'explain',
      request: () => service.setExplainRebuilds(true),
    );

    // Assert
    expect(
      explainOn,
      isTrue,
      reason: 'answered by ext.provider.explainRebuilds, no evaluation',
    );
    expect(ProviderDebug.explainRebuilds, isTrue);
    expect(
      await runReal(
        tester: tester,
        what: 'explain',
        request: service.fetchExplainRebuilds,
      ),
      isTrue,
    );

    // Act
    final explainOff = await runReal(
      tester: tester,
      what: 'explain',
      request: () => service.setExplainRebuilds(false),
    );

    // Assert
    expect(explainOff, isFalse);
    expect(ProviderDebug.explainRebuilds, isFalse);

    // Act
    await runReal(tester: tester, what: 'reset', request: service.resetStats);
    final afterReset = await runReal(
      tester: tester,
      what: 'stats',
      request: service.fetchStats,
    );

    // Assert
    expect(afterReset?.consumers.every((c) => c.builds == 0), isTrue);
  });
}
