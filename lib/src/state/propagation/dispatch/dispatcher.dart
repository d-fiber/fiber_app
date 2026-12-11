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

import 'dart:collection';

import 'package:fiber_app/src/state/debug/hooks/dispatcher_debug_hooks.dart';
import 'package:fiber_app/src/state/debug/support/debug_print_once.dart';
import 'package:fiber_app/src/state/propagation/dispatch/dispatcher_member.dart';
import 'package:fiber_app/src/state/propagation/flush/flush_scheduler.dart';
import 'package:fiber_app/src/state/propagation/flush/flush_trigger.dart';
import 'package:fiber_app/src/state/propagation/flush/flushable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

/// The one listener of a notifier, shared by all its `ProviderBuilder`s,
/// `ProviderOpacity`s and `ProviderPaint`s.
///
/// A notify only counts in [version]; the members are evaluated once for a
/// burst of notifies, on the latest state: right away for the first notify
/// outside a frame, otherwise at the start of the next frame, or after the
/// frame for a notify made while building.
@internal
final class Dispatcher implements Flushable {
  static final Expando<Dispatcher> _dispatchers = Expando<Dispatcher>('provider dispatcher');

  /// The notifier listened to.
  final ChangeNotifier notifier;

  /// The members in mount order, so that an ancestor is usually evaluated
  /// before its descendants.
  final LinkedHashSet<DispatcherMember> _members = LinkedHashSet<DispatcherMember>.identity();
  bool _isListening = false;
  bool _isFlushing = false;

  /// The number of notifies received.
  int version = 0;
  @override
  bool isPending = false;
  @override
  bool isSyncTurnUsed = false;
  @override
  int flushedRound = 0;

  /// The list [flush] copies the members into, reused between flushes;
  /// `null` while a flush uses it.
  List<DispatcherMember?>? _spareCopy;

  Dispatcher._(this.notifier);

  /// The dispatcher of [notifier], created if needed.
  // ignore: prefer_constructors_over_static_methods, one per notifier
  static Dispatcher of(ChangeNotifier notifier) => _dispatchers[notifier] ??= Dispatcher._(notifier);

  /// Starts evaluating [member] after the notifies.
  void add(DispatcherMember member) {
    _members.add(member);
    _updateListening();
  }

  /// Stops evaluating [member].
  void remove(DispatcherMember member) {
    _members.remove(member);
    _updateListening();
  }

  /// Evaluates the members.
  @override
  void flush() {
    isPending = false;
    if (_members.isEmpty) return;
    final version = this.version;
    var isDeferred = false;
    // A copy: a member may be added or removed by what it calls.
    final count = _members.length;
    final members = _copyMembers();
    _isFlushing = true;
    try {
      for (var i = 0; i < count; i++) {
        if (members[i]!.evaluate(version)) {
          isDeferred = true;
        }
      }
    } finally {
      _isFlushing = false;
      // Cleared so that the copy keeps no removed member alive.
      members.fillRange(0, count, null);
      _spareCopy = members;
    }
    if (kDebugMode) {
      debugDispatcherFlushed(notifier: notifier, isDeferred: isDeferred);
    }
  }

  List<DispatcherMember?> _copyMembers() {
    final spare = _spareCopy;
    _spareCopy = null;
    final copy = spare != null && spare.length >= _members.length
        ? spare
        : List<DispatcherMember?>.filled(_members.length, null);
    var i = 0;
    for (final member in _members) {
      copy[i++] = member;
    }
    return copy;
  }

  void _updateListening() {
    final isListenNeeded = _members.isNotEmpty;
    if (isListenNeeded == _isListening) return;
    _isListening = isListenNeeded;
    if (isListenNeeded) {
      notifier.addListener(_onNotify);
    } else {
      notifier.removeListener(_onNotify);
    }
  }

  void _onNotify() {
    version++;
    if (kDebugMode) {
      debugDispatcherNotify(notifier);
    }
    if (_isFlushing) {
      // Notified by a select: evaluated again at the next frame, not here.
      if (kDebugMode) {
        _debugWarnReentrantNotify(notifier);
      }
      flushScheduler.defer(dispatcher: this, trigger: FlushTrigger.frame);
      return;
    }
    final binding = SchedulerBinding.instance;
    switch (binding.schedulerPhase) {
      case SchedulerPhase.persistentCallbacks:
        flushScheduler.defer(dispatcher: this, trigger: FlushTrigger.postFrame);
      case SchedulerPhase.transientCallbacks:
      case SchedulerPhase.midFrameMicrotasks:
        flushScheduler.defer(dispatcher: this, trigger: FlushTrigger.microtask);
      case SchedulerPhase.idle:
      case SchedulerPhase.postFrameCallbacks:
        if (binding.hasScheduledFrame || isSyncTurnUsed) {
          flushScheduler.defer(dispatcher: this, trigger: FlushTrigger.frame);
        } else {
          // Right away, so that a notify that changes nothing costs no frame.
          isSyncTurnUsed = true;
          flushScheduler.endOfTurn(this);
          flush();
        }
    }
  }
}

/// Warns once per notifier type that it notified while its selects were
/// being evaluated.
void _debugWarnReentrantNotify(ChangeNotifier notifier) {
  final type = objectRuntimeType(notifier, 'ChangeNotifier');
  debugPrintOnce(
    key: 'reentrant notify: $type',
    message: () =>
        'provider: $type.notifyListeners() was called while its '
        'ProviderBuilder selects (or ProviderOpacity / ProviderPaint values) were '
        'being evaluated, most likely from a select or a getter it calls. It is '
        'evaluated again at the next frame; a select that notifies on every call '
        'makes the app produce a frame forever. Keep select free of side '
        'effects.',
  );
}
