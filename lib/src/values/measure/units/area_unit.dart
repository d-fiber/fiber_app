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

/// A unit of area, a fixed multiple of the square meter.
///
/// The metric units come from the SI Brochure (BIPM, 9th edition, 2019), the
/// hectare being 10000 square meters. The other units are the squares of the
/// inch, the foot, the yard and the mile of 1959, and the acre is exactly 4840
/// square yards, as NIST Handbook 44, Appendix C, lists them.
///
/// ```dart
/// Area.of(value: 3, unit: AreaUnit.squareMile);
/// ```
enum AreaUnit implements ScaledUnit {
  /// A square millimeter.
  squareMillimeter(
    factor: 1e-6,
    symbol: 'mm²',
    names: ['mm2', 'square millimeter', 'square millimeters'],
  ),

  /// A square centimeter.
  squareCentimeter(
    factor: 1e-4,
    symbol: 'cm²',
    names: ['cm2', 'square centimeter', 'square centimeters'],
  ),

  /// A square meter, the SI unit of area.
  squareMeter(
    factor: 1,
    symbol: 'm²',
    names: [
      'm2',
      'sqm',
      'square meter',
      'square meters',
      'square metre',
      'square metres',
    ],
  ),

  /// A hectare, 10000 square meters.
  hectare(factor: 10000, symbol: 'ha', names: ['hectare', 'hectares']),

  /// A square kilometer.
  squareKilometer(
    factor: 1000000,
    symbol: 'km²',
    names: ['km2', 'square kilometer', 'square kilometers'],
  ),

  /// A square inch, exactly 6.4516 square centimeters.
  squareInch(
    factor: 6.4516e-4,
    symbol: 'in²',
    names: ['in2', 'sq in', 'square inch', 'square inches'],
  ),

  /// A square foot, exactly 0.09290304 square meter.
  squareFoot(
    factor: 0.09290304,
    symbol: 'ft²',
    names: ['ft2', 'sq ft', 'square foot', 'square feet'],
  ),

  /// A square yard, exactly 0.83612736 square meter.
  squareYard(
    factor: 0.83612736,
    symbol: 'yd²',
    names: ['yd2', 'sq yd', 'square yard', 'square yards'],
  ),

  /// An acre, 4840 square yards, exactly 4046.8564224 square meters.
  acre(factor: 4046.8564224, symbol: 'ac', names: ['acre', 'acres']),

  /// A square mile, 640 acres.
  squareMile(
    factor: 2589988.110336,
    symbol: 'mi²',
    names: ['mi2', 'sq mi', 'square mile', 'square miles'],
  );

  @override
  final double factor;
  @override
  final String symbol;
  @override
  final List<String> names;

  /// A unit of [factor] square meters, written [symbol] and read by [names].
  const AreaUnit({
    required this.factor,
    required this.symbol,
    required this.names,
  });
}
