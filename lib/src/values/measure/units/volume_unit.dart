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

/// A unit of volume, a fixed multiple of the liter.
///
/// The liter is exactly a cubic decimeter (SI Brochure, BIPM, 9th edition,
/// 2019). The US customary units follow from the US gallon of exactly 231 cubic
/// inches, 3.785411784 liters, and the imperial ones from the imperial gallon
/// of exactly 4.54609 liters (UK Weights and Measures Act 1985), as NIST
/// Handbook 44, Appendix C, lists them. A US gallon and an imperial gallon
/// differ by a fifth, so each has its own value. The base unit is the liter
/// rather than the cubic meter, so that the units people use, liters,
/// milliliters and gallons, convert with factors a `double` holds closely.
///
/// ```dart
/// Volume.of(value: 3, unit: VolumeUnit.gallonImperial);
/// ```
enum VolumeUnit implements ScaledUnit {
  /// A milliliter, a thousandth of a liter.
  milliliter(
    factor: 1e-3,
    symbol: 'mL',
    names: ['ml', 'milliliter', 'milliliters', 'millilitre', 'millilitres'],
  ),

  /// A centiliter, a hundredth of a liter.
  centiliter(
    factor: 1e-2,
    symbol: 'cL',
    names: ['cl', 'centiliter', 'centiliters', 'centilitre', 'centilitres'],
  ),

  /// A deciliter, a tenth of a liter.
  deciliter(
    factor: 0.1,
    symbol: 'dL',
    names: ['dl', 'deciliter', 'deciliters', 'decilitre', 'decilitres'],
  ),

  /// A liter, a cubic decimeter.
  liter(
    factor: 1,
    symbol: 'L',
    names: ['l', 'ℓ', 'liter', 'liters', 'litre', 'litres'],
  ),

  /// A cubic centimeter, a milliliter.
  cubicCentimeter(
    factor: 1e-3,
    symbol: 'cm³',
    names: ['cm3', 'cc', 'cubic centimeter', 'cubic centimeters'],
  ),

  /// A cubic meter, the coherent SI unit of volume, 1000 liters.
  cubicMeter(
    factor: 1000,
    symbol: 'm³',
    names: ['m3', 'cubic meter', 'cubic meters', 'cubic metre', 'cubic metres'],
  ),

  /// A cubic inch, exactly 16.387064 milliliters.
  cubicInch(
    factor: 0.016387064,
    symbol: 'in³',
    names: ['in3', 'cu in', 'cubic inch', 'cubic inches'],
  ),

  /// A cubic foot, exactly 28.316846592 liters.
  cubicFoot(
    factor: 28.316846592,
    symbol: 'ft³',
    names: ['ft3', 'cu ft', 'cubic foot', 'cubic feet'],
  ),

  /// A US teaspoon, a sixth of a US fluid ounce.
  teaspoonUs(
    factor: 4.92892159375e-3,
    symbol: 'tsp',
    names: ['teaspoon', 'teaspoons'],
  ),

  /// A US tablespoon, half a US fluid ounce.
  tablespoonUs(
    factor: 0.01478676478125,
    symbol: 'tbsp',
    names: ['tablespoon', 'tablespoons'],
  ),

  /// A US fluid ounce, a 128th of a US gallon.
  fluidOunceUs(
    factor: 0.0295735295625,
    symbol: 'fl oz',
    names: ['US fl oz', 'fluid ounce', 'fluid ounces'],
  ),

  /// A US cup, 8 US fluid ounces.
  cupUs(factor: 0.2365882365, symbol: 'cup', names: ['cups']),

  /// A US liquid pint, an eighth of a US gallon.
  pintUs(factor: 0.473176473, symbol: 'pt', names: ['US pt', 'pint', 'pints']),

  /// A US liquid quart, a quarter of a US gallon.
  quartUs(
    factor: 0.946352946,
    symbol: 'qt',
    names: ['US qt', 'quart', 'quarts'],
  ),

  /// A US gallon, exactly 231 cubic inches.
  gallonUs(
    factor: 3.785411784,
    symbol: 'gal',
    names: ['US gal', 'gallon', 'gallons'],
  ),

  /// An imperial fluid ounce, a 160th of an imperial gallon.
  fluidOunceImperial(
    factor: 0.0284130625,
    symbol: 'imp fl oz',
    names: ['imperial fluid ounce', 'imperial fluid ounces'],
  ),

  /// An imperial pint, an eighth of an imperial gallon.
  pintImperial(
    factor: 0.56826125,
    symbol: 'imp pt',
    names: ['imperial pint', 'imperial pints'],
  ),

  /// An imperial quart, a quarter of an imperial gallon.
  quartImperial(
    factor: 1.1365225,
    symbol: 'imp qt',
    names: ['imperial quart', 'imperial quarts'],
  ),

  /// An imperial gallon, exactly 4.54609 liters.
  gallonImperial(
    factor: 4.54609,
    symbol: 'imp gal',
    names: ['imperial gallon', 'imperial gallons'],
  );

  @override
  final double factor;
  @override
  final String symbol;
  @override
  final List<String> names;

  /// A unit of [factor] liters, written [symbol] and read by [names].
  const VolumeUnit({
    required this.factor,
    required this.symbol,
    required this.names,
  });
}
