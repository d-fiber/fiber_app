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

import 'package:fiber_app/src/values/format/units/measure_unit.dart';
import 'package:meta/meta.dart';

/// A set of regions `unit_preferences.g.dart` declares: the regions whose
/// first unit for one usage of one quantity, among the units of
/// [MeasureUnit], is one of [units].
///
/// The unit preferences of CLDR are read rather than its measurement
/// systems, since `measurementData.json` files Liberia under the US system
/// and Myanmar under the UK one while their unit preferences are metric.
@internal
enum RegionPreference {
  /// The regions that measure lengths in feet and miles.
  imperialLength(
    constant: 'imperialLengthRegions',
    measures: 'lengths',
    category: 'length',
    usage: 'default',
    units: {MeasureUnit.foot, MeasureUnit.mile},
  ),

  /// The regions that weigh in ounces and pounds.
  imperialMass(
    constant: 'imperialMassRegions',
    measures: 'masses',
    category: 'mass',
    usage: 'default',
    units: {MeasureUnit.ounce, MeasureUnit.pound},
  ),

  /// The regions that measure speeds in miles per hour.
  imperialSpeed(
    constant: 'imperialSpeedRegions',
    measures: 'speeds',
    category: 'speed',
    usage: 'default',
    units: {MeasureUnit.milePerHour},
  ),

  /// The regions that measure fluids in fluid ounces and gallons.
  imperialVolume(
    constant: 'imperialVolumeRegions',
    measures: 'fluid volumes',
    category: 'volume',
    usage: 'fluid',
    units: {
      MeasureUnit.fluidOunce,
      MeasureUnit.gallon,
      MeasureUnit.fluidOunceImperial,
      MeasureUnit.gallonImperial,
    },
  ),

  /// The regions that measure areas in square feet, acres and square miles.
  imperialArea(
    constant: 'imperialAreaRegions',
    measures: 'areas',
    category: 'area',
    usage: 'default',
    units: {MeasureUnit.squareFoot, MeasureUnit.acre, MeasureUnit.squareMile},
  ),

  /// The regions whose gallon is the imperial one.
  imperialGallon(
    constant: 'imperialGallonRegions',
    measures: 'fluid volumes',
    category: 'volume',
    usage: 'fluid',
    units: {MeasureUnit.fluidOunceImperial, MeasureUnit.gallonImperial},
  ),

  /// The regions that give the weather in degrees Fahrenheit.
  fahrenheit(
    constant: 'fahrenheitRegions',
    measures: 'weather temperatures',
    category: 'temperature',
    usage: 'weather',
    units: {MeasureUnit.fahrenheit},
  );

  /// The name of the generated set.
  final String constant;

  /// What the regions measure in [units], for the comment of the set, such
  /// as `fluid volumes`.
  final String measures;

  /// The quantity of the preferences, such as `length`.
  final String category;

  /// The usage of the preferences, such as `default` or `weather`.
  final String usage;

  /// The units whose preference puts a region in the set.
  final Set<MeasureUnit> units;

  /// The set named [constant], of the regions that measure [measures] of
  /// the [category] and [usage] of CLDR in one of [units].
  const RegionPreference({
    required this.constant,
    required this.measures,
    required this.category,
    required this.usage,
    required this.units,
  });
}
