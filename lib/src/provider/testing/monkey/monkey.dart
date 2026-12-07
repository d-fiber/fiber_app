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
import 'dart:math' as math;

import 'package:fiber_app/src/provider/testing/monkey/action/monkey_action.dart';
import 'package:fiber_app/src/provider/testing/monkey/action/monkey_action_context.dart';
import 'package:fiber_app/src/provider/testing/monkey/monkey_observer.dart';
import 'package:fiber_app/src/provider/testing/monkey/monkey_weights.dart';
import 'package:fiber_app/src/provider/testing/monkey/target/monkey_target_filter.dart';
import 'package:fiber_app/src/provider/testing/monkey/target/monkey_targets.dart';
import 'package:fiber_app/src/provider/testing/weighted_choice.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// One run of `monkeyTest`: pumps the screen, plays the random steps,
/// unmounts it, and stops at the first problem.
@internal
final class Monkey {
  final WidgetTester _tester;

  /// The seed of the actions.
  final int seed;

  /// The widgets never touched.
  final List<Finder> exclude;

  /// The widgets touched, or `null` for all of them.
  final Finder? only;

  /// How often each kind of action is chosen.
  final MonkeyWeights weights;

  /// The longest pump, also pumped 3 times after the unmount.
  final Duration maxPump;

  /// The actions done, one line each.
  final List<String> log = [];
  final math.Random _random;
  final MonkeyObserver _observer;
  late final MonkeyActionContext _context;
  bool _isEndOfTest = false;
  bool _isUnmounted = false;

  /// A monkey with the settings of `monkeyTest` of the same names.
  Monkey({
    required this._tester,
    required this.seed,
    required this.exclude,
    required this.only,
    required this.weights,
    required this.maxPump,
    required List<String> texts,
    required this._observer,
  }) : _random = math.Random(seed) {
    _context = MonkeyActionContext(
      tester: _tester,
      random: _random,
      texts: texts,
      maxPump: maxPump,
      log: log,
    );
  }

  /// Plays [steps] steps on [widget]; returns the failure message, or
  /// `null` when nothing went wrong.
  Future<String?> run({
    required Widget widget,
    required int steps,
    required bool unmountAtEnd,
  }) async {
    _observer.start();
    try {
      // Uncaught async errors of the screen (futures started by a tap) are
      // reported to the observer instead of ending the test.
      final result = Completer<String?>();
      unawaited(
        runZonedGuarded(() async {
          try {
            result.complete(
              await _play(
                widget: widget,
                steps: steps,
                unmountAtEnd: unmountAtEnd,
              ),
            );
          } on Object catch (error, stack) {
            result.complete('monkeyTest failed (seed: $seed): $error\n$stack');
          }
        }, _observer.reportUncaught),
      );
      return await result.future;
    } finally {
      _observer.stop();
    }
  }

  Future<String?> _play({
    required Widget widget,
    required int steps,
    required bool unmountAtEnd,
  }) async {
    final startFailure = await _guard(
      where: 'pumpWidget',
      body: () async {
        await _tester.pumpWidget(widget);
      },
    );
    if (startFailure != null) return startFailure;
    for (var step = 1; step <= steps; step++) {
      final targets = MonkeyTargets.find(
        tester: _tester,
        weights: weights,
        filter: MonkeyTargetFilter(exclude: exclude, only: only),
      );
      final action = _pickAction(targets);
      final failure = await _guard(
        where: 'step $step/$steps',
        body: () async {
          await action.perform(
            context: _context,
            targets: targets,
            prefix: '#$step',
          );
          await _tester.pump();
        },
      );
      if (failure != null) return failure;
    }
    _isEndOfTest = true;
    if (unmountAtEnd) return _guard(where: 'unmount', body: _unmount);
    return _observer.checkLeaks
        ? _guard(where: 'end', body: () async {})
        : null;
  }

  /// Replaces the tree by an empty one and lets the work still running after
  /// the screen is gone (an unstored subscription, a timer, an async method)
  /// notify, so that it is caught too.
  Future<void> _unmount() async {
    log.add(
      'unmount (pumpWidget(SizedBox()), pump ${formatMilliseconds(maxPump)} x3)',
    );
    await _tester.pumpWidget(const SizedBox());
    for (var i = 0; i < 3; i++) {
      await _tester.pump(maxPump);
    }
    _isUnmounted = true;
  }

  MonkeyAction _pickAction(MonkeyTargets targets) => pickWeighted(
    random: _random,
    choices: [
      for (final action in MonkeyAction.all)
        if (action.hasTargetIn(targets) && action.weightIn(weights) > 0) action,
    ],
    weightOf: (action) => action.weightIn(weights),
  );

  /// Runs [body], then returns the failure message if something went wrong
  /// (an exception, a reported error, a notify after dispose, a useless
  /// notify, a leak), or `null`.
  Future<String?> _guard({
    required String where,
    required Future<void> Function() body,
  }) async {
    final problems = <String>[];
    try {
      await body();
    } on Object catch (error, stack) {
      problems.add('Exception during $where: $error\n$stack');
    }
    problems.addAll(
      _observer.problems(isEndOfTest: _isEndOfTest, isUnmounted: _isUnmounted),
    );
    if (problems.isEmpty) return null;
    return _describeFailure(where: where, problems: problems);
  }

  String _describeFailure({
    required String where,
    required List<String> problems,
  }) {
    final buffer = StringBuffer('monkeyTest failed at $where (seed: $seed):\n');
    for (final problem in problems) {
      buffer.writeln(problem.trimRight());
    }
    buffer.writeln('Actions (re-run with seed: $seed to reproduce):');
    if (log.length > _loggedActions) {
      buffer.writeln('  ... ${log.length - _loggedActions} earlier actions');
    }
    for (final line in log.skip(math.max(0, log.length - _loggedActions))) {
      buffer.writeln('  $line');
    }
    return buffer.toString();
  }
}

/// How many of the last actions a failure message lists.
const _loggedActions = 60;
