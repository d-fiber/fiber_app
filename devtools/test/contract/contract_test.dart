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

/// The contract between the extension and the runtime: this test runs the
/// real provider runtime (a path dev dependency), captures what it sends
/// through its service extensions and `postEvent`, and checks that the
/// parsers of the extension understand it.
///
/// It also writes `assets/recorded/session.json`, the session replayed by the
/// other tests and by the demo mode, when the file is missing or when
/// `UPDATE_RECORDED=1`:
///
/// ```sh
/// UPDATE_RECORDED=1 flutter test test/contract/contract_test.dart
/// ```
library;

import 'dart:convert';
import 'dart:io';

import 'package:fiber_app/fiber_app.dart';
// ignore: implementation_imports
import 'package:fiber_app/src/provider/debug/provider_debug.dart'
    show
        debugExplainRebuildsExtension,
        debugProviderPostEvent,
        debugRebuildOverlayExtension;
import 'package:fiber_provider_devtools/src/model/events/provider_event.dart';
import 'package:fiber_provider_devtools/src/model/events/rebuild_time_source.dart';
import 'package:fiber_provider_devtools/src/model/overlay/overlay_badge_kind.dart';
import 'package:fiber_provider_devtools/src/model/overlay/overlay_status.dart';
import 'package:fiber_provider_devtools/src/model/reasons/rebuild_reason_kind.dart';
import 'package:fiber_provider_devtools/src/model/stats/efficacy.dart';
import 'package:fiber_provider_devtools/src/model/stats/stats_snapshot.dart';
import 'package:fiber_provider_devtools/src/protocol/json/extension_result.dart';
import 'package:fiber_provider_devtools/src/protocol/provider_event_kind.dart';
import 'package:fiber_provider_devtools/src/protocol/provider_extension.dart';
import 'package:fiber_provider_devtools/src/protocol/provider_protocol.dart';
import 'package:fiber_provider_devtools/src/service/offline/recorded_event.dart';
import 'package:fiber_provider_devtools/src/service/offline/recorded_session.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// The time between two steps of the recorded session.
const stepDuration = Duration(milliseconds: 400);

final class CartState {
  List<bool> selected = [false, false, false];
  String title = 'cart';
}

final class CartVM extends ProviderNotifier<CartState> {
  CartVM() : super(CartState());

  void toggle(int i) {
    state.selected[i] = !state.selected[i];
    notifyListeners();
  }

  void rename(String title) {
    state.title = title;
    notifyListeners();
  }
}

/// The size of a cart, without `==`: a new instance is never equal to the
/// previous one, although it prints the same.
final class CartSize {
  /// The number of items of the cart.
  final int count;

  /// Creates the size of a cart of [count] items.
  CartSize(this.count);

  @override
  String toString() => 'CartSize($count)';
}

final class CounterVM extends ChangeNotifier {
  int value = 0;

  void increment() {
    value++;
    notifyListeners();
  }
}

Widget _app({required CartVM cart, required CounterVM counter}) {
  return MaterialApp(
    home: Provider<CartVM>.value(
      value: cart,
      builder: (context, provider, child) => Provider<CounterVM>.value(
        value: counter,
        builder: (context, provider, child) => Column(
          children: [
            ProviderBuilder<CartVM>(
              debugLabel: 'cart',
              select: (p) => p.state.selected,
              builder: (p) => Text('${p.state.selected}'),
            ),
            ProviderBuilder<CartVM>(
              debugLabel: 'title',
              select: (p) => p.state.title,
              builder: (p) => Text(p.state.title),
            ),
            ProviderBuilder<CartVM>(
              debugLabel: 'everything',
              builder: (p) => Text('${p.state.selected} ${p.state.title}'),
            ),
            ProviderBuilder<CartVM>(
              debugLabel: 'fresh',
              select: (p) => CartSize(p.state.selected.length),
              builder: (p) => Text(p.state.title),
            ),
            ProviderBuilder<CounterVM>(
              debugLabel: 'tens',
              select: (c) => c.value ~/ 10,
              builder: (c) => Text('${c.value ~/ 10}'),
            ),
          ],
        ),
      ),
    ),
  );
}

Map<String, Object?> _json(Object? value) =>
    decodeExtensionResult(jsonEncode(value));

/// The file of the `package:` [uri], found in the package config of this
/// package, as the VM of the app finds it.
File _resolvePackageUri(Uri uri) {
  final config = File('.dart_tool/package_config.json');
  final packages =
      (jsonDecode(config.readAsStringSync())
              as Map<String, Object?>)['packages']
          as List<Object?>;
  final name = uri.pathSegments.first;
  final package = packages.cast<Map<String, Object?>>().singleWhere(
    (entry) => entry['name'] == name,
  );
  final root = config.absolute.uri.resolve('${package['rootUri']}/');
  final lib = root.resolve('${package['packageUri']}');
  return File.fromUri(lib.resolve(uri.pathSegments.skip(1).join('/')));
}

void _writeSessionIfAsked({
  required File file,
  required Map<String, Object?> stats,
  required Map<String, Object?> overlay,
  required List<RecordedEvent> events,
}) {
  if (file.existsSync() && Platform.environment['UPDATE_RECORDED'] != '1') {
    return;
  }
  file.writeAsStringSync(
    const JsonEncoder.withIndent('  ').convert({
      'stats': stats,
      'overlay': overlay,
      'events': [
        for (final e in events)
          {'kind': e.kind, 'offsetMs': e.offset.inMilliseconds, 'data': e.data},
      ],
    }),
  );
}

void main() {
  late List<RecordedEvent> events;
  var clock = Duration.zero;

  setUp(() {
    events = [];
    clock = Duration.zero;
    ProviderDebug.reset();
    ProviderDebug.enable();
    final previous = debugProviderPostEvent;
    debugProviderPostEvent = (kind, data) =>
        events.add(RecordedEvent(kind: kind, data: _json(data), offset: clock));
    addTearDown(() {
      debugProviderPostEvent = previous;
      ProviderDebug.showRebuildOverlay = false;
      ProviderDebug.disable();
      ProviderDebug.reset();
    });
  });

  test('RebuildReasonKind mirrors RebuildReason (names and colors)', () {
    // Assert
    for (final reason in RebuildReason.values) {
      final kind = RebuildReasonKind.parse(reason.name);
      expect(kind, isNot(RebuildReasonKind.unknown), reason: reason.name);
      expect(kind.color, reason.color, reason: reason.name);
      expect(kind.description, reason.description, reason: reason.name);
    }
    expect(
      RebuildReasonKind.values.length,
      RebuildReason.values.length + 1,
      reason: 'a reason was removed from the runtime',
    );
  });

  test('protocol names match ProviderDebug', () {
    // Assert
    expect(ProviderExtension.stats.method, ProviderDebug.statsExtension);
    expect(ProviderExtension.reset.method, ProviderDebug.resetExtension);
    expect(
      ProviderExtension.setEnabled.method,
      ProviderDebug.setEnabledExtension,
    );
    expect(ProviderExtension.overlay.method, ProviderDebug.overlayExtension);
    expect(
      ProviderExtension.explainRebuilds.method,
      ProviderDebug.explainRebuildsExtension,
    );
    expect(
      ProviderExtension.warnOnUselessNotify.method,
      ProviderDebug.warnOnUselessNotifyExtension,
    );
    expect(ProviderEventKind.rebuild.wireName, ProviderDebug.rebuildEvent);
    expect(
      ProviderEventKind.uselessNotify.wireName,
      ProviderDebug.uselessNotifyEvent,
    );
  });

  test('the debug library is the one that declares ProviderDebug', () {
    // Arrange
    final uri = Uri.parse(ProviderProtocol.debugLibrary);

    // Act
    final file = _resolvePackageUri(uri);

    // Assert
    expect(file.existsSync(), isTrue, reason: '$uri leads to no file');
    expect(file.readAsStringSync(), contains('final class ProviderDebug '));
  });

  testWidgets('parses the JSON really produced by the runtime', (tester) async {
    // Arrange
    final cart = CartVM();
    final counter = CounterVM();
    await tester.pumpWidget(_app(cart: cart, counter: counter));
    Future<void> step(void Function() action) async {
      clock += stepDuration;
      action();
      await tester.pump();
    }

    await step(() => cart.toggle(1));
    await step(() => cart.rename('groceries'));
    for (var i = 0; i < 12; i++) {
      await step(counter.increment);
    }
    await step(() => cart.toggle(1));
    ProviderDebug.showRebuildOverlay = true;
    await tester.pump();

    // Act
    final overlayJson = _json(debugRebuildOverlayExtension(const {}));
    final statsJson = _json(ProviderDebug.toJson());
    final stats = StatsSnapshot.fromJson(statsJson);
    final parsed = [for (final e in events) e.toEvent(DateTime(2026))];
    final overlay = OverlayStatus.fromJson(overlayJson);

    // Assert
    expect(stats.isTracking, isTrue);
    expect(stats.consumers.map((c) => c.label), [
      'cart',
      'title',
      'everything',
      'fresh',
      'tens',
    ]);
    final cartStats = stats.consumers.firstWhere((c) => c.label == 'cart');
    expect(cartStats.hasSelect, isTrue);
    expect(cartStats.builds, 3);
    expect(cartStats.rebuildReasons, {'firstBuild': 1, 'selectChanged': 2});
    expect(cartStats.lastRebuild?.reason, RebuildReasonKind.selectChanged);
    expect(cartStats.lastRebuild?.changes, ['select[1] true → false']);
    final everything = stats.consumers.firstWhere(
      (c) => c.label == 'everything',
    );
    expect(everything.hasSelect, isFalse);
    expect(everything.rebuildReasons['noSelect'], 3);
    final fresh = stats.consumers.firstWhere((c) => c.label == 'fresh');
    expect(fresh.hints, isNotEmpty);
    expect(fresh.efficacy, Efficacy.warning);
    final tens = stats.consumers.firstWhere((c) => c.label == 'tens');
    expect(tens.skippedNotifies, 11);
    expect(tens.filterRate, closeTo(11 / 12, 1e-9));
    expect(tens.efficacy, Efficacy.good);
    expect(stats.hints, contains(startsWith('fresh: ')));
    final counterStats = stats.notifiers.firstWhere(
      (n) => n.type == 'CounterVM',
    );
    expect(counterStats.notifies, 12);
    expect(counterStats.uselessNotifies, 11);
    expect(
      counterStats.uselessSites.single.origin,
      startsWith('CounterVM.increment'),
    );
    expect(counterStats.uselessSites.single.count, 11);
    expect(tens.notifierId, counterStats.id);
    expect(stats.consumersOf(counterStats.id).map((c) => c.label), ['tens']);

    expect(parsed, everyElement(isNotNull));
    final rebuilds = parsed.whereType<RebuildEvent>().toList();
    final useless = parsed.whereType<UselessNotifyEvent>().toList();
    expect(
      rebuilds.where((e) => e.reason == RebuildReasonKind.firstBuild),
      hasLength(5),
    );
    final toggle = rebuilds.firstWhere(
      (e) => e.label == 'cart' && e.reason == RebuildReasonKind.selectChanged,
    );
    expect(toggle.changes, ['select[1] false → true']);
    expect(toggle.origin, startsWith('CartVM.toggle'));
    expect(toggle.message, contains('after CartVM.toggle'));
    expect(toggle.consumerId, cartStats.id);
    expect(toggle.timestamp, DateTime(2026).add(stepDuration));
    expect(
      toggle.notifierId,
      stats.notifier(cartStats.notifierId)?.id,
      reason: 'the runtime sends notifierId in the event',
    );
    expect(
      toggle.timeSource,
      RebuildTimeSource.build,
      reason: 'the runtime sends the build timestamp in the event',
    );
    final tensEvent = rebuilds.lastWhere((e) => e.label == 'tens');
    expect(tensEvent.notifierId, counterStats.id);
    final raw = events.firstWhere(
      (e) => e.kind == ProviderEventKind.rebuild.wireName,
    );
    expect(raw.data['timestamp'], isA<int>());
    expect(raw.data['notifierId'], isA<int>());
    expect(
      ProviderEvent.fromExtensionEvent(
        kind: raw.kind,
        data: raw.data,
        timestamp: DateTime.fromMillisecondsSinceEpoch(0),
      ),
      isA<RebuildEvent>().having(
        (e) => e.timestamp.microsecondsSinceEpoch,
        'timestamp in microseconds',
        raw.data['timestamp'],
      ),
      reason: 'a live event is dated by the build, not the VM event',
    );
    expect(useless, hasLength(11));
    expect(useless.last.notifierId, counterStats.id);
    expect(useless.last.notifierType, 'CounterVM');
    expect(useless.last.count, 11);
    expect(useless.last.origin, startsWith('CounterVM.increment'));
    expect(
      rebuilds.map((e) => e.reason),
      everyElement(isNot(RebuildReasonKind.unknown)),
    );

    expect(overlay.isShown, isTrue);
    final badge = overlay.entries.firstWhere((e) => e.label == 'cart');
    expect(badge.kind, OverlayBadgeKind.builder);
    expect(badge.count, 3);
    expect(badge.lastReason, RebuildReasonKind.selectChanged);
    expect(badge.color, RebuildReasonKind.selectChanged.color);

    // Act
    final explainOn = _json(debugExplainRebuildsExtension({'enabled': 'true'}));

    // Assert
    expect(explainOn['enabled'], isTrue);
    expect(explainOn['explainFirstBuilds'], isFalse);
    expect(explainOn['tracking'], isTrue);

    // Act
    final explainOff = _json(
      debugExplainRebuildsExtension({'enabled': 'false'}),
    );

    // Assert
    expect(explainOff['enabled'], isFalse);

    // Act
    final file = File('assets/recorded/session.json');
    _writeSessionIfAsked(
      file: file,
      stats: statsJson,
      overlay: overlayJson,
      events: events,
    );
    final session = RecordedSession.decode(file.readAsStringSync());

    // Assert
    expect(session.stats.consumers, hasLength(5));
  });
}
