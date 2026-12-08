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

/// A unit `Format.unit.format` can write in the language of the app.
///
/// Use it when you hold a plain number in a known unit rather than a
/// measure of `measure`; the number gets the word and the plural form of
/// the language:
///
/// ```dart
/// Format.unit.format(value: 3, unit: .hour, style: .long); // 3 heures, 3 Stunden
/// ```
///
/// A kilobyte is 1000 bytes, as phones and `DataSize.parse` count it.
enum MeasureUnit {
  /// A second of time.
  second,

  /// A minute of time.
  minute,

  /// An hour of time.
  hour,

  /// A day of 24 hours.
  day,

  /// A week of 7 days.
  week,

  /// A month, as a duration.
  month,

  /// A year, as a duration.
  year,

  /// A byte of data.
  byte,

  /// A kilobyte of data.
  kilobyte,

  /// A megabyte of data.
  megabyte,

  /// A gigabyte of data.
  gigabyte,

  /// A terabyte of data.
  terabyte,

  /// A petabyte of data.
  petabyte,

  /// A meter.
  meter,

  /// A kilometer, 1000 meters.
  kilometer,

  /// A foot, 0.3048 meter.
  foot,

  /// A mile, 1609.344 meters.
  mile,

  /// A gram.
  gram,

  /// A kilogram, 1000 grams.
  kilogram,

  /// An ounce, 28.349523125 grams.
  ounce,

  /// A pound, 453.59237 grams.
  pound,

  /// A degree Celsius.
  celsius,

  /// A degree Fahrenheit.
  fahrenheit,

  /// A kilometer per hour.
  kilometerPerHour,

  /// A mile per hour.
  milePerHour,

  /// A milliliter, a thousandth of a liter.
  milliliter,

  /// A liter.
  liter,

  /// A cubic meter, 1000 liters.
  cubicMeter,

  /// A US fluid ounce, a 128th of a US gallon.
  fluidOunce,

  /// A US gallon, 3.785411784 liters.
  gallon,

  /// An imperial fluid ounce, a 160th of an imperial gallon.
  fluidOunceImperial,

  /// An imperial gallon, 4.54609 liters.
  gallonImperial,

  /// A square meter.
  squareMeter,

  /// A hectare, 10000 square meters.
  hectare,

  /// A square kilometer, 100 hectares.
  squareKilometer,

  /// A square foot, 0.09290304 square meter.
  squareFoot,

  /// An acre, 43560 square feet.
  acre,

  /// A square mile, 640 acres.
  squareMile,
}
