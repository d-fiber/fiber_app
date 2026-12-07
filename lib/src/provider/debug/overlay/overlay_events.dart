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
import 'package:flutter/scheduler.dart';

/// The most build or update times an [OverlayEvents] keeps.
const _maxEvents = 64;

/// The frame time of now, which dates the builds and updates for the
/// rebuild overlay.
@internal
Duration debugOverlayNow() =>
    SchedulerBinding.instance.currentSystemFrameTimeStamp;

/// The build or update times of one target of the rebuild overlay, the last
/// 64 at most.
@internal
mixin OverlayEvents {
  final List<Duration> _times = [];

  /// The time of the last build or update, `null` if there was none.
  Duration? lastEventTime;

  /// Records a build or update now.
  void onEvent() {
    final now = debugOverlayNow();
    lastEventTime = now;
    _times.add(now);
    if (_times.length > _maxEvents) {
      _times.removeAt(0);
    }
  }

  /// The number of builds or updates after [time].
  int eventsSince(Duration time) {
    var count = 0;
    for (var i = _times.length - 1; i >= 0 && _times[i] > time; i--) {
      count++;
    }
    return count;
  }

  /// Forgets the recorded times.
  void resetEvents() {
    _times.clear();
    lastEventTime = null;
  }
}
