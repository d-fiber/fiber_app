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

import 'package:flutter_test/flutter_test.dart';

import 'fuzz_harness.dart';
import 'fuzz_model.dart';
import 'fuzz_ops.dart';
import 'fuzz_world.dart';

/// Restricts the generated watches, such as
/// `--dart-define=FUZZ_WATCHES=set,map`.
// ignore: do_not_use_environment
const _watchFilter = String.fromEnvironment('FUZZ_WATCHES');

final List<int> _watches = [
  for (var i = 0; i < catalog.length; i++)
    if (_watchFilter.isEmpty ||
        _watchFilter.split(',').contains(catalog[i].name))
      i,
];

/// Starts the per-watch counters of [Stats] (precision run).
final class StartCountingOp extends Op {
  const StartCountingOp();

  @override
  Future<void> run(Runner r) async => r.stats.counting = true;

  @override
  String toString() => 'StartCounting';
}

/// [precision]: after the initial slots, only notifies (sync and deferred,
/// never during a build) and pumps, so that every rebuild of a watch is
/// caused by a notify.
List<Op> generateOps({
  required int seed,
  int minOps = 20,
  int maxOps = 100,
  bool precision = false,
}) {
  final rng = Rng(seed);
  // Each sequence focuses on a few watches: most slots use them and most
  // mutations change what they read.
  final focus = [
    for (var i = 1 + rng.next(3); i > 0; i--)
      _watches[rng.next(_watches.length)],
  ];
  final focusKinds = [for (final w in focus) ...catalog[w].kinds];
  int watch() => rng.chance(0.75)
      ? focus[rng.next(focus.length)]
      : _watches[rng.next(_watches.length)];
  int mutationKind() => rng.chance(0.75)
      ? focusKinds[rng.next(focusKinds.length)]
      : rng.next(mutationKinds);
  final count = minOps + rng.next(maxOps - minOps + 1);
  final ops = <Op>[];
  int notifier() => rng.next(10) < 8 ? rng.next(2) : 2;
  // A few slots first.
  final initial = 2 + rng.next(5);
  for (var i = 0; i < initial; i++) {
    ops.add(
      AddSlotOp(
        watch: watch(),
        notifier: notifier(),
        side: rng.next(2),
        hide: rng.chance(0.7) ? 0 : rng.next(hideModes.length),
        exposure: rng.next(exposures.length),
      ),
    );
  }
  ops.add(const PumpOp(0));
  if (precision) {
    ops.add(const StartCountingOp());
  }
  while (ops.length < count) {
    final roll = rng.next(100);
    final k = notifier();
    final kind = mutationKind();
    final a = rng.next(1000);
    final b = rng.next(1000);
    if (precision) {
      if (roll < 55) {
        ops.add(MutOp(k: k, kind: kind, a: a, b: b));
      } else if (roll < 60) {
        ops.add(MutOp(k: k, kind: 48, a: a, b: b));
      } else if (roll < 70) {
        ops.add(
          DeferredMutOp(
            how: Deferral.values[rng.next(3)], // microtask, timer, stream
            k: k,
            kind: kind,
            a: a,
            b: b,
            ms: rng.next(3) * 8,
          ),
        );
      } else {
        ops.add(PumpOp(const [0, 0, 1, 16][rng.next(4)]));
      }
      continue;
    }
    if (roll < 34) {
      ops.add(MutOp(k: k, kind: kind, a: a, b: b, notify: !rng.chance(0.04)));
    } else if (roll < 38) {
      ops.add(
        BurstOp(
          k: k,
          count: 2 + rng.next(40),
          kind: kind,
          a: a,
          b: b,
          how: rng.next(4),
        ),
      );
    } else if (roll < 41) {
      ops.add(MutOp(k: k, kind: 48, a: a, b: b)); // notify without change
    } else if (roll < 50) {
      ops.add(
        DeferredMutOp(
          how: Deferral.values[rng.next(Deferral.values.length)],
          k: k,
          kind: kind,
          a: a,
          b: b,
          ms: rng.next(3) * 8,
        ),
      );
    } else if (roll < 75) {
      ops.add(PumpOp(const [0, 0, 0, 1, 8, 16][rng.next(6)]));
    } else if (roll < 79) {
      ops.add(
        AddSlotOp(
          watch: watch(),
          notifier: k,
          side: rng.next(2),
          hide: rng.chance(0.6) ? 0 : rng.next(hideModes.length),
          exposure: rng.next(exposures.length),
        ),
      );
    } else if (roll < 93) {
      final what = rng.next(11);
      ops.add(
        SlotOp(
          what: what,
          index: rng.next(8),
          value: what == 2 ? watch() : rng.next(1000),
        ),
      );
    } else if (roll < 96) {
      ops.add(
        SwapNotifierOp(
          k: rng.next(2),
          seed: rng.next(1 << 30),
          mutations: rng.next(12),
        ),
      );
    } else {
      ops.add(WorldOp(what: rng.next(6), kind: kind, a: a, b: b));
    }
  }
  return ops;
}
