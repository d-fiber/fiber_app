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

/// What the CLDR data lacked or held that the generator cannot write.
@internal
enum CldrDataProblem {
  /// The English folder, which every locale falls back on, did not download.
  englishMissing,

  /// A plural rule holds a relation the compiler does not know.
  unknownPluralRelation,

  /// A region prefers no unit that `MeasureUnit` has for one quantity.
  unitMissing,

  /// The world, region `001`, would land in a set of imperial regions.
  worldInRegionSet,
}

/// Thrown when the CLDR data cannot be written as it is, so that the
/// generator stops instead of writing a file with a hole in it.
@internal
final class CldrDataException implements Exception {
  /// What went wrong.
  final CldrDataProblem problem;

  /// The value or the place the problem was found at.
  final String detail;

  /// An exception for [problem], with the [detail] that names where.
  const CldrDataException({required this.problem, required this.detail});

  @override
  String toString() => 'CldrDataException(${problem.name}): $detail';
}
