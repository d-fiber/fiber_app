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

/// Pumps frames without advancing the clock until none is scheduled, at
/// most [maxFrames].
///
/// One `pump()` would miss a builder that rebuilds in the next frame.
@internal
Future<void> pumpUntilIdle({required WidgetTester tester, required int maxFrames}) async {
  for (var i = 0; i < maxFrames; i++) {
    await tester.pump();
    if (!tester.binding.hasScheduledFrame) return;
  }
}

/// Pumps frames [frameInterval] apart, like `pumpAndSettle`, while one is
/// scheduled; returns whether none was scheduled any more before
/// [frameLimit] frames.
@internal
Future<bool> pumpUntilSettled({
  required WidgetTester tester,
  required Duration frameInterval,
  required int frameLimit,
}) async {
  var frames = 0;
  while (tester.binding.hasScheduledFrame) {
    if (frames >= frameLimit) return false;
    await tester.pump(frameInterval);
    frames++;
  }
  return true;
}
