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

import 'package:fiber_provider_devtools/src/model/events/provider_event.dart';

/// The events received by the timeline, oldest first, and its pause.
///
/// It keeps at most [maxEvents] events, dropping the oldest ones first.
/// While paused, incoming events are dropped and counted in
/// [droppedEvents].
final class EventTimeline {
  /// How many events the timeline keeps.
  final int maxEvents;
  final List<ProviderEvent> _events = [];
  bool _isPaused = false;
  int _droppedEvents = 0;

  /// An empty timeline keeping at most [maxEvents] events.
  EventTimeline(this.maxEvents);

  /// All the kept events, oldest first, as a read-only view that follows
  /// the later changes of this timeline.
  List<ProviderEvent> get events => UnmodifiableListView(_events);

  /// All the kept events, newest first.
  Iterable<ProviderEvent> get newestFirst => _events.reversed;

  /// Whether incoming events are dropped.
  bool get isPaused => _isPaused;

  /// How many events were dropped since the pause began.
  int get droppedEvents => _droppedEvents;

  /// Keeps [event], or counts it as dropped while paused.
  void add(ProviderEvent event) {
    if (_isPaused) {
      _droppedEvents++;
      return;
    }
    _events.add(event);
    if (_events.length > maxEvents) {
      _events.removeRange(0, _events.length - maxEvents);
    }
  }

  /// Pauses the timeline, or resumes it and forgets the dropped events.
  void togglePause() {
    _isPaused = !_isPaused;
    if (!_isPaused) {
      _droppedEvents = 0;
    }
  }

  /// Forgets every kept and dropped event.
  void clear() {
    _events.clear();
    _droppedEvents = 0;
  }
}
