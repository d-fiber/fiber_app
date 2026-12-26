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

import 'package:fiber_parity/fiber_parity.dart';

/// The wave of a wavy line: how high it rises and how long each wave is.
///
/// ```dart
/// StrokeSide(style: StrokeStyle.wavy, wave: Wave(amplitude: 2, wavelength: 8));
/// ```
final class Wave with Parity {
  /// How far the line rises and falls from its middle, in logical pixels.
  final double amplitude;

  /// The length of one wave, in logical pixels.
  final double wavelength;

  /// The values given, the others left unset.
  const Wave({required this.amplitude, required this.wavelength});

  /// These values with those given changed; a function given sets its value, to null too.
  Wave copyWith({double? amplitude, double? wavelength}) =>
      Wave(amplitude: amplitude ?? this.amplitude, wavelength: wavelength ?? this.wavelength);

  /// These values, with each value [other] sets taking the place of the one here.
  Wave merge(Wave? other) => other == null ? this : Wave(amplitude: other.amplitude, wavelength: other.wavelength);

  @override
  void props(ParityProps props) => props
    ..value(name: 'amplitude', value: amplitude)
    ..value(name: 'wavelength', value: wavelength);
}
