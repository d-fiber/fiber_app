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

/// A unit of speed, a fixed multiple of the meter per second.
///
/// Each unit is a length of the SI Brochure (BIPM, 9th edition, 2019) or of
/// 1959 over a second or an hour of 3600 seconds; the knot is a nautical mile,
/// exactly 1852 meters, per hour.
///
/// ```dart
/// Speed.of(value: 3, unit: SpeedUnit.footPerSecond);
/// ```
enum SpeedUnit implements ScaledUnit {
  /// A meter per second, the SI unit of speed.
  meterPerSecond(
    factor: 1,
    symbol: 'm/s',
    names: [
      'meter per second',
      'meters per second',
      'metre per second',
      'metres per second',
    ],
  ),

  /// A kilometer per hour.
  kilometerPerHour(
    factor: 1000 / 3600,
    symbol: 'km/h',
    names: [
      'kph',
      'kmh',
      'kilometer per hour',
      'kilometers per hour',
      'kilometre per hour',
      'kilometres per hour',
    ],
  ),

  /// A mile per hour.
  milePerHour(
    factor: 1609.344 / 3600,
    symbol: 'mph',
    names: ['mi/h', 'mile per hour', 'miles per hour'],
  ),

  /// A knot, a nautical mile per hour.
  knot(factor: 1852 / 3600, symbol: 'kn', names: ['kt', 'knot', 'knots']),

  /// A foot per second.
  footPerSecond(
    factor: 0.3048,
    symbol: 'ft/s',
    names: ['fps', 'foot per second', 'feet per second'],
  );

  @override
  final double factor;
  @override
  final String symbol;
  @override
  final List<String> names;

  /// A unit of [factor] meters per second, written [symbol] and read by [names].
  const SpeedUnit({
    required this.factor,
    required this.symbol,
    required this.names,
  });
}
