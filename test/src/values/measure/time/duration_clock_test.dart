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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('clock writes minutes and seconds under an hour, hours past it', () {
    // Arrange
    const durations = [
      Duration.zero,
      Duration(minutes: 5, seconds: 9),
      Duration(hours: 1, minutes: 5, seconds: 9),
      Duration(hours: 48, minutes: 3),
      Duration(seconds: -1),
      Duration(milliseconds: -500),
      Duration(hours: -1, minutes: -2, seconds: -3),
    ];

    // Act
    final clocks = [for (final duration in durations) duration.clock];

    // Assert
    expect(clocks, ['00:00', '05:09', '1:05:09', '48:03:00', '-00:01', '00:00', '-1:02:03']);
  });

  test('Format.duration.clock writes the same', () {
    // Arrange
    const duration = Duration(hours: 1, minutes: 5, seconds: 9);

    // Act
    final written = Format.duration.clock(duration);

    // Assert
    expect(written, duration.clock);
  });
}
