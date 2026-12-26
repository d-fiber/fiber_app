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

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fuzz_environment.dart';
import 'fuzz_harness.dart';
import 'fuzz_world.dart';

/// The only seed to run, with `FUZZ_SEED=42` in the environment: the failure
/// report then prints the shortest failing list of ops. -1 runs the batches.
final int _single = intFromEnvironment(name: 'FUZZ_SEED', fallback: -1);

/// The number of seeded sequences, `FUZZ_SEEDS=100000` for a
/// heavier run.
final int _seeds = intFromEnvironment(name: 'FUZZ_SEEDS', fallback: 10000);

/// The first seed, `FUZZ_SEED_START=5000`.
final int _start = intFromEnvironment(name: 'FUZZ_SEED_START');

/// The fewest ops of a sequence.
final int _minOps = intFromEnvironment(name: 'FUZZ_MIN_OPS', fallback: 20);

/// The most ops of a sequence.
final int _maxOps = intFromEnvironment(name: 'FUZZ_MAX_OPS', fallback: 100);

/// The seeds per test: one test per batch keeps the per-test overhead low
/// and still reports progress.
const _batch = 250;

/// The failures reported per batch, enough to diagnose it.
const _maxReportsPerBatch = 3;

/// The seeds of the precision run, which only notifies and pumps.
final int _precisionSeeds = intFromEnvironment(name: 'FUZZ_PRECISION_SEEDS', fallback: 500);

/// The first seed of the precision run: a single seed from it replays a
/// precision sequence.
const _precisionSeedStart = 1000000;

void main() {
  final stats = Stats();
  final failures = <String>[];

  if (_single >= 0) {
    testWidgets('select fuzz, seed $_single', (tester) async {
      // Act
      final report = await runSeed(
        tester: tester,
        stats: stats,
        seed: _single,
        minOps: _minOps,
        maxOps: _maxOps,
        isPrecise: _single >= _precisionSeedStart,
      );
      debugPrint('$stats');

      // Assert
      if (report != null) {
        fail(report);
      }
    });
    return;
  }

  for (var from = _start; from < _start + _seeds; from += _batch) {
    final to = (from + _batch).clamp(0, _start + _seeds);
    testWidgets('select fuzz, seeds $from..${to - 1}', (tester) async {
      // Arrange
      final reports = <String>[];

      // Act
      for (var seed = from; seed < to; seed++) {
        final report = await runSeed(tester: tester, stats: stats, seed: seed, minOps: _minOps, maxOps: _maxOps);
        if (report != null) {
          reports.add(report);
          if (reports.length >= _maxReportsPerBatch) break;
        }
      }
      failures.addAll(reports);

      // Assert
      if (reports.isNotEmpty) {
        fail(reports.join('\n\n'));
      }
    });
  }

  final precision = Stats();
  testWidgets('select precision, seeds 0..${_precisionSeeds - 1}: rebuilds saved and '
      'needed', (tester) async {
    // Arrange
    final reports = <String>[];

    // Act
    for (var seed = 0; seed < _precisionSeeds; seed++) {
      final report = await runSeed(
        tester: tester,
        stats: precision,
        seed: _precisionSeedStart + seed,
        minOps: _minOps,
        maxOps: _maxOps,
        isPrecise: true,
      );
      if (report != null) {
        reports.add(report);
        break;
      }
    }
    debugPrint(precision.precisionReport());

    // Assert
    if (reports.isNotEmpty) {
      fail(reports.join('\n\n'));
    }
  });

  tearDownAll(() {
    debugPrint('select fuzz: $stats');
    if (failures.isNotEmpty) {
      debugPrint('select fuzz: ${failures.length} failing seed(s)');
    }
  });
}
