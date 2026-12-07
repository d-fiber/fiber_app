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

import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import 'fuzz_harness.dart';
import 'fuzz_model.dart';
import 'fuzz_world.dart';

abstract base class Op {
  const Op();

  Future<void> run(Runner r);

  @override
  String toString();
}

final class MutOp extends Op {
  final int k;
  final int kind;
  final int a;
  final int b;
  final bool notify;

  const MutOp({
    required this.k,
    required this.kind,
    required this.a,
    required this.b,
    this.notify = true,
  });

  @override
  Future<void> run(Runner r) async {
    final n = r.world.ns[k];
    if (n == null) return;
    mutate(st: n.state, kind: kind, a: a, b: b);
    if (notify) {
      n.notify();
    } else {
      r.world
        ..mutatedSilently.add(n)
        ..silentSinceSettle = true;
    }
  }

  @override
  String toString() =>
      'Mut(n$k, ${describeMutation(kind: kind, a: a, b: b)}${notify ? '' : ', NO notify'})';
}

/// Many notifies in a row on notifier [k]: alternately the mutation [kind]
/// and a notify that changes nothing, [count] notifies in all. [how]: 0 in
/// one synchronous burst, 1 each from its own microtask, 2 each from its own
/// zero-duration timer, 3 each from a stream event.
final class BurstOp extends Op {
  final int k;
  final int count;
  final int kind;
  final int a;
  final int b;
  final int how;

  const BurstOp({
    required this.k,
    required this.count,
    required this.kind,
    required this.a,
    required this.b,
    required this.how,
  });

  @override
  Future<void> run(Runner r) async {
    final world = r.world;
    for (var i = 0; i < count; i++) {
      void apply(FuzzState s) =>
          mutate(st: s, kind: i.isEven ? kind : 48, a: a + i * 7, b: b + i);
      switch (how) {
        case 0:
          world.mutateAndNotify(k: k, apply: apply);
        case 1:
          scheduleMicrotask(
            r.guard(() => world.mutateAndNotify(k: k, apply: apply)),
          );
        case 2:
          Timer(
            Duration.zero,
            r.guard(() => world.mutateAndNotify(k: k, apply: apply)),
          );
        default:
          final n = world.ns[k];
          if (n != null) {
            world.bus.add(BusEvent(target: n.tag, apply: apply));
          }
      }
    }
  }

  @override
  String toString() =>
      'Burst(n$k, x$count, '
      '${const ['sync', 'microtasks', 'timers', 'stream'][how]}, '
      '${describeMutation(kind: kind, a: a, b: b)})';
}

enum Deferral { microtask, timer, stream, postFrame, layout, build }

final class DeferredMutOp extends Op {
  final Deferral how;
  final int k;
  final int kind;
  final int a;
  final int b;
  final int ms;

  const DeferredMutOp({
    required this.how,
    required this.k,
    required this.kind,
    required this.a,
    required this.b,
    required this.ms,
  });

  @override
  Future<void> run(Runner r) async {
    final world = r.world;
    void apply(FuzzState s) => mutate(st: s, kind: kind, a: a, b: b);
    switch (how) {
      case Deferral.microtask:
        scheduleMicrotask(
          r.guard(() => world.mutateAndNotify(k: k, apply: apply)),
        );
      case Deferral.timer:
        Timer(
          Duration(milliseconds: ms),
          r.guard(() => world.mutateAndNotify(k: k, apply: apply)),
        );
      case Deferral.stream:
        final n = world.ns[k];
        if (n != null) {
          world.bus.add(BusEvent(target: n.tag, apply: apply));
        }
      case Deferral.postFrame:
        SchedulerBinding.instance.addPostFrameCallback(
          (_) => r.guard(() => world.mutateAndNotify(k: k, apply: apply))(),
        );
        SchedulerBinding.instance.scheduleFrame();
      case Deferral.layout:
        world
          ..layoutAction = apply
          ..layoutTarget = k
          ..rebuildHost?.call();
      case Deferral.build:
        world
          ..buildAction = apply
          ..buildTarget = k
          ..rebuildHost?.call();
    }
  }

  @override
  String toString() =>
      'Deferred(${how.name}${how == Deferral.timer ? ' ${ms}ms' : ''}, n$k, '
      '${describeMutation(kind: kind, a: a, b: b)})';
}

final class PumpOp extends Op {
  final int ms;

  const PumpOp(this.ms);

  @override
  Future<void> run(Runner r) => r.pumpAndCheck(Duration(milliseconds: ms));

  @override
  String toString() => 'Pump(${ms}ms)';
}

final class AddSlotOp extends Op {
  final int watch;
  final int notifier;
  final int side;
  final int hide;
  final int exposure;

  const AddSlotOp({
    required this.watch,
    required this.notifier,
    required this.side,
    required this.hide,
    this.exposure = 0,
  });

  @override
  Future<void> run(Runner r) async {
    final w = r.world;
    if (w.slots.length >= 8) return;
    w.slots.add(
      Slot(
        id: w.nextSlotId++,
        watch: watch,
        notifier: notifier,
        side: side,
        hide: hide,
        exposure: exposure,
      ),
    );
    w.invalidateSlots();
  }

  @override
  String toString() =>
      'AddSlot(${catalog[watch].name}, n$notifier, '
      'side $side, ${hideModes[hide]}, ${exposures[exposure]})';
}

/// Changes a slot. [what]: 0 remove, 1 toggle mounted, 2 select, 3 hide,
/// 4 side (GlobalKey reparenting), 5 notifier, 6 new closures only,
/// 7 exposure, 8 nesting, 9 select or no select, 10 updateWhenHidden.
final class SlotOp extends Op {
  final int what;
  final int index;
  final int value;

  const SlotOp({required this.what, required this.index, required this.value});

  @override
  Future<void> run(Runner r) async {
    final w = r.world;
    if (w.slots.isEmpty) return;
    final slot = w.slots[index % w.slots.length];
    if (what != 5) {
      slot.cachedWatch = null; // configured differently / new closures
    }
    switch (what) {
      case 0:
        w.slots.remove(slot);
      case 1:
        slot.mounted = !slot.mounted;
      case 2:
        slot.watch = value % catalog.length;
      case 3:
        slot.hide = value % hideModes.length;
      case 4:
        slot.side = 1 - slot.side;
      case 5:
        slot.notifier = value % 3;
      case 7:
        slot.exposure = value % exposures.length;
      case 8:
        slot.nest = value % nestModes.length;
      case 9:
        slot.noSelect = !slot.noSelect;
      case 10:
        slot.updateWhenHidden = !slot.updateWhenHidden;
    }
    w.invalidateSlots();
  }

  @override
  String toString() {
    const names = [
      'remove',
      'toggleMounted',
      'select',
      'hide',
      'reparent',
      'notifier',
      'newClosures',
      'exposure',
      'nest',
      'toggleSelect',
      'toggleUpdateWhenHidden',
    ];
    final detail = switch (what) {
      2 => ' -> ${catalog[value % catalog.length].name}',
      3 => ' -> ${hideModes[value % hideModes.length]}',
      5 => ' -> n${value % 3}',
      7 => ' -> ${exposures[value % exposures.length]}',
      8 => ' -> ${nestModes[value % nestModes.length]}',
      _ => '',
    };
    return 'Slot#$index.${names[what]}$detail';
  }
}

/// Replaces notifier [k] (0 or 1) by a new instance whose state went through
/// [mutations] mutations seeded by [seed]; the old one is retired.
final class SwapNotifierOp extends Op {
  final int k;
  final int seed;
  final int mutations;

  const SwapNotifierOp({
    required this.k,
    required this.seed,
    required this.mutations,
  });

  @override
  Future<void> run(Runner r) async {
    final w = r.world;
    final old = w.ns[k];
    final n = w.newNotifier();
    final rng = Rng(seed);
    for (var i = 0; i < mutations; i++) {
      mutate(
        st: n.state,
        kind: rng.next(mutationKinds),
        a: rng.next(1000),
        b: rng.next(1000),
      );
    }
    w.ns[k] = n;
    if (old != null) {
      w.retired.add(old);
      w.mutatedSilently.remove(old);
    }
    w.invalidateSlots();
  }

  @override
  String toString() => 'SwapNotifier(n$k, seed $seed, $mutations mutations)';
}

/// [what]: 0 dispose the retired notifiers, 1 mutate + notify the last
/// retired one (possibly disposed), 2 remount the whole tree (the Provider
/// disposes its notifier and creates a new one), 3 toggle the slots inside a
/// LayoutBuilder, 4 toggle the order of the notifying LayoutBuilder, 5 toggle
/// the TickerMode of side 1 in place.
final class WorldOp extends Op {
  final int what;
  final int kind;
  final int a;
  final int b;

  const WorldOp({
    required this.what,
    required this.kind,
    required this.a,
    required this.b,
  });

  @override
  Future<void> run(Runner r) async {
    final w = r.world;
    switch (what) {
      case 0:
        for (final n in w.retired) {
          if (!n.disposed) {
            n.dispose();
          }
        }
      case 1:
        if (w.retired.isNotEmpty) {
          final n = w.retired.last;
          mutate(st: n.state, kind: kind, a: a, b: b);
          n.notify();
        }
      case 2:
        await r.tester.pumpWidget(const SizedBox());
        r.checkErrors();
        await r.tester.pumpWidget(Host(world: w));
        r.checkErrors();
      case 3:
        w
          ..slotsInLayoutBuilder = !w.slotsInLayoutBuilder
          ..invalidateSlots();
      case 4:
        w
          ..layoutFirst = !w.layoutFirst
          ..rebuildHost?.call();
      case 5:
        w.tickerOn = !w.tickerOn;
        w.rebuildTickerMode?.call();
    }
  }

  @override
  String toString() => switch (what) {
    0 => 'DisposeRetired',
    1 => 'NotifyRetired(${describeMutation(kind: kind, a: a, b: b)})',
    2 => 'RemountAll',
    3 => 'ToggleSlotsInLayoutBuilder',
    4 => 'ToggleLayoutBuilderOrder',
    _ => 'ToggleTickerModeSide1',
  };
}
