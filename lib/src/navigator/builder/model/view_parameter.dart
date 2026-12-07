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

import 'package:fiber_app/src/navigator/builder/model/dart_code.dart';
import 'package:fiber_app/src/navigator/builder/model/url_value_kind.dart';

/// One parameter of the constructor of a view, as the routes pass it: by
/// its name, through the URL.
///
/// A required parameter that is not nullable goes in the path
/// ([PathParameter]), any other one in the query ([QueryParameter]).
///
/// ```dart
/// const StoreView({super.key, required this.storeId, this.tab});
/// // storeId: a PathParameter, /store/:storeId
/// // tab: a QueryParameter, ?tab=2
/// ```
sealed class ViewParameter {
  static const String _sourceKey = 'source';
  static const String _pathSource = 'path';
  static const String _querySource = 'query';

  /// The name of the parameter, also its name in the URL.
  final String name;

  /// What its value holds in the URL.
  final UrlValueKind kind;

  /// Its type without `?`, such as `int` or a reference to `ProductId`.
  final DartCode type;

  /// The type of the value the URL holds: the representation of [type]
  /// when it is an extension type (`String` for
  /// `extension type ProductId(String value)`), else [type].
  final DartCode valueType;

  /// The name of the representation field of [type] when it is an
  /// extension type (`value` for `extension type ProductId(String value)`),
  /// `null` otherwise.
  ///
  /// The route then reads the value as [kind] and wraps it in [type], and
  /// the location writes the representation.
  final String? representationField;

  /// The parameter [name] holding a value of [kind].
  const ViewParameter({
    required this.name,
    required this.kind,
    required this.type,
    required this.valueType,
    this.representationField,
  });

  /// A parameter saved by [toJson] in the first pass of the builder.
  ///
  /// Throws a [FormatException] when [json] is not one.
  factory ViewParameter.fromJson(Map<String, Object?> json) => switch (json) {
    {
      _sourceKey: _pathSource,
      'name': final String name,
      'kind': final String kind,
      'type': final String type,
      'valueType': final String valueType,
    } =>
      PathParameter(
        name: name,
        kind: UrlValueKind.values.byName(kind),
        type: DartCode(type),
        valueType: DartCode(valueType),
        representationField: _representationFieldIn(json),
      ),
    {
      _sourceKey: _querySource,
      'name': final String name,
      'kind': final String kind,
      'type': final String type,
      'valueType': final String valueType,
    } =>
      QueryParameter(
        name: name,
        kind: UrlValueKind.values.byName(kind),
        type: DartCode(type),
        valueType: DartCode(valueType),
        representationField: _representationFieldIn(json),
        defaultValue: switch (json['defaultValue']) {
          final String code => DartCode(code),
          _ => null,
        },
      ),
    _ => throw FormatException('Not a parameter saved by navigator', json),
  };

  /// The representation field saved in [json], `null` when there is none.
  static String? _representationFieldIn(Map<String, Object?> json) =>
      switch (json['representationField']) {
        final String field => field,
        _ => null,
      };

  /// This parameter as the first pass of the builder saves it for the
  /// second one.
  Map<String, Object?> toJson() => {
    'name': name,
    'kind': kind.name,
    'type': type.text,
    'valueType': valueType.text,
    'representationField': representationField,
  };
}

/// A parameter that goes in the path of the URL (`/product/:id`): it is
/// required and not nullable, so it never has a default value.
final class PathParameter extends ViewParameter {
  /// The path parameter [name] holding a value of [kind].
  const PathParameter({
    required super.name,
    required super.kind,
    required super.type,
    required super.valueType,
    super.representationField,
  });

  @override
  Map<String, Object?> toJson() => {
    ...super.toJson(),
    ViewParameter._sourceKey: ViewParameter._pathSource,
  };
}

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
  Map<String, Object?> toJson() => {
    ...super.toJson(),
    ViewParameter._sourceKey: ViewParameter._querySource,
    'defaultValue': defaultValue?.text,
  };
}
