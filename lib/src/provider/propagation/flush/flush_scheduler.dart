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

import 'package:fiber_app/src/provider/propagation/flush/flush_trigger.dart';
import 'package:fiber_app/src/provider/propagation/flush/flushable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

/// The scheduler of the dispatchers that have notifies waiting.
@internal
final FlushScheduler flushScheduler = FlushScheduler();

/// Decides when the pending dispatchers flush, and flushes each one at
/// most once per round.
@internal
final class FlushScheduler {
  final List<Flushable> _pending = [];
  final Set<FlushTrigger> _scheduled = {};
  final List<Flushable> _syncUsed = [];

  /// The number of flush rounds started.
  int _round = 0;
  bool _isEndOfTurnScheduled = false;

  /// Flushes [dispatcher] at the moment [trigger] names, with the other
  /// pending dispatchers.
  void defer({required Flushable dispatcher, required FlushTrigger trigger}) {
    if (!dispatcher.isPending) {
      dispatcher.isPending = true;
      _pending.add(dispatcher);
    }
    _schedule(trigger);
  }

  /// Lets [dispatcher] evaluate synchronously again after the current turn.
  void endOfTurn(Flushable dispatcher) {
    _syncUsed.add(dispatcher);
    if (_isEndOfTurnScheduled) return;
    _isEndOfTurnScheduled = true;
    scheduleMicrotask(() {
      _isEndOfTurnScheduled = false;
      for (final used in _syncUsed) {
        used.hasUsedSyncTurn = false;
      }
      _syncUsed.clear();
    });
  }

  void _schedule(FlushTrigger trigger) {
    if (!_scheduled.add(trigger)) return;
    trigger.register(() {
      _scheduled.remove(trigger);
      _flushAll();
    });
  }

  /// Flushes the pending dispatchers, each one at most once: one notified
  /// again after its flush waits for the next frame instead of looping.
  void _flushAll() {
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      if (_pending.isNotEmpty) {
        _schedule(FlushTrigger.postFrame);
      }
      return;
    }
    final round = ++_round;
    List<Flushable>? again;
    var i = 0;
    try {
      // An indexed loop, since `_pending` grows while flushing.
      for (; i < _pending.length; i++) {
        final dispatcher = _pending[i];
        if (!dispatcher.isPending) continue;
        if (dispatcher.flushedRound == round) {
          (again ??= []).add(dispatcher);
          continue;
        }
        dispatcher
          ..flushedRound = round
          ..flush();
      }
    } finally {
      // After an exception, the dispatchers not reached yet stay pending.
      final rest = i < _pending.length
          ? _pending.sublist(i + 1)
          : const <Flushable>[];
      _pending.clear();
      if (again != null) {
        _pending.addAll(again);
      }
      _pending.addAll(rest.where((dispatcher) => dispatcher.isPending));
      if (_pending.isNotEmpty) {
        _schedule(FlushTrigger.frame);
      }
    }
  }
}
