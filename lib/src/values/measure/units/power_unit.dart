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

/// A unit of power, a fixed multiple of the watt.
///
/// The watt comes from the SI Brochure (BIPM, 9th edition, 2019). The
/// mechanical horsepower is exactly 550 foot pound-force per second and the
/// metric horsepower exactly 75 kilogram-force meters per second, both under
/// standard gravity, as NIST SP 811, Appendix B, lists them.
///
/// ```dart
/// Power.of(value: 3, unit: PowerUnit.metricHorsepower);
/// ```
enum PowerUnit implements ScaledUnit {
  /// A watt, the SI unit of power.
  watt(factor: 1, symbol: 'W', names: ['watt', 'watts']),

  /// A kilowatt, 1000 watts.
  kilowatt(factor: 1000, symbol: 'kW', names: ['kilowatt', 'kilowatts']),

  /// A megawatt, a million watts.
  megawatt(factor: 1000000, symbol: 'MW', names: ['megawatt', 'megawatts']),

  /// A mechanical horsepower, about 745.7 watts.
  horsepower(
    factor: 550 * 0.3048 * 0.45359237 * 9.80665,
    symbol: 'hp',
    names: ['horsepower'],
  ),

  /// A metric horsepower, exactly 735.49875 watts.
  metricHorsepower(
    factor: 75 * 9.80665,
    symbol: 'PS',
    names: ['CV', 'metric horsepower'],
  );

  @override
  final double factor;
  @override
  final String symbol;
  @override
  final List<String> names;

  /// A unit of [factor] watts, written [symbol] and read by [names].
  const PowerUnit({
    required this.factor,
    required this.symbol,
    required this.names,
  });
}
