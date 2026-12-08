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

/// A unit of pressure, a fixed multiple of the pascal.
///
/// The pascal, the bar (exactly 100000 pascals) and the standard atmosphere
/// (exactly 101325 pascals) come from the SI Brochure (BIPM, 9th edition,
/// 2019). The millimeter and the inch of mercury are the conventional ones, a
/// column of mercury of density 13595.1 kg/m³ under standard gravity, and the
/// pound per square inch is a pound-force of 0.45359237 kg times 9.80665 m/s²
/// over a square inch, as NIST SP 811, Appendix B, lists them.
///
/// ```dart
/// Pressure.of(value: 3, unit: PressureUnit.poundPerSquareInch);
/// ```
enum PressureUnit implements ScaledUnit {
  /// A pascal, the SI unit of pressure.
  pascal(factor: 1, symbol: 'Pa', names: ['pascal', 'pascals']),

  /// A hectopascal, 100 pascals, the unit of weather maps.
  hectopascal(
    factor: 100,
    symbol: 'hPa',
    names: ['hectopascal', 'hectopascals'],
  ),

  /// A kilopascal, 1000 pascals.
  kilopascal(factor: 1000, symbol: 'kPa', names: ['kilopascal', 'kilopascals']),

  /// A megapascal, a million pascals.
  megapascal(
    factor: 1000000,
    symbol: 'MPa',
    names: ['megapascal', 'megapascals'],
  ),

  /// A millibar, 100 pascals.
  millibar(factor: 100, symbol: 'mbar', names: ['millibar', 'millibars']),

  /// A bar, exactly 100000 pascals.
  bar(factor: 100000, symbol: 'bar', names: ['bars']),

  /// A standard atmosphere, exactly 101325 pascals.
  atmosphere(
    factor: 101325,
    symbol: 'atm',
    names: ['atmosphere', 'atmospheres'],
  ),

  /// A conventional millimeter of mercury, exactly 133.322387415 pascals.
  millimeterOfMercury(
    factor: 133.322387415,
    symbol: 'mmHg',
    names: ['millimeter of mercury', 'millimeters of mercury'],
  ),

  /// A conventional inch of mercury, about 3386.39 pascals.
  inchOfMercury(
    factor: 13595.1 * 9.80665 * 0.0254,
    symbol: 'inHg',
    names: ['inch of mercury', 'inches of mercury'],
  ),

  /// A pound-force per square inch, about 6894.76 pascals.
  poundPerSquareInch(
    factor: 0.45359237 * 9.80665 / 6.4516e-4,
    symbol: 'psi',
    names: ['pound per square inch', 'pounds per square inch'],
  );

  @override
  final double factor;
  @override
  final String symbol;
  @override
  final List<String> names;

  /// A unit of [factor] pascals, written [symbol] and read by [names].
  const PressureUnit({
    required this.factor,
    required this.symbol,
    required this.names,
  });
}
