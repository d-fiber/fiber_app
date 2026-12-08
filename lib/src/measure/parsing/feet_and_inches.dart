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

import 'package:meta/meta.dart';

/// The inches [text] holds when it is feet followed by inches, such as
/// `5'11"`, `5′ 11″` or `-5'11"`, the way people in the United States write
/// a height; `null` for any other text, which then reads as one number and
/// one unit.
@internal
double? inchesOfFeetAndInches(String text) {
  final match = _feetAndInches.firstMatch(text.trim());
  if (match == null) return null;
  final feet = double.tryParse(match[_feetGroup] ?? '');
  final inches = double.tryParse(match[_inchesGroup] ?? '');
  if (feet == null || inches == null) return null;
  final total = feet * _inchesPerFoot + inches;
  if (!total.isFinite) return null;
  return match[_signGroup] == '-' ? -total : total;
}

/// How many inches make a foot.
const int _inchesPerFoot = 12;

/// An optional sign, the feet with a prime or an apostrophe, then the
/// inches with a double prime, a quote or two primes.
final RegExp _feetAndInches = RegExp(
  r'''^([+-])?([0-9]+(?:\.[0-9]+)?)\s*['′]\s*([0-9]+(?:\.[0-9]+)?)\s*(?:"|″|′′|'')$''',
);

/// The group of [_feetAndInches] that holds the sign.
const int _signGroup = 1;

/// The group of [_feetAndInches] that holds the feet.
const int _feetGroup = 2;

/// The group of [_feetAndInches] that holds the inches.
const int _inchesGroup = 3;
