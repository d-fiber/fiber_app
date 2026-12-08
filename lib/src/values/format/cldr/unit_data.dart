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

import 'package:fiber_app/src/values/format/cldr/by_style.dart';
import 'package:fiber_app/src/values/format/cldr/plural_forms.dart';
import 'package:fiber_app/src/values/format/units/measure_unit.dart';
import 'package:meta/meta.dart';

/// The unit patterns of one language, for each [MeasureUnit] in the three
/// styles, from the units of Unicode CLDR: `{0} heure` and `{0} heures`,
/// `{0} h`.
@immutable
final class UnitData {
  /// The patterns of a second of time.
  final ByStyle<PluralForms> second;

  /// The patterns of a minute of time.
  final ByStyle<PluralForms> minute;

  /// The patterns of an hour of time.
  final ByStyle<PluralForms> hour;

  /// The patterns of a day.
  final ByStyle<PluralForms> day;

  /// The patterns of a week.
  final ByStyle<PluralForms> week;

  /// The patterns of a month, as a duration.
  final ByStyle<PluralForms> month;

  /// The patterns of a year, as a duration.
  final ByStyle<PluralForms> year;

  /// The patterns of a byte.
  final ByStyle<PluralForms> byte;

  /// The patterns of a kilobyte.
  final ByStyle<PluralForms> kilobyte;

  /// The patterns of a megabyte.
  final ByStyle<PluralForms> megabyte;

  /// The patterns of a gigabyte.
  final ByStyle<PluralForms> gigabyte;

  /// The patterns of a terabyte.
  final ByStyle<PluralForms> terabyte;

  /// The patterns of a petabyte.
  final ByStyle<PluralForms> petabyte;

  /// The patterns of a meter.
  final ByStyle<PluralForms> meter;

  /// The patterns of a kilometer.
  final ByStyle<PluralForms> kilometer;

  /// The patterns of a foot.
  final ByStyle<PluralForms> foot;

  /// The patterns of a mile.
  final ByStyle<PluralForms> mile;

  /// The patterns of a gram.
  final ByStyle<PluralForms> gram;

  /// The patterns of a kilogram.
  final ByStyle<PluralForms> kilogram;

  /// The patterns of an ounce.
  final ByStyle<PluralForms> ounce;

  /// The patterns of a pound.
  final ByStyle<PluralForms> pound;

  /// The patterns of a degree Celsius.
  final ByStyle<PluralForms> celsius;

  /// The patterns of a degree Fahrenheit.
  final ByStyle<PluralForms> fahrenheit;

  /// The patterns of a kilometer per hour.
  final ByStyle<PluralForms> kilometerPerHour;

  /// The patterns of a mile per hour.
  final ByStyle<PluralForms> milePerHour;

  /// The patterns of a milliliter.
  final ByStyle<PluralForms> milliliter;

  /// The patterns of a liter.
  final ByStyle<PluralForms> liter;

  /// The patterns of a cubic meter.
  final ByStyle<PluralForms> cubicMeter;

  /// The patterns of a US fluid ounce.
  final ByStyle<PluralForms> fluidOunce;

  /// The patterns of a US gallon.
  final ByStyle<PluralForms> gallon;

  /// The patterns of an imperial fluid ounce.
  final ByStyle<PluralForms> fluidOunceImperial;

  /// The patterns of an imperial gallon.
  final ByStyle<PluralForms> gallonImperial;

  /// The patterns of a square meter.
  final ByStyle<PluralForms> squareMeter;

  /// The patterns of a hectare.
  final ByStyle<PluralForms> hectare;

  /// The patterns of a square kilometer.
  final ByStyle<PluralForms> squareKilometer;

  /// The patterns of a square foot.
  final ByStyle<PluralForms> squareFoot;

  /// The patterns of an acre.
  final ByStyle<PluralForms> acre;

  /// The patterns of a square mile.
  final ByStyle<PluralForms> squareMile;

  /// The patterns of every unit.
  const UnitData({
    required this.second,
    required this.minute,
    required this.hour,
    required this.day,
    required this.week,
    required this.month,
    required this.year,
    required this.byte,
    required this.kilobyte,
    required this.megabyte,
    required this.gigabyte,
    required this.terabyte,
    required this.petabyte,
    required this.meter,
    required this.kilometer,
    required this.foot,
    required this.mile,
    required this.gram,
    required this.kilogram,
    required this.ounce,
    required this.pound,
    required this.celsius,
    required this.fahrenheit,
    required this.kilometerPerHour,
    required this.milePerHour,
    required this.milliliter,
    required this.liter,
    required this.cubicMeter,
    required this.fluidOunce,
    required this.gallon,
    required this.fluidOunceImperial,
    required this.gallonImperial,
    required this.squareMeter,
    required this.hectare,
    required this.squareKilometer,
    required this.squareFoot,
    required this.acre,
    required this.squareMile,
  });

  /// The patterns of [unit].
  ByStyle<PluralForms> of(MeasureUnit unit) => switch (unit) {
    .second => second,
    .minute => minute,
    .hour => hour,
    .day => day,
    .week => week,
    .month => month,
    .year => year,
    .byte => byte,
    .kilobyte => kilobyte,
    .megabyte => megabyte,
    .gigabyte => gigabyte,
    .terabyte => terabyte,
    .petabyte => petabyte,
    .meter => meter,
    .kilometer => kilometer,
    .foot => foot,
    .mile => mile,
    .gram => gram,
    .kilogram => kilogram,
    .ounce => ounce,
    .pound => pound,
    .celsius => celsius,
    .fahrenheit => fahrenheit,
    .kilometerPerHour => kilometerPerHour,
    .milePerHour => milePerHour,
    .milliliter => milliliter,
    .liter => liter,
    .cubicMeter => cubicMeter,
    .fluidOunce => fluidOunce,
    .gallon => gallon,
    .fluidOunceImperial => fluidOunceImperial,
    .gallonImperial => gallonImperial,
    .squareMeter => squareMeter,
    .hectare => hectare,
    .squareKilometer => squareKilometer,
    .squareFoot => squareFoot,
    .acre => acre,
    .squareMile => squareMile,
  };
}
