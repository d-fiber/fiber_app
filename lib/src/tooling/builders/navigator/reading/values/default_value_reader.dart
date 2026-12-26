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

import 'package:analyzer/dart/constant/value.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/dart_code.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/url_value_kind.dart';
import 'package:fiber_app/src/tooling/builders/navigator/reading/values/double_literal.dart';
import 'package:fiber_app/src/tooling/builders/navigator/reading/values/url_type.dart';
import 'package:fiber_app/src/tooling/shared/code/dart_string_literal.dart';

/// The default value of [parameter], of the type [type], as code: written
/// from the value of its constant, wrapped in [wrapper] when its type is
/// an extension type.
///
/// `null` when it has no default, its default is `null`, or a `DateTime`
/// or a `Uri`, which no constant can hold.
///
/// ```dart
/// this.count = 0          // 0
/// this.shade = Shade.teal // a reference to Shade, then .teal
/// ```
DartCode? defaultValueOf({
  required FormalParameterElement parameter,
  required UrlType type,
  required DartCode? wrapper,
}) {
  if (!parameter.hasDefaultValue) return null;
  final value = parameter.computeConstantValue();
  if (value == null || value.isNull) return null;
  final code = _literalOf(value: value, type: type);
  if (code == null || wrapper == null) return code;
  return DartCode('$wrapper($code)');
}

/// The constant [value] of [type] as code, `null` when no literal writes
/// it.
DartCode? _literalOf({required DartObject value, required UrlType type}) => switch (type.kind) {
  UrlValueKind.string => DartCode(DartStringLiteral.source.of(value.toStringValue() ?? '')),
  UrlValueKind.integer => DartCode('${value.toIntValue()}'),
  UrlValueKind.decimal => DartCode(doubleLiteral(value.toDoubleValue() ?? 0)),
  UrlValueKind.number => switch (value.toIntValue()) {
    final integer? => DartCode('$integer'),
    null => DartCode(doubleLiteral(value.toDoubleValue() ?? 0)),
  },
  UrlValueKind.boolean => DartCode('${value.toBoolValue()}'),
  UrlValueKind.duration => DartCode(
    'Duration(microseconds: '
    '${value.getField('inMicroseconds')?.toIntValue()})',
  ),
  UrlValueKind.enumValue => _enumConstantOf(value: value, type: type.value),
  UrlValueKind.dateTime || UrlValueKind.uri => null,
};

/// The constant [value] of the enum [type] as code, the enum named
/// through its library.
DartCode? _enumConstantOf({required DartObject value, required DartType type}) {
  final name = value.getField('_name')?.toStringValue();
  if (type is! InterfaceType || name == null) return null;
  final enumeration = DartCode.reference(name: type.element.name ?? '', library: type.element.library.uri);
  return DartCode('$enumeration.$name');
}
