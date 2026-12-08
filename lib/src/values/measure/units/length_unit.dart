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

/// A unit of length, a fixed multiple of the meter.
///
/// The metric units come from the SI Brochure (BIPM, 9th edition, 2019). The
/// inch, the foot, the yard and the mile are those of the International Yard
/// and Pound Agreement of 1959 (the yard is exactly 0.9144 meter), as NIST
/// Handbook 44, Appendix C, lists them; the nautical mile is exactly 1852
/// meters.
///
/// ```dart
/// Length.of(value: 3, unit: LengthUnit.nauticalMile);
/// ```
enum LengthUnit implements ScaledUnit {
  /// A nanometer, a billionth of a meter.
  nanometer(
    factor: 1e-9,
    symbol: 'nm',
    names: ['nanometer', 'nanometers', 'nanometre', 'nanometres'],
  ),

  /// A micrometer, a millionth of a meter.
  micrometer(
    factor: 1e-6,
    symbol: 'µm',
    names: [
      'μm',
      'um',
      'micrometer',
      'micrometers',
      'micrometre',
      'micrometres',
      'micron',
      'microns',
    ],
  ),

  /// A millimeter, a thousandth of a meter.
  millimeter(
    factor: 1e-3,
    symbol: 'mm',
    names: ['millimeter', 'millimeters', 'millimetre', 'millimetres'],
  ),

  /// A centimeter, a hundredth of a meter.
  centimeter(
    factor: 1e-2,
    symbol: 'cm',
    names: ['centimeter', 'centimeters', 'centimetre', 'centimetres'],
  ),

  /// A meter, the SI base unit of length.
  meter(factor: 1, symbol: 'm', names: ['meter', 'meters', 'metre', 'metres']),

  /// A kilometer, 1000 meters.
  kilometer(
    factor: 1000,
    symbol: 'km',
    names: ['kilometer', 'kilometers', 'kilometre', 'kilometres'],
  ),

  /// An inch, exactly 0.0254 meter.
  inch(factor: 0.0254, symbol: 'in', names: ['"', '″', 'inch', 'inches']),

  /// A foot, 12 inches, exactly 0.3048 meter.
  foot(factor: 0.3048, symbol: 'ft', names: ["'", '′', 'foot', 'feet']),

  /// A yard, 3 feet, exactly 0.9144 meter.
  yard(factor: 0.9144, symbol: 'yd', names: ['yard', 'yards']),

  /// A statute mile, 1760 yards, exactly 1609.344 meters.
  mile(factor: 1609.344, symbol: 'mi', names: ['mile', 'miles']),

  /// A nautical mile, exactly 1852 meters.
  nauticalMile(
    factor: 1852,
    symbol: 'nmi',
    names: ['NM', 'nautical mile', 'nautical miles'],
  );

  @override
  final double factor;
  @override
  final String symbol;
  @override
  final List<String> names;

  /// A unit of [factor] meters, written [symbol] and read by [names].
  const LengthUnit({
    required this.factor,
    required this.symbol,
    required this.names,
  });
}
