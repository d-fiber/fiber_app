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

/// A unit of energy, a fixed multiple of the joule.
///
/// The joule and the watt hour (exactly 3600 joules) come from the SI Brochure
/// (BIPM, 9th edition, 2019). The calorie is the thermochemical one, exactly
/// 4.184 joules, the one food labels count in kilocalories, and the British
/// thermal unit is the International Table one, exactly 1055.05585262 joules,
/// as NIST SP 811, Appendix B, lists them.
///
/// ```dart
/// Energy.of(value: 3, unit: EnergyUnit.britishThermalUnit);
/// ```
enum EnergyUnit implements ScaledUnit {
  /// A joule, the SI unit of energy.
  joule(factor: 1, symbol: 'J', names: ['joule', 'joules']),

  /// A kilojoule, 1000 joules.
  kilojoule(factor: 1000, symbol: 'kJ', names: ['kilojoule', 'kilojoules']),

  /// A megajoule, a million joules.
  megajoule(factor: 1000000, symbol: 'MJ', names: ['megajoule', 'megajoules']),

  /// A watt hour, exactly 3600 joules.
  wattHour(
    factor: 3600,
    symbol: 'Wh',
    names: ['watt hour', 'watt hours', 'watt-hour', 'watt-hours'],
  ),

  /// A kilowatt hour, exactly 3.6 megajoules.
  kilowattHour(
    factor: 3600000,
    symbol: 'kWh',
    names: [
      'kilowatt hour',
      'kilowatt hours',
      'kilowatt-hour',
      'kilowatt-hours',
    ],
  ),

  /// A thermochemical calorie, exactly 4.184 joules.
  calorie(factor: 4.184, symbol: 'cal', names: ['calorie', 'calories']),

  /// A kilocalorie, the calorie of food labels, exactly 4184 joules.
  kilocalorie(
    factor: 4184,
    symbol: 'kcal',
    names: ['Cal', 'kilocalorie', 'kilocalories'],
  ),

  /// An International Table British thermal unit, exactly 1055.05585262 joules.
  britishThermalUnit(
    factor: 1055.05585262,
    symbol: 'BTU',
    names: ['Btu', 'British thermal unit', 'British thermal units'],
  );

  @override
  final double factor;
  @override
  final String symbol;
  @override
  final List<String> names;

  /// A unit of [factor] joules, written [symbol] and read by [names].
  const EnergyUnit({
    required this.factor,
    required this.symbol,
    required this.names,
  });
}
