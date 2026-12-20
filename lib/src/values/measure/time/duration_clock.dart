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

/// A duration written as a clock shows it.
extension DurationClockExtension on Duration {
  /// This duration as a clock shows it: `05:09` under an hour, `1:05:09`
  /// past it, the hours counting on past a day (`48:03:00`), and a minus
  /// sign first when it is negative by a second or more.
  ///
  /// ```dart
  /// Text(position.clock);
  /// ```
  String get clock {
    final sign = inSeconds < 0 ? '-' : '';
    final hours = inHours.abs();
    final minutes = _two(inMinutes.remainder(Duration.minutesPerHour).abs());
    final seconds = _two(inSeconds.remainder(Duration.secondsPerMinute).abs());
    if (hours == 0) return '$sign$minutes:$seconds';
    return '$sign$hours:$minutes:$seconds';
  }

  static String _two(int value) => value.toString().padLeft(2, '0');
}
