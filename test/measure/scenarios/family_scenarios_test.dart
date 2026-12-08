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

import 'package:fiber_app/fiber_app.dart';

import '../support/family.dart';

void main() {
  testFamily(
    name: 'Length',
    units: LengthUnit.values,
    build: (value, unit) => Length.of(value: value, unit: unit),
    parse: Length.parse,
  );
  testFamily(
    name: 'Mass',
    units: MassUnit.values,
    build: (value, unit) => Mass.of(value: value, unit: unit),
    parse: Mass.parse,
  );
  testFamily(
    name: 'Volume',
    units: VolumeUnit.values,
    build: (value, unit) => Volume.of(value: value, unit: unit),
    parse: Volume.parse,
  );
  testFamily(
    name: 'Area',
    units: AreaUnit.values,
    build: (value, unit) => Area.of(value: value, unit: unit),
    parse: Area.parse,
  );
  testFamily(
    name: 'Speed',
    units: SpeedUnit.values,
    build: (value, unit) => Speed.of(value: value, unit: unit),
    parse: Speed.parse,
  );
  testFamily(
    name: 'Acceleration',
    units: AccelerationUnit.values,
    build: (value, unit) => Acceleration.of(value: value, unit: unit),
    parse: Acceleration.parse,
  );
  testFamily(
    name: 'Pressure',
    units: PressureUnit.values,
    build: (value, unit) => Pressure.of(value: value, unit: unit),
    parse: Pressure.parse,
  );
  testFamily(
    name: 'Energy',
    units: EnergyUnit.values,
    build: (value, unit) => Energy.of(value: value, unit: unit),
    parse: Energy.parse,
  );
  testFamily(
    name: 'Power',
    units: PowerUnit.values,
    build: (value, unit) => Power.of(value: value, unit: unit),
    parse: Power.parse,
  );
  testFamily(
    name: 'Angle',
    units: AngleUnit.values,
    build: (value, unit) => Angle.of(value: value, unit: unit),
    parse: Angle.parse,
  );
  testFamily(
    name: 'TemperatureDelta',
    units: TemperatureUnit.values,
    build: (value, unit) => TemperatureDelta.of(value: value, unit: unit),
    parse: TemperatureDelta.parse,
  );
}
