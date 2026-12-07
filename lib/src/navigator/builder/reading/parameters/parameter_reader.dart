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

import 'package:analyzer/dart/element/element.dart';
import 'package:fiber_app/src/navigator/builder/checking/declarations/parameter_check.dart';
import 'package:fiber_app/src/navigator/builder/model/view_parameter.dart';
import 'package:fiber_app/src/navigator/builder/reading/parameters/defaults/default_value_reader.dart';
import 'package:fiber_app/src/navigator/builder/reading/parameters/types/type_namer.dart';
import 'package:fiber_app/src/navigator/builder/reading/parameters/types/url_type.dart';
import 'package:source_gen/source_gen.dart';

/// Reads the parameters of the constructor of a view into the
/// [ViewParameter]s its route passes, refusing those a URL cannot carry.
///
/// ```dart
/// final parameters = const ParameterReader('StoreView').readAll(constructor);
/// ```
final class ParameterReader {
  /// The class of the view.
  final String view;

  /// The key of a widget, which the route never passes, found by name: it
  /// belongs to Flutter, which the builder cannot load.
  static const TypeChecker _key = TypeChecker.typeNamedLiterally(
    'Key',
    inPackage: 'flutter',
  );

  /// A reader of the parameters of the view [view], which it names in its
  /// refusals.
  const ParameterReader(this.view);

  /// The parameters of [constructor], `key` aside, in their order.
  ///
  /// Throws a `ParameterRefusal` for the first parameter the route cannot
  /// pass.
  List<ViewParameter> readAll(ConstructorElement constructor) => [
    for (final parameter in constructor.formalParameters)
      if (!_isKey(parameter)) read(parameter),
  ];

  /// [parameter] as its route passes it: in the path when it is required
  /// and not nullable, in the query otherwise.
  ///
  /// Throws a `ParameterRefusal` when the route cannot pass it: positional,
  /// named like the generated code needs, or of a type a URL cannot hold or
  /// the generated file cannot name.
  ViewParameter read(FormalParameterElement parameter) {
    checkParameter(parameter: parameter, view: view);
    final urlType = UrlType.of(parameter: parameter, view: view);
    final namer = TypeNamer(parameter: parameter, view: view);
    final type = namer.nameOf(urlType.declared);
    final valueType = urlType.extensionType == null
        ? type
        : namer.nameOf(urlType.value);
    final name = parameter.name ?? '';
    final representationField = urlType.extensionType?.representation.name;
    if (parameter.isRequiredNamed && !urlType.isNullable) {
      return PathParameter(
        name: name,
        kind: urlType.kind,
        type: type,
        valueType: valueType,
        representationField: representationField,
      );
    }
    return QueryParameter(
      name: name,
      kind: urlType.kind,
      type: type,
      valueType: valueType,
      representationField: representationField,
      defaultValue: defaultValueOf(
        parameter: parameter,
        type: urlType,
        wrapper: urlType.extensionType == null ? null : type,
      ),
    );
  }

  /// Whether [parameter] is the key of the widget, which the route leaves
  /// out.
  static bool _isKey(FormalParameterElement parameter) {
    final element = parameter.type.element;
    return parameter.name == 'key' &&
        element is InterfaceElement &&
        _key.isAssignableFrom(element);
  }
}
