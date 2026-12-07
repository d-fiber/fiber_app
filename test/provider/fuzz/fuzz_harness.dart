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

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fuzz_generation.dart';
import 'fuzz_model.dart';
import 'fuzz_ops.dart';
import 'fuzz_world.dart';

/// A check of the oracle that failed, in a [category] such as `listeners`.
final class FuzzFailure implements Exception {
  final String category;
  final String message;

  FuzzFailure({required this.category, required this.message});

  @override
  String toString() => '[$category] $message';
}

/// Runs a sequence of ops against the differential oracle.
///
/// Every watch is mounted next to a reference that rebuilds on every notify,
/// with the same builder and select and no equality check. After each pump:
///
/// - the watch renders exactly what the reference renders;
/// - once no frame is pending, both render `builder(select(state))` computed
///   from the current state, unless the state was mutated without a notify
///   since;
/// - no unexpected exception was reported;
/// - each notifier has exactly the listeners of the mounted widgets: one per
///   reference, plus one shared by all the `ProviderBuilder`s and
///   `ProviderStateNotifier`s on it, its dispatcher;
/// - a watch hidden by `TickerMode` (`Visibility(maintainState)`, ticker mode
///   off, side 1 while the ticker mode of the world is off) may show a stale
///   value, but shows the current one as soon as it is visible again;
/// - next to each watch, a `ProviderPaint` (same select, isolated by a
///   `RepaintBoundary`, with a painter closure that stays identical across
///   rebuilds) and a `ProviderOpacity` (opacity derived from the same value)
///   follow the same notifier: the value last painted, and the opacity of the
///   layer, are checked like the text of the watch.
final class Runner {
  final WidgetTester tester;
  final Stats stats;
  final World world;

  Runner({required this.tester, required this.stats}) : world = World(stats);

  /// Wraps a callback run later (timer, microtask) so that an exception is
  /// recorded instead of escaping to the zone.
  void Function() guard(void Function() body) => () {
    try {
      body();
    } catch (e, s) {
      world.errors.add('$e\n$s');
    }
  };

  void checkErrors() {
    final e = tester.takeException();
    if (e != null && e is! SelectBoom) {
      world.errors.add('takeException: $e');
    }
    if (world.errors.isNotEmpty) {
      throw FuzzFailure(category: 'exception', message: world.errors.first);
    }
  }

  Future<void> pumpAndCheck(Duration duration) async {
    await tester.pump(duration);
    stats.pumps++;
    check(!tester.binding.hasScheduledFrame);
  }

  String _rendered(String name) => world.probes[name]?.text ?? absent;

  /// The only child element of [key]'s element, if any.
  Element? _childOf(GlobalKey key) {
    final context = key.currentContext;
    if (context == null) return null;
    Element? child;
    context.visitChildElements((e) => child = e);
    return child;
  }

  /// What the ProviderPaint of [slot] painted last ([absent] if it shows an
  /// error).
  String _paintedValue(Slot slot) {
    final child = _childOf(slot.pKey);
    if (child == null || child.widget is! CustomPaint) return absent;
    return world.painted[slot.id] ?? absent;
  }

  /// The opacity of the layer of the ProviderOpacity of [slot], or null.
  double? _opacityValue(Slot slot) {
    final child = _childOf(slot.oKey);
    if (child == null || child.widget is! FadeTransition) return null;
    final render = child.findRenderObject();
    return render is RenderAnimatedOpacity ? render.opacity.value : null;
  }

  void check(bool settled) {
    checkErrors();
    stats.checks++;
    // One listener per reference, plus the dispatcher: a single listener
    // shared by the ProviderBuilders on a notifier. A Provider alone (the
    // Host's Provider) adds none.
    final expectedListeners = <FuzzNotifier, int>{};
    final dispatched = <FuzzNotifier>{};
    for (final slot in world.slots) {
      final n = world.ns[slot.notifier];
      if (n == null) continue;
      final spec = catalog[slot.watch];
      final w = _rendered('w${slot.id}');
      final r = _rendered('r${slot.id}');
      final where =
          'slot ${slot.id} (${spec.name}, n${slot.notifier}, '
          '${hideModes[slot.hide]}, side ${slot.side}, ${slot.describe()}, '
          'mounted ${slot.mounted})';
      if (!slot.present) {
        if (w != absent || r != absent) {
          throw FuzzFailure(
            category: 'not-removed',
            message: '$where: watch "$w", reference "$r", expected nothing',
          );
        }
        continue;
      }
      expectedListeners[n] = (expectedListeners[n] ?? 0) + 1;
      dispatched.add(n);
      if (slot.hidden(world)) {
        // Deferred until visible again (checked then).
        continue;
      }
      // A state mutated without a notify is seen by whatever rebuilds: the
      // reference may rebuild (after an earlier notify) when the watch skips.
      final silent = world.mutatedSilently.contains(n);
      final transient = world.notifiedDuringBuild || world.silentSinceSettle;
      if (w != r && !silent && (settled || !transient)) {
        throw FuzzFailure(
          category: 'watch!=reference ${spec.name}',
          message: '$where: watch renders "$w", reference renders "$r"',
        );
      }
      // The opacity may show a value from the middle of a burst of notifies,
      // so it is compared only once the frames settle.
      final paintedValue = slot.painted ? _paintedValue(slot) : null;
      final opacity = _opacityValue(slot);
      if (!silent && (settled || !transient)) {
        if (settled) {
          stats.opacityChecks++;
          final fromReference = r == absent ? null : opacityFor(r);
          if (opacity != fromReference) {
            throw FuzzFailure(
              category: 'opacity!=reference ${spec.name}',
              message:
                  '$where: opacity $opacity, reference "$r" gives $fromReference',
            );
          }
        }
        if (paintedValue != null) {
          stats.paintChecks++;
          if (paintedValue != r) {
            throw FuzzFailure(
              category: 'paint!=reference ${spec.name}',
              message:
                  '$where: painted "$paintedValue", reference renders "$r"',
            );
          }
        }
      }
      if (settled && !silent) {
        stats.settledChecks++;
        String expected;
        try {
          expected = spec.render(spec.select(n.state));
        } on SelectBoom {
          expected = absent;
        }
        if (w != expected) {
          throw FuzzFailure(
            category: 'stale ${spec.name}',
            message: '$where: renders "$w", state gives "$expected"',
          );
        }
        if (paintedValue != null && paintedValue != expected) {
          throw FuzzFailure(
            category: 'stale paint ${spec.name}',
            message: '$where: painted "$paintedValue", state gives "$expected"',
          );
        }
        final expectedOpacity = expected == absent
            ? null
            : opacityFor(expected);
        if (opacity != expectedOpacity) {
          throw FuzzFailure(
            category: 'stale opacity ${spec.name}',
            message: '$where: opacity $opacity, state gives $expectedOpacity',
          );
        }
      }
    }
    if (settled) {
      world
        ..notifiedDuringBuild = false
        ..silentSinceSettle = world.mutatedSilently.isNotEmpty;
      final all = {...world.ns.nonNulls, ...world.retired};
      for (final n in all) {
        final expected =
            (expectedListeners[n] ?? 0) + (dispatched.contains(n) ? 1 : 0);
        if (n.listenerCount != expected || n.listened != (expected > 0)) {
          throw FuzzFailure(
            category: 'listeners',
            message:
                'notifier #${n.tag}: ${n.listenerCount} listeners '
                '(hasListeners ${n.listened}), expected $expected',
          );
        }
      }
    }
  }

  /// Runs [ops] from a fresh tree. Returns the failure, or null.
  Future<FuzzFailure?> run(List<Op> ops) async {
    final previousOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exception is! SelectBoom) {
        world.errors.add('${details.exception}\n${details.stack}');
      }
    };
    FuzzFailure? failure;
    try {
      await _runOps(ops);
      await _settle();
      check(true);
      await _checkUnmount();
    } on FuzzFailure catch (f) {
      failure = f;
    } catch (e, s) {
      failure = FuzzFailure(category: 'exception', message: '$e\n$s');
    } finally {
      stats.counting = false;
      FlutterError.onError = previousOnError;
      tester.takeException();
      await _tearDownWorld();
    }
    return failure;
  }

  Future<void> _runOps(List<Op> ops) async {
    world.ns[0] = world.newNotifier();
    world.ns[1] = world.newNotifier();
    await tester.pumpWidget(Host(world: world));
    for (final op in ops) {
      stats.ops++;
      await op.run(this);
    }
  }

  /// Fires the pending timers, then lets the frames settle.
  Future<void> _settle() async {
    await tester.pump(const Duration(milliseconds: 100));
    for (var i = 0; i < 10 && tester.binding.hasScheduledFrame; i++) {
      await tester.pump();
    }
  }

  /// Unmounts the tree: no listener may remain, the notifier created by the
  /// `Provider` is disposed, and a late notify after dispose is ignored.
  Future<void> _checkUnmount() async {
    final owned = world.ns[2];
    await tester.pumpWidget(const SizedBox());
    checkErrors();
    for (final n in {...world.ns.nonNulls, ...world.retired}) {
      if (n.listened || n.listenerCount != 0) {
        throw FuzzFailure(
          category: 'listeners',
          message:
              'notifier #${n.tag} still has ${n.listenerCount} listeners '
              'after unmount',
        );
      }
    }
    if (owned != null && !owned.disposed) {
      throw FuzzFailure(
        category: 'dispose',
        message: 'Provider notifier not disposed',
      );
    }
    owned?.notify();
  }

  /// Leaves nothing behind for the next sequence.
  Future<void> _tearDownWorld() async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    for (final n in {...world.ns.nonNulls, ...world.retired}) {
      if (!n.disposed) {
        n.dispose();
      }
    }
    await world.bus.close();
    await tester.pump();
    tester.takeException();
  }
}

/// Runs one sequence; on failure, shrinks it and returns a report.
Future<String?> runSeed({
  required WidgetTester tester,
  required Stats stats,
  required int seed,
  int minOps = 20,
  int maxOps = 100,
  bool precision = false,
}) async {
  final ops = generateOps(
    seed: seed,
    minOps: minOps,
    maxOps: maxOps,
    precision: precision,
  );
  stats.sequences++;
  final failure = await Runner(tester: tester, stats: stats).run(ops);
  if (failure == null) return null;
  final shrunk = await shrink(
    tester: tester,
    ops: ops,
    category: failure.category,
  );
  final last = await Runner(tester: tester, stats: Stats()).run(shrunk);
  return 'FUZZ FAILURE seed=$seed (${ops.length} ops): $failure\n'
      'Shrunk to ${shrunk.length} ops (${last ?? 'no longer fails?'}):\n'
      '${[for (var i = 0; i < shrunk.length; i++) '  $i: ${shrunk[i]}'].join('\n')}\n'
      'Re-run: flutter test test/fuzz/state_watch_fuzz_test.dart '
      '--dart-define=FUZZ_SEED=$seed';
}

/// Greedy delta debugging: removes chunks of ops while the run still fails
/// with the same category.
Future<List<Op>> shrink({
  required WidgetTester tester,
  required List<Op> ops,
  required String category,
}) async {
  var current = ops;
  Future<bool> fails(List<Op> candidate) async {
    final f = await Runner(tester: tester, stats: Stats()).run(candidate);
    return f != null && f.category == category;
  }

  var chunk = current.length ~/ 2;
  while (chunk >= 1) {
    var removed = false;
    for (var start = 0; start + chunk <= current.length;) {
      final candidate = [
        ...current.sublist(0, start),
        ...current.sublist(start + chunk),
      ];
      if (await fails(candidate)) {
        current = candidate;
        removed = true;
      } else {
        start += chunk;
      }
    }
    if (!removed) {
      chunk ~/= 2;
    }
  }
  return current;
}
