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

import 'package:fiber_app/src/values/measure/units/scaled_unit.dart';

/// A temperature scale: the size of its degree in kelvins, the reading of
/// the freezing point of water, 0 °C, and the reading of absolute zero.
///
/// The kelvin is the SI base unit and a degree Celsius is a kelvin whose
/// zero is 273.15 K (SI Brochure, BIPM, 9th edition, 2019); a degree
/// Fahrenheit and a degree Rankine are exactly 5/9 kelvin, water freezing at
/// 32 °F and 491.67 °R (NIST SP 811, Appendix B).
///
/// A converted temperature is the one the textbook formula gives: 21 °C is
/// 69.8 °F, not 69.7999999999999.
///
/// ```dart
/// Temperature.of(value: 70, unit: TemperatureUnit.fahrenheit).inUnit(.celsius); // 21.1...
/// ```
enum TemperatureUnit implements ScaledUnit {
  /// The kelvin, the SI base unit, counted from absolute zero.
  kelvin(
    numerator: 1,
    denominator: 1,
    freezing: 273.15,
    absoluteZero: 0,
    symbol: 'K',
    names: ['K', 'kelvin', 'kelvins'],
  ),

  /// The degree Celsius, a kelvin, water freezing at 0 °C.
  celsius(
    numerator: 1,
    denominator: 1,
    freezing: 0,
    absoluteZero: -273.15,
    symbol: '°C',
    names: ['℃', 'degC', 'celsius', 'degree Celsius', 'degrees Celsius'],
  ),

  /// The degree Fahrenheit, 5/9 of a kelvin, water freezing at 32 °F.
  fahrenheit(
    numerator: 5,
    denominator: 9,
    freezing: 32,
    absoluteZero: -459.67,
    symbol: '°F',
    names: [
      '℉',
      'degF',
      'fahrenheit',
      'degree Fahrenheit',
      'degrees Fahrenheit',
    ],
  ),

  /// The degree Rankine, 5/9 of a kelvin, counted from absolute zero.
  rankine(
    numerator: 5,
    denominator: 9,
    freezing: 491.67,
    absoluteZero: 0,
    symbol: '°R',
    names: ['degR', 'rankine', 'degree Rankine', 'degrees Rankine'],
  );

  /// The size of a degree in kelvins, `numerator / denominator`.
  @override
  final double factor;

  /// The numerator of the size of a degree in kelvins: 5 for Fahrenheit.
  final int numerator;

  /// The denominator of the size of a degree in kelvins: 9 for Fahrenheit.
  final int denominator;

  /// What the scale reads where water freezes, 0 °C: 32 for Fahrenheit.
  final double freezing;

  /// What the scale reads at absolute zero, the lowest reading it has:
  /// -273.15 for Celsius.
  final double absoluteZero;
  @override
  final String symbol;
  @override
  final List<String> names;

  /// A scale whose degree is [numerator] / [denominator] kelvin, reading
  /// [freezing] at 0 °C and [absoluteZero] at 0 K, written [symbol] and read
  /// by [names].
  const TemperatureUnit({
    required this.numerator,
    required this.denominator,
    required this.freezing,
    required this.absoluteZero,
    required this.symbol,
    required this.names,
  }) : factor = numerator / denominator;
}
