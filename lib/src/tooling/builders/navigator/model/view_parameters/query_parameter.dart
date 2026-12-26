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

part of '../view_parameter.dart';

/// A parameter that goes in the query of the URL (`?tab=2`): it is
/// optional, or nullable.
final class QueryParameter extends ViewParameter {
  /// The default value of the constructor, used when the URL lacks the
  /// parameter, `null` when there is none or it is `null`.
  ///
  /// Written from the value of the constant rather than copied from the
  /// source, so that a private constant or one the view imports still
  /// works in the generated file.
  final DartCode? defaultValue;

  /// The query parameter [name] holding a value of [kind].
  const QueryParameter({
    required super.name,
    required super.kind,
    required super.type,
    required super.valueType,
    super.representationField,
    this.defaultValue,
  });

  @override
  String get namedParameterCode => '$type? $name';

  @override
  String get fieldAccess => '?.';

  @override
  Map<String, Object?> toJson() => {
    ...super.toJson(),
    ViewParameter._sourceKey: ViewParameter._querySource,
    'defaultValue': defaultValue?.text,
  };
}
