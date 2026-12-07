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
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import '../support/state_view.dart';
import 'fuzz_generation.dart';
import 'fuzz_model.dart';
import 'probe_entry.dart';

const absent = '<absent>';

/// Hide modes of a slot.
const hideModes = [
  'none',
  'offstage',
  'visibility(maintainState)',
  'visibility(removed)',
  'indexedStack(hidden)',
  'tickerMode(off)',
];

/// How a slot's watch finds its notifier.
const exposures = [
  // The watch looks up ProviderNotifier<FuzzState>, not FuzzNotifier.
  'ProviderStateNotifier.value',
  'Provider.value', // with its built-once builder
  'Host Provider', // directly the Host's Provider (n2 only)
];

/// Nesting of a slot's watch: alone, under a ProviderBuilder on the same
/// notifier that rebuilds it, or under one that returns the same inner widget
/// instance (the inner one is not rebuilt by its parent).
const nestModes = ['none', 'nested', 'nested(cached child)'];

/// The key of a painter of a slot: the notifier [type] and the [watch].
@immutable
final class _PainterKey with Parity {
  /// The type of the painted notifier.
  final Type type;

  /// The index of the watch of the slot.
  final int watch;

  /// The key of the painter of [type] for [watch].
  const _PainterKey({required this.type, required this.watch});

  @override
  void props(ParityProps props) => props
    ..value('type', type)
    ..value('watch', watch);
}

final class Slot {
  final int id;
  int watch;
  int notifier;
  int side;
  int hide;
  int exposure;
  int nest = 0;
  bool noSelect = false;
  bool updateWhenHidden = false;
  bool mounted = true;

  /// Odd slots keep the same watch widget instance until it is configured
  /// differently: a change of notifier (swap, Slot.notifier) then reaches
  /// the ProviderBuilders only through the Provider above them.
  Widget? cachedWatch;
  final GlobalKey wKey = GlobalKey();
  final GlobalKey rKey = GlobalKey();
  final GlobalKey pKey = GlobalKey();
  final GlobalKey oKey = GlobalKey();

  /// The painters of its ProviderPaint, per notifier type and watch: the
  /// same closure across rebuilds (a rebuild alone does not repaint).
  final Map<_PainterKey, Object> painters = {};

  Slot({
    required this.id,
    required this.watch,
    required this.notifier,
    required this.side,
    required this.hide,
    this.exposure = 0,
  });

  bool get cachesWatch => id.isOdd;
  bool get present => mounted && hide != 3;

  /// Its ProviderPaint is painted (not under an Offstage, a hidden
  /// IndexedStack child or Visibility).
  bool get painted => hide == 0 || hide == 5;

  /// Tickers disabled for its watch (it then defers its updates).
  bool hidden(World world) =>
      !updateWhenHidden &&
      (hide == 2 || hide == 5 || (side == 1 && !world.tickerOn));

  String describe() =>
      '${exposures[exposure]}, ${nestModes[nest]}'
      '${noSelect ? ', no select' : ''}'
      '${updateWhenHidden ? ', updateWhenHidden' : ''}';
}

/// Counters accumulated over all the sequences of a run.
final class Stats {
  int sequences = 0;
  int ops = 0;
  int pumps = 0;
  int notifies = 0;
  int watchBuilds = 0;
  int refBuilds = 0;
  int watchSameText = 0;
  int refSameText = 0;
  int checks = 0;
  int settledChecks = 0;
  int refNotifyBuilds = 0;
  int refNotifyChanged = 0;
  int paintChecks = 0;
  int opacityChecks = 0;
  int paints = 0;

  /// Per watch of the catalog, counted only after [StartCountingOp] (used by
  /// the precision run, where nothing but notifies rebuilds the watches):
  /// watch builds, reference builds after a notify, and those after which
  /// the text changed.
  bool counting = false;
  final Map<String, List<int>> perWatch = {};

  void count({required String watch, required int index}) {
    if (counting) {
      (perWatch[watch] ??= [0, 0, 0])[index]++;
    }
  }

  String precisionReport() {
    var watch = 0;
    var notified = 0;
    var changed = 0;
    final lines = <String>[];
    final names = perWatch.keys.toList()..sort();
    for (final name in names) {
      final [w, n, c] = perWatch[name]!;
      watch += w;
      notified += n;
      changed += c;
      lines.add(
        '  ${name.padRight(18)} reference rebuilds $n, text changed $c, '
        'watch rebuilds $w (${_pct(a: c, b: w)} useful, '
        'skipped ${_pct(a: n - w, b: n)})',
      );
    }
    return 'precision (notify-driven rebuilds only): reference $notified, '
        'text changed $changed, watch $watch, so ${_pct(a: changed, b: watch)} of '
        'the watch rebuilds were useful; the watch skipped '
        '${_pct(a: notified - watch, b: notified)} of the reference rebuilds\n'
        '${lines.join('\n')}';
  }

  @override
  String toString() {
    final ratio = refBuilds == 0 ? 0 : watchBuilds / refBuilds;
    return 'sequences=$sequences ops=$ops pumps=$pumps notifies=$notifies '
        'checks=$checks settledChecks=$settledChecks '
        'paintChecks=$paintChecks opacityChecks=$opacityChecks '
        'paints=$paints | '
        'builds: watch=$watchBuilds ref=$refBuilds '
        '(watch/ref=${(ratio * 100).toStringAsFixed(1)}%) | '
        'rebuilds rendering the same text: watch=$watchSameText '
        'ref=$refSameText (most come from parent rebuilds, see the '
        'precision run for the notify-driven ones)';
  }
}

final class World {
  final Stats stats;
  // ignore: close_sinks, closed at the end of Runner.run
  final StreamController<BusEvent> bus = StreamController.broadcast();
  final List<FuzzNotifier?> ns = [null, null, null];
  final List<FuzzNotifier> retired = [];
  final List<Slot> slots = [];
  final Map<String, ProbeEntry> probes = {};

  /// The text last painted by the ProviderPaint of each slot.
  final Map<int, String> painted = {};
  final List<String> errors = [];

  /// Notifiers whose state changed without a notify since their last notify.
  final Set<FuzzNotifier> mutatedSilently = {};

  /// Set when a notify happened while the tree was being built: the watches
  /// (and the reference) rebuild on the next frame, while widgets that were
  /// already dirty rebuild in this one, so the comparison between the watch
  /// and the reference waits until the frames settle.
  bool notifiedDuringBuild = false;

  /// Set when a state was mutated without a notify: whatever rebuilds sees
  /// the change (the reference rebuilds more often than the watch), so the
  /// comparison between the watch and the reference waits until a notify
  /// and settled frames.
  bool silentSinceSettle = false;
  void Function(FuzzState)? layoutAction;
  int layoutTarget = 0;
  void Function(FuzzState)? buildAction;
  int buildTarget = 0;
  bool layoutFirst = false;
  bool slotsInLayoutBuilder = false;

  /// The TickerMode of side 1, toggled in place without rebuilding the slots.
  bool tickerOn = true;
  void Function()? rebuildTickerMode;
  int nextTag = 0;
  int nextSlotId = 0;
  Widget? cachedSlots;
  void Function()? rebuildHost;

  World(this.stats);

  FuzzNotifier newNotifier() {
    final n = FuzzNotifier(tag: nextTag++, bus: bus.stream);
    n.onNotify = (n) {
      stats.notifies++;
      mutatedSilently.remove(n);
    };
    return n;
  }

  void invalidateSlots() {
    cachedSlots = null;
    rebuildHost?.call();
  }

  /// Applies [apply] to notifier [k] (if it exists) and notifies.
  void mutateAndNotify({
    required int k,
    required void Function(FuzzState) apply,
  }) {
    final n = ns[k];
    if (n == null) return;
    apply(n.state);
    n.notify();
  }

  Widget buildSlots() {
    final sides = [<Widget>[], <Widget>[]];
    for (final slot in slots) {
      if (!slot.mounted) continue;
      final n = ns[slot.notifier];
      if (n == null) continue;
      final spec = catalog[slot.watch];
      final watch = _watch(slot: slot, n: n, spec: spec);
      final ref = Reference(
        key: slot.rKey,
        world: this,
        notifier: n,
        spec: spec,
        name: 'r${slot.id}',
      );
      sides[slot.side].add(_hide(mode: slot.hide, child: watch));
      sides[slot.side].add(_hide(mode: slot.hide, child: ref));
    }
    final Widget content = Stack(
      children: [
        Stack(children: sides[0]),
        Offstage(
          offstage: false,
          child: TickerToggle(
            world: this,
            child: Stack(children: sides[1]),
          ),
        ),
      ],
    );
    if (slotsInLayoutBuilder) return LayoutBuilder(builder: (_, __) => content);
    return content;
  }

  Widget _watch({
    required Slot slot,
    required FuzzNotifier n,
    required WatchSpec spec,
  }) {
    final exposure = slot.exposure == 2 && slot.notifier != 2
        ? 1
        : slot.exposure;
    Widget inner<T extends ProviderNotifier<FuzzState>>() {
      if (!slot.cachesWatch) return _builders<T>(slot: slot, spec: spec);
      // Cleared by every SlotOp but a change of notifier (same T then).
      return slot.cachedWatch ??= _builders<T>(slot: slot, spec: spec);
    }

    switch (exposure) {
      case 0:
        return ProviderStateNotifier<ProviderNotifier<FuzzState>>.value(
          key: slot.wKey,
          value: n,
          child: inner<ProviderNotifier<FuzzState>>(),
        );
      case 1:
        final nested = inner<FuzzNotifier>();
        return Provider<FuzzNotifier>.value(
          key: slot.wKey,
          value: n,
          builder: (context, provider, child) => nested,
        );
      default:
        return KeyedSubtree(key: slot.wKey, child: inner<FuzzNotifier>());
    }
  }

  /// The watch of [slot] (new closures on every build of the slots).
  Widget _builders<T extends ProviderNotifier<FuzzState>>({
    required Slot slot,
    required WatchSpec spec,
  }) {
    final id = slot.id;
    final painter = slot.painters[_PainterKey(type: T, watch: slot.watch)] ??=
        (T provider, Canvas canvas, Size size) {
          stats.paints++;
          try {
            painted[id] = spec.render(spec.select(provider.state));
          } on SelectBoom {
            painted[id] = absent;
          }
        };
    Widget leaf() => Stack(
      children: [
        ProviderBuilder<T>(
          select: slot.noSelect ? null : (p) => spec.select(p.state),
          updateWhenHidden: slot.updateWhenHidden,
          builder: (p) {
            final v = spec.select(p.state);
            stats
              ..watchBuilds += 1
              ..count(watch: spec.name, index: 0);
            return Probe(world: this, name: 'w$id', text: spec.render(v));
          },
        ),
        RepaintBoundary(
          child: ProviderPaint<T>(
            key: slot.pKey,
            select: slot.noSelect ? null : (p) => spec.select(p.state),
            updateWhenHidden: slot.updateWhenHidden,
            size: const Size(1, 1),
            painter: painter as ProviderPainterCallback<T>,
          ),
        ),
        ProviderOpacity<T>(
          key: slot.oKey,
          updateWhenHidden: slot.updateWhenHidden,
          opacity: (p) => opacityFor(spec.render(spec.select(p.state))),
          child: const SizedBox(width: 1, height: 1),
        ),
      ],
    );
    switch (slot.nest) {
      case 1:
        return ProviderBuilder<T>(
          select: (p) => p.state.i,
          updateWhenHidden: slot.updateWhenHidden,
          builder: (_) => leaf(),
        );
      case 2:
        final inner = leaf();
        return ProviderBuilder<T>(
          select: (p) => p.state.i,
          updateWhenHidden: slot.updateWhenHidden,
          builder: (_) => inner,
        );
      default:
        return leaf();
    }
  }
}

/// The opacity shown for a rendered text (a hash: equal texts give equal
/// opacities).
double opacityFor(String text) => (text.hashCode & 0x3ff) / 0x3ff;

String _pct({required int a, required int b}) =>
    b == 0 ? '-' : '${(a / b * 100).toStringAsFixed(1)}%';

Widget _hide({required int mode, required Widget child}) {
  switch (mode) {
    case 1:
      return Offstage(child: child);
    case 2:
      return Visibility(visible: false, maintainState: true, child: child);
    case 3:
      return Visibility(visible: false, child: child);
    case 4:
      return IndexedStack(children: [const SizedBox(), child]);
    case 5:
      return TickerMode(enabled: false, child: child);
    default:
      return child;
  }
}

/// `TickerMode(enabled: world.tickerOn)`, rebuilt alone (its child is the
/// same widget instance: the slots below are not rebuilt).
final class TickerToggle extends StatefulWidget {
  final World world;
  final Widget child;

  const TickerToggle({super.key, required this.world, required this.child});

  @override
  State<TickerToggle> createState() => _TickerToggleState();
}

final class _TickerToggleState extends State<TickerToggle> {
  @override
  void initState() {
    super.initState();
    widget.world.rebuildTickerMode = () {
      if (mounted) {
        setState(() {});
      }
    };
  }

  @override
  Widget build(BuildContext context) =>
      TickerMode(enabled: widget.world.tickerOn, child: widget.child);
}

/// Records the text its builder produced, i.e. what is rendered.
final class Probe extends StatefulWidget {
  final World world;
  final String name;
  final String text;

  const Probe({
    super.key,
    required this.world,
    required this.name,
    required this.text,
  });

  @override
  State<Probe> createState() => _ProbeState();
}

final class _ProbeState extends State<Probe> {
  @override
  Widget build(BuildContext context) {
    final previous = widget.world.probes[widget.name];
    if (previous != null &&
        identical(previous.state, this) &&
        previous.text == widget.text) {
      if (widget.name.startsWith('w')) {
        widget.world.stats.watchSameText++;
      } else {
        widget.world.stats.refSameText++;
      }
    }
    widget.world.probes[widget.name] = ProbeEntry(
      state: this,
      text: widget.text,
    );
    return const SizedBox();
  }

  @override
  void dispose() {
    final entry = widget.world.probes[widget.name];
    if (entry != null && identical(entry.state, this)) {
      widget.world.probes.remove(widget.name);
    }
    super.dispose();
  }
}

/// Rebuilds on every notify, at the end of the frame when the notify comes
/// during a build, like the watch.
final class Reference extends StatefulWidget {
  final World world;
  final FuzzNotifier notifier;
  final WatchSpec spec;
  final String name;

  const Reference({
    super.key,
    required this.world,
    required this.notifier,
    required this.spec,
    required this.name,
  });

  @override
  State<Reference> createState() => _ReferenceState();
}

final class _ReferenceState extends State<Reference> {
  bool _scheduled = false;
  bool _fromNotify = false;
  String? _last;

  @override
  void initState() {
    super.initState();
    widget.notifier.addListener(_onNotify);
  }

  @override
  void didUpdateWidget(Reference oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.notifier, widget.notifier)) {
      oldWidget.notifier.removeListener(_onNotify);
      widget.notifier.addListener(_onNotify);
    }
  }

  void _onNotify() {
    if (!mounted || _scheduled || (context as Element).dirty) return;
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      _scheduled = true;
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _scheduled = false;
        if (mounted) {
          setState(() => _fromNotify = true);
        }
      });
      return;
    }
    setState(() => _fromNotify = true);
  }

  @override
  void dispose() {
    widget.notifier.removeListener(_onNotify);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stats = widget.world.stats;
    stats.refBuilds++;
    String? text;
    try {
      text = widget.spec.render(widget.spec.select(widget.notifier.state));
    } on SelectBoom {
      text = null; // the watch shows an ErrorWidget: no text
    }
    if (_fromNotify) {
      _fromNotify = false;
      stats
        ..refNotifyBuilds += 1
        ..count(watch: widget.spec.name, index: 1);
      if (text != _last) {
        stats
          ..refNotifyChanged += 1
          ..count(watch: widget.spec.name, index: 2);
      }
    }
    _last = text;
    if (text == null) return const SizedBox();
    return Probe(world: widget.world, name: widget.name, text: text);
  }
}

final class Host extends StatefulWidget {
  final World world;

  const Host({super.key, required this.world});

  @override
  State<Host> createState() => _HostState();
}

final class _HostState extends State<Host> {
  World get world => widget.world;

  @override
  void initState() {
    super.initState();
    world.rebuildHost = () {
      if (mounted) {
        setState(() {});
      }
    };
  }

  @override
  void dispose() {
    world.rebuildHost = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final layout = LayoutBuilder(
      builder: (context, _) {
        final action = world.layoutAction;
        world.layoutAction = null;
        if (action != null) {
          world
            ..notifiedDuringBuild = true
            ..mutateAndNotify(k: world.layoutTarget, apply: action);
        }
        return const SizedBox();
      },
    );
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: [
          if (world.layoutFirst) layout,
          Builder(
            builder: (context) {
              final action = world.buildAction;
              world.buildAction = null;
              if (action != null) {
                world
                  ..notifiedDuringBuild = true
                  ..mutateAndNotify(k: world.buildTarget, apply: action);
              }
              return const SizedBox();
            },
          ),
          stateView<FuzzNotifier, FuzzState>(
            create: () {
              final n = world.newNotifier();
              final previous = world.ns[2];
              if (previous != null) {
                world.retired.add(previous);
              }
              world.ns[2] = n;
              world.cachedSlots = null;
              return n;
            },
            builder: (context, provider, state) =>
                world.cachedSlots ??= world.buildSlots(),
          ),
          if (!world.layoutFirst) layout,
        ],
      ),
    );
  }
}
