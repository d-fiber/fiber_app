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

import 'dart:math' as math;

import 'package:fiber_app/src/values/measure/units/scaled_unit.dart';

/// A unit of angle, a fixed multiple of the radian.
///
/// The radian is the coherent SI unit of plane angle and the degree, the minute
/// and the second of arc are the units the SI Brochure (BIPM, 9th edition,
/// 2019) accepts with it; the gradian is a 400th of a turn. A degree read
/// back in degrees is exact, while in radians it is only as close as a
/// `double` gets to pi.
///
/// ```dart
/// Angle.of(value: 3, unit: AngleUnit.turn);
/// ```
enum AngleUnit implements ScaledUnit {
  /// A radian, the SI unit of plane angle.
  radian(factor: 1, symbol: 'rad', names: ['radian', 'radians']),

  /// A degree, a 360th of a turn.
  degree(
    factor: math.pi / 180,
    symbol: '°',
    names: ['deg', 'degree', 'degrees'],
  ),

  /// A minute of arc, a 60th of a degree.
  arcminute(
    factor: math.pi / 10800,
    symbol: '′',
    names: ["'", 'arcmin', 'arcminute', 'arcminutes'],
  ),

  /// A second of arc, a 60th of a minute of arc.
  arcsecond(
    factor: math.pi / 648000,
    symbol: '″',
    names: ['"', 'arcsec', 'arcsecond', 'arcseconds'],
  ),

  /// A gradian, a 400th of a turn.
  gradian(
    factor: math.pi / 200,
    symbol: 'gon',
    names: ['grad', 'gradian', 'gradians'],
  ),

  /// A full turn, 360 degrees.
  turn(
    factor: 2 * math.pi,
    symbol: 'tr',
    names: ['turn', 'turns', 'rev', 'revolution', 'revolutions'],
  );

  @override
  final double factor;
  @override
  final String symbol;
  @override
  final List<String> names;

  /// A unit of [factor] radians, written [symbol] and read by [names].
  const AngleUnit({
    required this.factor,
    required this.symbol,
    required this.names,
  });
}
