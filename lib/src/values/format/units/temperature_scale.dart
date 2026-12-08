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

/// The scale a temperature is written in.
///
/// ```dart
/// Format.unit.temperature(temperature: Temperature.celsius(21), scale: .celsius);    // 21 °C
/// Format.unit.temperature(temperature: Temperature.celsius(21), scale: .fahrenheit); // 70 °F
/// TemperatureScale.ofRegion('US');                                      // fahrenheit
/// ```
enum TemperatureScale {
  /// Degrees Celsius, water freezing at 0.
  celsius,

  /// Degrees Fahrenheit, water freezing at 32.
  fahrenheit;

  /// The scale [region] reads the weather in: [fahrenheit] for the Bahamas,
  /// Belize, the Cayman Islands, Palau, Puerto Rico and the United States,
  /// [celsius] for every other region and for `null`.
  ///
  /// `UnitHelper` writes in it when a call gives no scale.
  static TemperatureScale ofRegion(String? region) =>
      fahrenheitRegions.contains(region) ? fahrenheit : celsius;
}
