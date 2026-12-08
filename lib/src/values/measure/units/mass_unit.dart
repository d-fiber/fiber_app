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

/// A unit of mass, a fixed multiple of the kilogram.
///
/// The metric units come from the SI Brochure (BIPM, 9th edition, 2019). The
/// pound is exactly 0.45359237 kilogram by the International Yard and Pound
/// Agreement of 1959, and the ounce, the stone and the tons follow from it, as
/// NIST Handbook 44, Appendix C, lists them: the US short ton is 2000 pounds
/// and the imperial long ton 2240 pounds.
///
/// ```dart
/// Mass.of(value: 3, unit: MassUnit.longTon);
/// ```
enum MassUnit implements ScaledUnit {
  /// A microgram, a millionth of a gram.
  microgram(
    factor: 1e-9,
    symbol: 'µg',
    names: ['μg', 'ug', 'mcg', 'microgram', 'micrograms'],
  ),

  /// A milligram, a thousandth of a gram.
  milligram(factor: 1e-6, symbol: 'mg', names: ['milligram', 'milligrams']),

  /// A gram, a thousandth of a kilogram.
  gram(
    factor: 1e-3,
    symbol: 'g',
    names: ['gram', 'grams', 'gramme', 'grammes'],
  ),

  /// A kilogram, the SI base unit of mass.
  kilogram(
    factor: 1,
    symbol: 'kg',
    names: ['kilogram', 'kilograms', 'kilogramme', 'kilogrammes'],
  ),

  /// A metric tonne, 1000 kilograms.
  tonne(
    factor: 1000,
    symbol: 't',
    names: ['tonne', 'tonnes', 'metric ton', 'metric tons'],
  ),

  /// An avoirdupois ounce, a sixteenth of a pound, exactly 28.349523125 grams.
  ounce(factor: 0.028349523125, symbol: 'oz', names: ['ounce', 'ounces']),

  /// An avoirdupois pound, exactly 0.45359237 kilogram.
  pound(factor: 0.45359237, symbol: 'lb', names: ['lbs', 'pound', 'pounds']),

  /// A stone, 14 pounds, exactly 6.35029318 kilograms.
  stone(factor: 6.35029318, symbol: 'st', names: ['stone', 'stones']),

  /// A US short ton, 2000 pounds, exactly 907.18474 kilograms.
  shortTon(
    factor: 907.18474,
    symbol: 'sh tn',
    names: ['short ton', 'short tons', 'US ton', 'US tons'],
  ),

  /// An imperial long ton, 2240 pounds, exactly 1016.0469088 kilograms.
  longTon(
    factor: 1016.0469088,
    symbol: 'long tn',
    names: ['long ton', 'long tons', 'imperial ton', 'imperial tons'],
  );

  @override
  final double factor;
  @override
  final String symbol;
  @override
  final List<String> names;

  /// A unit of [factor] kilograms, written [symbol] and read by [names].
  const MassUnit({
    required this.factor,
    required this.symbol,
    required this.names,
  });
}
