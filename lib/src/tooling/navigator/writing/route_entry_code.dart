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

import 'package:fiber_app/src/tooling/navigator/model/url_value_kind.dart';
import 'package:fiber_app/src/tooling/navigator/model/view_declaration.dart';
import 'package:fiber_app/src/tooling/navigator/model/view_parameter.dart';

/// The `ViewRoute` of [view] in the private list `_appRoutes`, as code,
/// ending with a comma and a new line.
///
/// The route builds the screen with each parameter read from the URL. A
/// path parameter that is not text is first read into a local
/// (`$0`, `$1`...): when its text does not parse (`/order/abc` for an
/// `int`), the route builds nothing and the router shows the not found
/// screen.
///
/// ```dart
/// ViewRoute(path: '/order/:id', view: OrderView, build: ($state) {
///   final $0 = parseRouteInt($state.path('id'));
///   if ($0 == null) { return null; }
///   return OrderView(id: $0);
/// }),
/// ```
String routeEntryCode(ViewDeclaration view) => _RouteEntryCode(view).code;

/// The code of the route of one view.
final class _RouteEntryCode {
  /// The view of the route.
  final ViewDeclaration view;

  /// The path parameters read into a local before the screen is built,
  /// each named by its index (`$0`).
  final List<PathParameter> _parsedPathParameters;

  _RouteEntryCode(this.view)
    : _parsedPathParameters = [
        for (final parameter in view.pathParameters)
          if (parameter.kind != UrlValueKind.string) parameter,
      ];

  /// The whole entry.
  String get code {
    final options = [
      "path: '${view.path}'",
      'view: ${view.classCode}',
      if (view.transition case final transition?) 'transition: $transition',
      if (!view.gesturePop) 'gesturePop: false',
      'build: (\$state) $_buildBody',
    ];
    return '  ViewRoute(${options.join(', ')}),\n';
  }

  /// The body of the `build` function: the screen, after the locals of the
  /// parsed path parameters when there are some.
  String get _buildBody {
    if (_parsedPathParameters.isEmpty) return '=> $_screen';
    final locals = [
      for (final parameter in _parsedPathParameters)
        _localDeclarationOf(parameter),
    ];
    final missing = [
      for (final parameter in _parsedPathParameters)
        '${_localOf(parameter)} == null',
    ];
    return '{ ${locals.join(' ')} '
        'if (${missing.join(' || ')}) { return null; } '
        'return $_screen; }';
  }

  /// The call of the constructor of the screen.
  String get _screen =>
      '${view.classCode}(${view.parameters.map(_argumentCode).join(', ')})';

  /// [parameter] as a named argument of the constructor.
  String _argumentCode(ViewParameter parameter) {
    final value = switch (parameter) {
      PathParameter() => _wrapped(
        parameter: parameter,
        value: _parsedPathParameters.contains(parameter)
            ? _localOf(parameter)
            : _pathText(parameter),
      ),
      QueryParameter() => _wrappedWhenPresent(
        parameter: parameter,
        value: _readCode(
          parameter: parameter,
          from: "\$state.query('${parameter.name}')",
        ),
      ),
    };
    return switch (parameter) {
      QueryParameter(:final defaultValue?) =>
        '${parameter.name}: $value ?? $defaultValue',
      _ => '${parameter.name}: $value',
    };
  }

  /// The declaration of the local that holds the parsed value of
  /// [parameter]: `final $0 = parseRouteInt($state.path('id'));`.
  String _localDeclarationOf(PathParameter parameter) {
    final value = _readCode(parameter: parameter, from: _pathText(parameter));
    return 'final ${_localOf(parameter)} = $value;';
  }

  /// The local that holds the parsed value of [parameter]: `$0`.
  String _localOf(PathParameter parameter) =>
      '\$${_parsedPathParameters.indexOf(parameter)}';

  /// The text of the path the value of [parameter] is in.
  static String _pathText(PathParameter parameter) =>
      "\$state.path('${parameter.name}')";

  /// The expression that reads the value of [parameter] from the URL text
  /// [from]: the text itself, or the call of the parser of its kind.
  static String _readCode({
    required ViewParameter parameter,
    required String from,
  }) => switch (parameter.kind) {
    UrlValueKind(parser: null) => from,
    UrlValueKind.enumValue =>
      '${parameter.kind.parser}(values: ${parameter.valueType}.values, text: $from)',
    UrlValueKind(:final parser?) => '$parser($from)',
  };

  /// The [value] of [parameter], which is never `null`, wrapped in its
  /// extension type when it has one.
  static String _wrapped({
    required ViewParameter parameter,
    required String value,
  }) => parameter.representationField == null
      ? value
      : '${parameter.type}($value)';

  /// The [value] of [parameter], which may be `null`, wrapped in its
  /// extension type when it has one and the value is there.
  static String _wrappedWhenPresent({
    required ViewParameter parameter,
    required String value,
  }) => parameter.representationField == null
      ? value
      : 'switch ($value) { final \$value? => ${parameter.type}(\$value), '
            'null => null }';
}
