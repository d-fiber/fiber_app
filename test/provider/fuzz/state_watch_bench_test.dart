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

// ignore_for_file: avoid_print, do_not_use_environment

import 'package:collection/collection.dart';
import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/test_watch.dart';

/// Whether the benchmark runs, with `--dart-define=BENCH=true`.
///
/// It measures the cost of a notify for `provider.watch` on large selected
/// collections, against the naive [_OldWatch]. `flutter test` runs in debug
/// mode: compare the numbers with each other, not with a release build.
const _enabled = bool.fromEnvironment('BENCH');

/// The notifies measured when the selected value does not change.
const _unchangedRuns = 200;

/// The notifies made before measuring, so that the first slow ones do not
/// count.
const _warmUpRuns = 20;

/// The notifies measured when the selected value changes, and the empty
/// frames of the baseline.
const _changedRuns = 100;

final class BigState {
  List<int> ints = List.generate(10000, (i) => i);
  List<String> strings = List.generate(10000, (i) => 'item $i');
  Set<int> set = {for (var i = 0; i < 10000; i++) i};
  Map<String, int> map = {for (var i = 0; i < 10000; i++) 'k$i': i};
  List<Map<String, List<int>>> nested = List.generate(
    1000,
    (i) => {for (var j = 0; j < 5; j++) 'k$j': List.generate(2, (k) => i + k)},
  );
}

final class BigNotifier extends ProviderNotifier<BigState> {
  BigNotifier() : super(BigState());

  // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
  void notify() => notifyListeners();
}

/// A measured case: a select on [BigState] and a change of the selected
/// value.
final class _BenchCase {
  /// The name printed in the results.
  final String name;

  /// What the builder selects.
  final Object? Function(BigState state) select;

  /// Changes the selected value in place.
  final void Function(BigState state) change;

  /// The case [name], selecting with [select] and changing with [change].
  const _BenchCase({
    required this.name,
    required this.select,
    required this.change,
  });
}

final List<_BenchCase> cases = [
  _BenchCase(
    name: 'List<int> 10k',
    select: (s) => s.ints,
    change: (s) => s.ints[s.ints.length - 1]++,
  ),
  _BenchCase(
    name: 'List<String> 10k',
    select: (s) => s.strings,
    change: (s) => s.strings.last += '!',
  ),
  _BenchCase(
    name: 'Set<int> 10k',
    select: (s) => s.set,
    change: (s) => s.set.add(s.set.length),
  ),
  _BenchCase(
    name: 'Map<String,int> 10k',
    select: (s) => s.map,
    change: (s) => s.map['k0'] = -1,
  ),
  _BenchCase(
    name: 'List<Map<String,List<int>>> 1k x 5 x 2',
    select: (s) => s.nested,
    change: (s) => s.nested.last['k0']!.add(1),
  ),
];

void main() {
  for (final _BenchCase(:name, :select, :change) in cases) {
    for (final old in [false, true]) {
      testWidgets('${old ? 'old' : 'new'} watch, $name', skip: !_enabled, (
        tester,
      ) async {
        // Arrange
        final notifier = BigNotifier();
        await tester.pumpWidget(
          old
              ? _OldWatch<BigState, Object?>(
                  notifier: notifier,
                  select: select,
                  builder: (_) => const SizedBox(),
                )
              : notifier.watch(
                  select: select,
                  builder: (_) => const SizedBox(),
                ),
        );

        // Act
        final unchanged = await _unchangedNotifyCost(
          tester: tester,
          notifier: notifier,
        );
        final changed = await _changedNotifyCost(
          tester: tester,
          notifier: notifier,
          change: change,
        );
        final pump = await _emptyFrameCost(tester);
        print(
          '${old ? 'OLD' : 'NEW'} | ${name.padRight(40)} | '
          'unchanged notify ${unchanged.toStringAsFixed(0).padLeft(6)} us | '
          'changed notify+frame ${changed.toStringAsFixed(0).padLeft(6)} us '
          '(empty frame ${pump.toStringAsFixed(0)} us)',
        );
        await tester.pumpWidget(const SizedBox());
        notifier.dispose();
      });
    }
  }
}

/// The microseconds of a notify that changes nothing: a select and a
/// comparison with the snapshot, no rebuild.
///
/// Each notify is made in its own turn: several notifies in one turn would
/// be handled as one.
Future<double> _unchangedNotifyCost({
  required WidgetTester tester,
  required BigNotifier notifier,
}) async {
  for (var i = 0; i < _warmUpRuns; i++) {
    notifier.notify();
    await tester.pump();
  }
  final stopwatch = Stopwatch();
  for (var i = 0; i < _unchangedRuns; i++) {
    await tester.pump();
    stopwatch.start();
    notifier.notify();
    stopwatch.stop();
  }
  return stopwatch.elapsedMicroseconds / _unchangedRuns;
}

/// The microseconds of a notify after [change] and its frame: a comparison
/// that fails at the last element, and a rebuild that copies the value.
Future<double> _changedNotifyCost({
  required WidgetTester tester,
  required BigNotifier notifier,
  required void Function(BigState state) change,
}) async {
  final stopwatch = Stopwatch();
  for (var i = 0; i < _changedRuns; i++) {
    change(notifier.state);
    stopwatch.start();
    notifier.notify();
    await tester.pump();
    stopwatch.stop();
  }
  return stopwatch.elapsedMicroseconds / _changedRuns;
}

/// The microseconds of a frame with nothing to rebuild, the baseline.
Future<double> _emptyFrameCost(WidgetTester tester) async {
  final stopwatch = Stopwatch()..start();
  for (var i = 0; i < _changedRuns; i++) {
    tester.binding.scheduleFrame();
    await tester.pump();
  }
  return stopwatch.elapsedMicroseconds / _changedRuns;
}

/// A naive `watch`, for comparison only: it copies the selected
/// collections and compares them deeply.
final class _OldWatch<S, V> extends StatefulWidget {
  final ProviderNotifier<S> notifier;
  final V Function(S state) select;
  final Widget Function(V value) builder;

  const _OldWatch({
    required this.notifier,
    required this.select,
    required this.builder,
  });

  @override
  State<_OldWatch<S, V>> createState() => _OldWatchState<S, V>();
}

final class _OldWatchState<S, V> extends State<_OldWatch<S, V>> {
  static const _equality = DeepCollectionEquality();
  Object? _snapshot;
  bool _scheduled = false;

  bool get _isDirty => switch (context) {
    Element(:final dirty) => dirty,
    _ => false,
  };

  @override
  void initState() {
    super.initState();
    widget.notifier.addListener(_onNotify);
  }

  void _onNotify() {
    if (!mounted || _scheduled || _isDirty) return;
    if (_equality.equals(_snapshot, widget.select(widget.notifier.state))) {
      return;
    }
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      _scheduled = true;
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _scheduled = false;
        if (mounted) {
          setState(() {});
        }
      });
      return;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final value = widget.select(widget.notifier.state);
    _snapshot = _deepCopy(value);
    return widget.builder(value);
  }

  @override
  void dispose() {
    widget.notifier.removeListener(_onNotify);
    super.dispose();
  }
}

Object? _deepCopy(Object? value) {
  if (value is List) return [for (final e in value) _deepCopy(e)];
  if (value is Set) return {for (final e in value) _deepCopy(e)};
  if (value is Map) {
    return {
      for (final entry in value.entries)
        _deepCopy(entry.key): _deepCopy(entry.value),
    };
  }
  return value;
}
