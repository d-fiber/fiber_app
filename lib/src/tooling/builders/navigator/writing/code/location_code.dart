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

import 'package:fiber_app/src/tooling/builders/navigator/model/path_segment.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/view_declaration.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/view_parameter.dart';

/// The functions the body of a generated method calls, which a member or a
/// parameter of the same name would hide.
const List<String> locationHelperNames = ['routeLocation', 'routeSegment', 'encodeRouteValue'];

/// The location of [view] for the values of its parameters, as the body of
/// its methods writes it: each path parameter escaped as a segment, each
/// query parameter that is not `null` in the query.
///
/// ```dart
/// routeLocation(path: '/store/${routeSegment(storeId.value)}', query: {'tab': encodeRouteValue(tab)})
/// ```
String locationCode(ViewDeclaration view) {
  final path = view.path.segments.map(_segmentCode).join('/');
  final query = [
    for (final parameter in view.queryParameters) "'${parameter.name}': encodeRouteValue(${_valueCode(parameter)})",
  ];
  return "routeLocation(path: '/$path', "
      'query: ${query.isEmpty ? 'const {}' : '{${query.join(', ')}}'})';
}

/// [segment] inside the path of a location: as is when it is fixed, the
/// escaped value of its parameter otherwise.
String _segmentCode(PathSegment segment) => switch (segment) {
  FixedSegment(:final text) => text,
  ParameterSegment(:final parameter) => '\${routeSegment(${_valueCode(parameter)})}',
};

/// The value of [parameter] the URL holds: the parameter itself, or its
/// representation when its type is an extension type, read through `?.`
/// for a query parameter, which may be `null`.
String _valueCode(ViewParameter parameter) {
  final name = parameter.name;
  return switch (parameter.representationField) {
    null => name,
    final field => switch (parameter) {
      PathParameter() => '$name.$field',
      QueryParameter() => '$name?.$field',
    },
  };
}
