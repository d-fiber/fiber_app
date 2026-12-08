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

/// A few measures computed with each feature of `measure`, written with
/// `toString`, which is the same in every language.
final class Samples {
  /// The samples, which hold no state.
  const Samples();

  /// A distance and a temperature converted to other units.
  List<String> conversions() => [
    '${Length.miles(1).inUnit(.kilometer)}',
    '${Temperature.celsius(21).fahrenheit}',
    '${Volume.of(value: 1, unit: .gallonUs).liters} / ${Volume.of(value: 1, unit: .gallonImperial).liters}',
  ];

  /// A length per a duration is a speed, and a length at a speed is a
  /// duration.
  List<String> derived() {
    final trip = Length.kilometers(120);
    return [
      '${trip.per(const Duration(hours: 2)).toUnit(.kilometerPerHour)}',
      '${trip.at(Speed.kilometersPerHour(80))}',
    ];
  }

  /// A parcel rounded to the half kilogram and shared in three boxes whose
  /// grams add up to it.
  List<String> rounding() {
    final parcel = Mass.kilograms(2.26);
    return [
      '${parcel.roundTo(step: Mass.kilograms(0.5), rounding: .up)}',
      parcel.split(parts: 3, step: Mass.grams(1)).join(' + '),
    ];
  }

  /// Texts read as measures, and one that names no unit of length.
  List<String> parsing() => [
    '${Length.parse('12.5 km')}',
    '${Length.parse("5'11\"")}',
    '${Length.tryParse('12 parsecs')}',
  ];
}
