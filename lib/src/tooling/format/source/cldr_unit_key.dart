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

/// The key CLDR gives a unit among its units.
@internal
extension CldrUnitKeyExtension on MeasureUnit {
  /// The key of this unit in the CLDR files, such as `duration-hour`.
  ///
  /// The switch covers every [MeasureUnit], so a unit added to the enum does
  /// not compile here until it has its key.
  String get cldrKey => switch (this) {
    .second => 'duration-second',
    .minute => 'duration-minute',
    .hour => 'duration-hour',
    .day => 'duration-day',
    .week => 'duration-week',
    .month => 'duration-month',
    .year => 'duration-year',
    .byte => 'digital-byte',
    .kilobyte => 'digital-kilobyte',
    .megabyte => 'digital-megabyte',
    .gigabyte => 'digital-gigabyte',
    .terabyte => 'digital-terabyte',
    .petabyte => 'digital-petabyte',
    .meter => 'length-meter',
    .kilometer => 'length-kilometer',
    .foot => 'length-foot',
    .mile => 'length-mile',
    .gram => 'mass-gram',
    .kilogram => 'mass-kilogram',
    .ounce => 'mass-ounce',
    .pound => 'mass-pound',
    .celsius => 'temperature-celsius',
    .fahrenheit => 'temperature-fahrenheit',
    .kilometerPerHour => 'speed-kilometer-per-hour',
    .milePerHour => 'speed-mile-per-hour',
    .milliliter => 'volume-milliliter',
    .liter => 'volume-liter',
    .cubicMeter => 'volume-cubic-meter',
    .fluidOunce => 'volume-fluid-ounce',
    .gallon => 'volume-gallon',
    .fluidOunceImperial => 'volume-fluid-ounce-imperial',
    .gallonImperial => 'volume-gallon-imperial',
    .squareMeter => 'area-square-meter',
    .hectare => 'area-hectare',
    .squareKilometer => 'area-square-kilometer',
    .squareFoot => 'area-square-foot',
    .acre => 'area-acre',
    .squareMile => 'area-square-mile',
  };
}
