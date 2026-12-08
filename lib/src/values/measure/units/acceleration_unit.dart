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

/// A unit of acceleration, a fixed multiple of the meter per second squared.
///
/// The standard acceleration of gravity is exactly 9.80665 meters per second
/// squared, as the 3rd CGPM defined it in 1901 and the SI Brochure (BIPM, 9th
/// edition, 2019) keeps it.
///
/// ```dart
/// Acceleration.of(value: 3, unit: AccelerationUnit.footPerSecondSquared);
/// ```
enum AccelerationUnit implements ScaledUnit {
  /// A meter per second squared, the SI unit of acceleration.
  meterPerSecondSquared(
    factor: 1,
    symbol: 'm/s²',
    names: ['m/s2', 'meter per second squared', 'meters per second squared'],
  ),

  /// The standard acceleration of gravity, exactly 9.80665 m/s².
  standardGravity(
    factor: 9.80665,
    symbol: 'g',
    names: ['g0', 'gₙ', 'standard gravity', 'standard gravities'],
  ),

  /// A foot per second squared.
  footPerSecondSquared(
    factor: 0.3048,
    symbol: 'ft/s²',
    names: ['ft/s2', 'foot per second squared', 'feet per second squared'],
  );

  @override
  final double factor;
  @override
  final String symbol;
  @override
  final List<String> names;

  /// A unit of [factor] meters per second squared, written [symbol] and read by [names].
  const AccelerationUnit({
    required this.factor,
    required this.symbol,
    required this.names,
  });
}
