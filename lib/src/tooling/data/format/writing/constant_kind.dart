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

/// A kind of value of the generated locales file: the Dart type it is
/// declared with and the prefix of the name it takes when it is shared.
@internal
enum ConstantKind {
  /// The relative times of one locale.
  relativeTimeData(type: 'RelativeTimeData', prefix: 't'),

  /// The relative times of one unit in one style.
  relativeUnit(type: 'RelativeUnit', prefix: 'r'),

  /// The unit words of one locale.
  unitData(type: 'UnitData', prefix: 'd'),

  /// How one locale joins units in one style.
  listPattern(type: 'ListPattern', prefix: 'l'),

  /// The plural forms of one phrase.
  pluralForms(type: 'PluralForms', prefix: 'f'),

  /// The relative times of one unit in every style.
  relativeUnitByStyle(type: 'ByStyle<RelativeUnit>', prefix: 's'),

  /// The plural forms of one unit in every style.
  pluralFormsByStyle(type: 'ByStyle<PluralForms>', prefix: 's'),

  /// The list patterns of one locale in every style.
  listPatternByStyle(type: 'ByStyle<ListPattern>', prefix: 's');

  /// The type of the declaration, such as `ByStyle<PluralForms>`.
  final String type;

  /// The first letter of the name of a shared value, after the underscore.
  final String prefix;

  /// A kind declared as [type], shared under a name starting with [prefix].
  const ConstantKind({required this.type, required this.prefix});
}
