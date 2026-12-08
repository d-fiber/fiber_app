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
import 'package:fiber_app/src/values/format/units/unit_system.dart';

/// A kind of measure whose [UnitSystem] depends on the region.
///
/// Use it to know which system a region writes a kind of measure in, for
/// example to label a settings switch; `Format.unit` already uses it when a
/// call names no system.
///
/// ```dart
/// UnitQuantity.length.systemOf('US'); // imperial
/// UnitQuantity.length.systemOf('GB'); // imperial
/// UnitQuantity.length.systemOf('MM'); // metric
/// UnitQuantity.length.systemOf('FR'); // metric
/// ```
enum UnitQuantity {
  /// Distances, written in miles or kilometers.
  length(imperialLengthRegions),

  /// Weights, written in pounds or kilograms.
  mass(imperialMassRegions),

  /// Speeds, written in miles or kilometers per hour.
  speed(imperialSpeedRegions),

  /// Fluid volumes, written in gallons or liters.
  volume(imperialVolumeRegions),

  /// Areas, written in acres or hectares.
  area(imperialAreaRegions);

  /// The regions whose first unit for this kind of measure is imperial.
  final Set<String> _imperialRegions;

  const UnitQuantity(this._imperialRegions);

  /// The system [region], an ISO 3166 code such as `US`, writes this kind
  /// of measure in: [UnitSystem.imperial] for the United States and the
  /// United Kingdom, [UnitSystem.metric] for every other region and for
  /// `null`, Liberia and Myanmar included.
  ///
  /// `UnitHelper` writes in it when a call gives no system.
  UnitSystem systemOf(String? region) =>
      _imperialRegions.contains(region) ? .imperial : .metric;
}
