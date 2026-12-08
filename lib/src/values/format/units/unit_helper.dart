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

import 'package:fiber_app/src/values/format/cldr/unit_preferences.g.dart';
import 'package:fiber_app/src/values/format/errors/format_error.dart';
import 'package:fiber_app/src/values/format/format_style.dart';
import 'package:fiber_app/src/values/format/language/format_language.dart';
import 'package:fiber_app/src/values/format/numbers/decimal_digits.dart';
import 'package:fiber_app/src/values/format/numbers/number_format_writing.dart';
import 'package:fiber_app/src/values/format/numbers/number_limits.dart';
import 'package:fiber_app/src/values/format/units/measure_unit.dart';
import 'package:fiber_app/src/values/format/units/temperature_scale.dart';
import 'package:fiber_app/src/values/format/units/unit_quantity.dart';
import 'package:fiber_app/src/values/format/units/unit_rung.dart';
import 'package:fiber_app/src/values/format/units/unit_system.dart';
import 'package:fiber_app/src/values/measure/quantities/area.dart';
import 'package:fiber_app/src/values/measure/quantities/data_size.dart';
import 'package:fiber_app/src/values/measure/quantities/length.dart';
import 'package:fiber_app/src/values/measure/quantities/mass.dart';
import 'package:fiber_app/src/values/measure/quantities/speed.dart';
import 'package:fiber_app/src/values/measure/quantities/temperature.dart';
import 'package:fiber_app/src/values/measure/quantities/volume.dart';
import 'package:meta/meta.dart';

/// Measures written as the language of the app writes them: the
/// `DataSize`, `Length`, `Mass`, `Temperature`, `Speed`, `Volume` and `Area`
/// of `measure`.
///
/// Use it, through `Format.unit`, for a file size, a distance, a weight or a
/// temperature. You keep the measure in any unit; each method picks the
/// unit that reads best (`1,3 km` rather than `1250 m`) in the system of
/// the region of the language, miles in the United States and kilometers in
/// France, unless a call names a system.
///
/// Every method takes a [FormatStyle], short by default: French writes
/// `1,5 Mo` in the short style and `1,5 mégaoctets` in the long one.
///
/// ```dart
/// Format.unit.fileSize(size: DataSize.bytes(1500000));     // 1,5 Mo
/// Format.unit.distance(length: Length.meters(1250));          // 1,3 km
/// Format.unit.temperature(temperature: Temperature.celsius(21.4)); // 21 °C
/// Format.unit.volume(volume: Volume.milliliters(330));        // 330 ml
/// Format.unit.area(area: Area.squareMeters(52));            // 52 m²
/// Format.unit.format(value: 3, unit: .hour, style: .long); // 3 heures
/// ```
final class UnitHelper {
  /// The language the measures are written in.
  @internal
  final FormatLanguage language;
  static const List<MeasureUnit> _sizes = [
    .byte,
    .kilobyte,
    .megabyte,
    .gigabyte,
    .terabyte,
    .petabyte,
  ];
  static const int _bytesPerKilobyte = 1000;
  static const int _metersPerKilometer = 1000;
  static const int _gramsPerKilogram = 1000;
  static const double _shortestMiles = 0.1;
  static const int _ouncesPerPound = 16;
  static const int _millilitersPerLiter = 1000;
  static const int _litersPerCubicMeter = 1000;
  static const int _squareMetersPerHectare = 10000;
  static const int _hectaresPerSquareKilometer = 100;
  static const int _squareFeetPerAcre = 43560;
  static const int _acresPerSquareMile = 640;
  static const int _fluidOuncesPerUsGallon = 128;
  static const int _fluidOuncesPerImperialGallon = 160;

  /// Measures in [language]. An app reads it from `Format.unit` or
  /// `Format.languageOf(Language.fr).unit` and never builds one.
  @internal
  const UnitHelper(this.language);

  /// [value] in [unit], rounded to [digits] decimals, with the plural form
  /// the language gives that written number: `format(value: 1, unit: .hour)`
  /// is `1 h`, `format(value: 2.5, unit: .kilometer, digits: 1, style: .long)`
  /// is `2,5 kilomètres`.
  ///
  /// The form follows the number as written, decimals included: English
  /// writes `1 mile` but `1.0 miles`. Pass `digits: 0` for the singular of a
  /// round number. Throws an [InvalidDigitsError] unless [digits] is between
  /// 0 and 15.
  String format({
    required num value,
    required MeasureUnit unit,
    FormatStyle style = .short,
    int digits = 0,
  }) {
    checkDigits(digits);
    final data = language.cldr;
    final forms = data.units.of(unit).of(style);
    final numbers = language.decimalFormatWith(digits);
    if (!value.isFinite || value.isBeyondInt) {
      final number = numbers.writeNumber(value: value, digits: digits);
      return forms.other.replaceAll('{0}', number);
    }
    final shown = value.withUnsignedZero(digits);
    return data.plural(
      forms: forms,
      number: numbers.format(shown),
      symbols: numbers.symbols,
      needsNumber: shown < 0,
    );
  }

  /// [size] in the largest unit that keeps the number at 1 or more once
  /// rounded, with [digits] decimals past the bytes: `o`, `ko`, `Mo` in
  /// French, `byte`, `kB`, `MB` in English.
  ///
  /// A kilobyte is 1000 bytes and a megabyte a million, as macOS, iOS and
  /// Android show sizes and as `DataSize.parse` reads them back: `1.5 MB` is
  /// 1500000 bytes both ways. The unit is chosen after rounding, so 999999
  /// bytes is `1.0 MB`, not `1,000.0 kB`. Throws an [InvalidDigitsError] unless [digits] is
  /// between 0 and 15.
  ///
  /// ```dart
  /// Format.unit.fileSize(size: DataSize.megabytes(1.5)); // 1,5 Mo
  /// Format.unit.fileSize(size: DataSize.mebibytes(1));   // 1,0 Mo, 1048576 bytes
  /// ```
  String fileSize({
    required DataSize size,
    FormatStyle style = .short,
    int digits = 1,
  }) {
    checkDigits(digits);
    var value = size.bytes.toDouble();
    var index = 0;
    while (index < _sizes.length - 1 &&
        roundedMagnitude(value: value, digits: index == 0 ? 0 : digits) >=
            _bytesPerKilobyte) {
      value /= _bytesPerKilobyte;
      index++;
    }
    return format(
      value: value,
      unit: _sizes[index],
      style: style,
      digits: index == 0 ? 0 : digits,
    );
  }

  /// [length] in meters under a kilometer and in kilometers past it, or in
  /// feet under a tenth of a mile and in miles past it for the imperial
  /// [system].
  ///
  /// Without [system], the system of the region of the language is used,
  /// as [UnitQuantity.length] gives it: miles in American and British
  /// English, kilometers in French and in Canadian English. The meters are
  /// rounded before the unit is chosen, so 999.6 meters is `1.0 km`, never
  /// `1,000 m`. Throws an [InvalidDigitsError] unless [digits] is between 0
  /// and 15.
  ///
  /// ```dart
  /// Format.unit.distance(length: Length.meters(1250)); // 1,3 km in French
  /// Format.unit.distance(length: Length.meters(1250)); // 0.8 mi in American English
  /// ```
  String distance({
    required Length length,
    UnitSystem? system,
    FormatStyle style = .short,
    int digits = 1,
  }) {
    checkDigits(digits);
    final chosen = system ?? UnitQuantity.length.systemOf(language.region);
    if (chosen == .imperial) {
      final miles = length.inUnit(.mile);
      return miles.abs() < _shortestMiles
          ? format(value: length.inUnit(.foot), unit: .foot, style: style)
          : format(value: miles, unit: .mile, style: style, digits: digits);
    }
    final meters = length.inUnit(.meter);
    return roundedMagnitude(value: meters, digits: 0) < _metersPerKilometer
        ? format(value: meters, unit: .meter, style: style)
        : format(
            value: length.inUnit(.kilometer),
            unit: .kilometer,
            style: style,
            digits: digits,
          );
  }

  /// [mass] in grams under a kilogram and in kilograms past it, or in
  /// ounces under a pound and in pounds past it for the imperial [system].
  ///
  /// Without [system], the system of the region of the language is used,
  /// as [UnitQuantity.mass] gives it. The smaller unit is rounded before
  /// the unit is chosen, so 999.6 grams is `1.0 kg` and 15.99 ounces
  /// `1.0 lb`. Throws an [InvalidDigitsError] unless [digits] is between 0
  /// and 15.
  ///
  /// ```dart
  /// Format.unit.weight(mass: Mass.grams(3480)); // 3,5 kg in French
  /// ```
  String weight({
    required Mass mass,
    UnitSystem? system,
    FormatStyle style = .short,
    int digits = 1,
  }) {
    checkDigits(digits);
    final chosen = system ?? UnitQuantity.mass.systemOf(language.region);
    if (chosen == .imperial) {
      final ounces = mass.inUnit(.ounce);
      return roundedMagnitude(value: ounces, digits: digits) < _ouncesPerPound
          ? format(value: ounces, unit: .ounce, style: style, digits: digits)
          : format(
              value: mass.inUnit(.pound),
              unit: .pound,
              style: style,
              digits: digits,
            );
    }
    final grams = mass.inUnit(.gram);
    return roundedMagnitude(value: grams, digits: 0) < _gramsPerKilogram
        ? format(value: grams, unit: .gram, style: style)
        : format(
            value: mass.inUnit(.kilogram),
            unit: .kilogram,
            style: style,
            digits: digits,
          );
  }

  /// [temperature] written in [scale]: `21 °C`, or `70 °F` once converted.
  ///
  /// Without [scale], the scale of the region of the language is used, as
  /// [TemperatureScale.ofRegion] gives it: Fahrenheit in American English,
  /// Celsius in French.
  ///
  /// ```dart
  /// Format.unit.temperature(temperature: Temperature.celsius(21.4)); // 21 °C in French
  /// ```
  String temperature({
    required Temperature temperature,
    TemperatureScale? scale,
    FormatStyle style = .short,
    int digits = 0,
  }) => switch (scale ?? TemperatureScale.ofRegion(language.region)) {
    .celsius => format(
      value: temperature.inUnit(.celsius),
      unit: .celsius,
      style: style,
      digits: digits,
    ),
    .fahrenheit => format(
      value: temperature.inUnit(.fahrenheit),
      unit: .fahrenheit,
      style: style,
      digits: digits,
    ),
  };

  /// [speed] in kilometers per hour, or in miles per hour for the imperial
  /// [system].
  ///
  /// Without [system], the system of the region of the language is used,
  /// as [UnitQuantity.speed] gives it.
  ///
  /// ```dart
  /// Format.unit.speed(speed: Speed.kilometersPerHour(50)); // 50 km/h in French
  /// ```
  String speed({
    required Speed speed,
    UnitSystem? system,
    FormatStyle style = .short,
    int digits = 0,
  }) => switch (system ?? UnitQuantity.speed.systemOf(language.region)) {
    .metric => format(
      value: speed.inUnit(.kilometerPerHour),
      unit: .kilometerPerHour,
      style: style,
      digits: digits,
    ),
    .imperial => format(
      value: speed.inUnit(.milePerHour),
      unit: .milePerHour,
      style: style,
      digits: digits,
    ),
  };

  /// [volume] in milliliters under a liter, in liters under a cubic meter
  /// and in cubic meters past it, or in fluid ounces under a gallon and in
  /// gallons past it for the imperial [system].
  ///
  /// Without [system], the system of the region of the language is used,
  /// as [UnitQuantity.volume] gives it. The imperial system writes US
  /// gallons, except in the United Kingdom, which writes imperial gallons.
  /// The smaller unit is rounded before the unit is chosen, so 999.6
  /// milliliters is `1.0 L`. Throws an
  /// [InvalidDigitsError] unless [digits] is between 0 and 15.
  ///
  /// ```dart
  /// Format.unit.volume(volume: Volume.milliliters(330)); // 330 ml in French
  /// Format.unit.volume(volume: Volume.milliliters(330)); // 11.2 fl oz in American English
  /// Format.unit.volume(volume: Volume.liters(10)); // 2.2 gal in British English
  /// ```
  String volume({
    required Volume volume,
    UnitSystem? system,
    FormatStyle style = .short,
    int digits = 1,
  }) {
    checkDigits(digits);
    final chosen = system ?? UnitQuantity.volume.systemOf(language.region);
    if (chosen == .imperial) {
      final isImperialGallon = imperialGallonRegions.contains(language.region);
      return _climb(
        rungs: [
          UnitRung(
            unit: isImperialGallon ? .fluidOunceImperial : .fluidOunce,
            value: volume.inUnit(
              isImperialGallon ? .fluidOunceImperial : .fluidOunceUs,
            ),
            digits: digits,
            next: isImperialGallon
                ? _fluidOuncesPerImperialGallon
                : _fluidOuncesPerUsGallon,
          ),
          UnitRung(
            unit: isImperialGallon ? .gallonImperial : .gallon,
            value: volume.inUnit(
              isImperialGallon ? .gallonImperial : .gallonUs,
            ),
            digits: digits,
          ),
        ],
        style: style,
      );
    }
    return _climb(
      rungs: [
        UnitRung(
          unit: .milliliter,
          value: volume.inUnit(.milliliter),
          digits: 0,
          next: _millilitersPerLiter,
        ),
        UnitRung(
          unit: .liter,
          value: volume.inUnit(.liter),
          digits: digits,
          next: _litersPerCubicMeter,
        ),
        UnitRung(
          unit: .cubicMeter,
          value: volume.inUnit(.cubicMeter),
          digits: digits,
        ),
      ],
      style: style,
    );
  }

  /// [area] in square meters under a hectare, in hectares under a square
  /// kilometer and in square kilometers past it, or in square feet under
  /// an acre, in acres under a square mile and in square miles past it for
  /// the imperial [system].
  ///
  /// Without [system], the system of the region of the language is used,
  /// as [UnitQuantity.area] gives it. The smaller unit is rounded before
  /// the unit is chosen, so 9999.6 square meters is `1.0 ha`. Throws an
  /// [InvalidDigitsError] unless [digits] is between 0 and 15.
  ///
  /// ```dart
  /// Format.unit.area(area: Area.squareMeters(52)); // 52 m² in French
  /// Format.unit.area(area: Area.hectares(2.5));     // 2,5 ha in French
  /// Format.unit.area(area: Area.squareMeters(52));  // 560 sq ft in American English
  /// ```
  String area({
    required Area area,
    UnitSystem? system,
    FormatStyle style = .short,
    int digits = 1,
  }) {
    checkDigits(digits);
    final chosen = system ?? UnitQuantity.area.systemOf(language.region);
    if (chosen == .imperial) {
      return _climb(
        rungs: [
          UnitRung(
            unit: .squareFoot,
            value: area.inUnit(.squareFoot),
            digits: 0,
            next: _squareFeetPerAcre,
          ),
          UnitRung(
            unit: .acre,
            value: area.inUnit(.acre),
            digits: digits,
            next: _acresPerSquareMile,
          ),
          UnitRung(
            unit: .squareMile,
            value: area.inUnit(.squareMile),
            digits: digits,
          ),
        ],
        style: style,
      );
    }
    return _climb(
      rungs: [
        UnitRung(
          unit: .squareMeter,
          value: area.inUnit(.squareMeter),
          digits: 0,
          next: _squareMetersPerHectare,
        ),
        UnitRung(
          unit: .hectare,
          value: area.inUnit(.hectare),
          digits: digits,
          next: _hectaresPerSquareKilometer,
        ),
        UnitRung(
          unit: .squareKilometer,
          value: area.inUnit(.squareKilometer),
          digits: digits,
        ),
      ],
      style: style,
    );
  }

  /// [rungs], a ladder of units from the smallest, written on the first
  /// rung that holds the measure, in [style].
  String _climb({required List<UnitRung> rungs, required FormatStyle style}) {
    final rung = rungs.firstWhere((rung) => rung.holdsTheMeasure);
    return format(
      value: rung.value,
      unit: rung.unit,
      style: style,
      digits: rung.digits,
    );
  }
}
