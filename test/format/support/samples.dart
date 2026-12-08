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

/// A few values written by each helper of `Format`, in the language of the
/// app, every time measured from a fixed moment.
final class Samples {
  /// The moment the dates show and the relative times count from.
  final DateTime now;

  /// Samples measured from [now].
  const Samples(this.now);

  /// [now] as a long date, a short date and a time.
  List<String> dates() => [
    Format.date.long(now),
    Format.date.short(now),
    Format.date.time(now),
  ];

  /// Five minutes ago, yesterday and three weeks from now.
  List<String> relativeTimes() => [
    Format.relative.from(
      time: now.subtract(const Duration(minutes: 5)),
      now: now,
    ),
    Format.relative.from(time: now.subtract(const Duration(days: 1)), now: now),
    Format.relative.format(value: 3, unit: .week),
  ];

  /// A decimal number, a percentage and a compact number.
  List<String> numbers() => [
    Format.number.decimal(value: 1234.5),
    Format.number.percent(ratio: 0.25),
    Format.number.compact(1500000),
  ];

  /// A price in euros, an exact sum of `Money`, a price in dollars and a
  /// bill split in three shares that add up to it.
  List<String> prices() {
    final sum =
        Money.of(amount: 0.1, currency: .eur) +
        Money.of(amount: 0.2, currency: .eur);
    final shares = Money.of(
      amount: 10,
      currency: .eur,
    ).split(3).map((share) => Format.currency.format(money: share));
    return [
      Format.currency.format(money: Money.of(amount: 12.5, currency: .eur)),
      Format.currency.format(money: sum),
      Format.currency.price(amount: 1234.5, currency: .usd),
      shares.join(' + '),
    ];
  }

  /// A duration as a clock, in long words and in short words.
  List<String> durations() {
    const trip = Duration(hours: 1, minutes: 5);
    return [
      Format.duration.clock(const Duration(minutes: 3, seconds: 42)),
      Format.duration.long(duration: trip),
      Format.duration.short(duration: trip),
    ];
  }

  /// Measures of measure: a file size, a distance in the system of the
  /// language and in imperial units, a temperature, a volume and an area.
  List<String> units() => [
    Format.unit.fileSize(size: DataSize.megabytes(1.5)),
    Format.unit.distance(length: Length.kilometers(4.25)),
    Format.unit.distance(length: Length.kilometers(4.25), system: .imperial),
    Format.unit.temperature(temperature: Temperature.celsius(21)),
    Format.unit.volume(volume: Volume.milliliters(330)),
    Format.unit.area(area: Area.squareMeters(52)),
  ];
}
