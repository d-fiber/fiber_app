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
import 'package:source_gen/source_gen.dart';

/// A parameter of a view that the route cannot pass, found while reading
/// the constructor of the view.
///
/// Each subclass is one reason. Its message, which the build stops with,
/// reads `The parameter "id" of ProductView` followed by the reason, and
/// the error points at the parameter in the source.
sealed class ParameterRefusal extends InvalidGenerationSource {
  /// The refusal of [parameter] of the view [view], for [reason].
  ParameterRefusal({
    required FormalParameterElement parameter,
    required String view,
    required String reason,
  }) : super(
         'The parameter "${parameter.name ?? ''}" of $view $reason.',
         element: parameter,
       );
}

/// The parameter is positional, and the route passes each value by its
/// name.
final class PositionalParameterRefusal extends ParameterRefusal {
  /// The refusal of [parameter] of the view [view].
  PositionalParameterRefusal({required super.parameter, required super.view})
    : super(reason: 'must be named: the route passes each value by its name');
}

/// The parameter takes a name the body of a generated method needs, which
/// the parameter would hide.
final class ReservedParameterNameRefusal extends ParameterRefusal {
  /// The refusal of [parameter] of the view [view].
  ReservedParameterNameRefusal({required super.parameter, required super.view})
    : super(
        reason:
            r'takes a name the generated code needs (a $, T, routeLocation, '
            'routeSegment or encodeRouteValue): rename it',
      );
}

/// The type of the parameter did not resolve, usually a missing import.
final class UnresolvedParameterTypeRefusal extends ParameterRefusal {
  /// The refusal of [parameter] of the view [view].
  UnresolvedParameterTypeRefusal({
    required super.parameter,
    required super.view,
  }) : super(
         reason: 'has a type the analyzer could not resolve: check its import',
       );
}

/// The type of the parameter is one a URL can hold, but the generated file
/// cannot write it.
final class UnnamableParameterTypeRefusal extends ParameterRefusal {
  /// The refusal of [parameter] of the view [view].
  UnnamableParameterTypeRefusal({required super.parameter, required super.view})
    : super(reason: 'has a type a route cannot name');
}

/// The type of the parameter is a private enum or extension type, which
/// the generated file cannot name.
final class PrivateParameterTypeRefusal extends ParameterRefusal {
  /// The refusal of [parameter] of the view [view], whose type is the
  /// private [type].
  PrivateParameterTypeRefusal({
    required super.parameter,
    required super.view,
    required String type,
  }) : super(
         reason:
             'is a $type, which is private: the generated file cannot name it',
       );
}

/// The parameter is an extension type over a nullable value, which a path
/// cannot hold.
final class NullableRepresentationRefusal extends ParameterRefusal {
  /// The refusal of [parameter] of the view [view], whose type is the
  /// extension type [extensionType].
  NullableRepresentationRefusal({
    required super.parameter,
    required super.view,
    required String extensionType,
  }) : super(
         reason:
             'is a $extensionType, which wraps a nullable value: wrap a '
             'non-nullable one and make the parameter nullable instead',
       );
}

/// The parameter is an extension type the route can neither build from its
/// value nor read the value of.
final class HiddenRepresentationRefusal extends ParameterRefusal {
  /// The refusal of [parameter] of the view [view], whose type is the
  /// extension type [extensionType].
  HiddenRepresentationRefusal({
    required super.parameter,
    required super.view,
    required String extensionType,
  }) : super(
         reason:
             'is a $extensionType, which goes in the URL: give it a public '
             'unnamed constructor and a public representation '
             '(extension type $extensionType(String value))',
       );
}

/// The parameter has a type a URL cannot hold: an object, a list, a
/// callback.
///
/// The message lists the types a view takes, and advises to pass an id
/// and load the object in the screen.
final class TypeOutsideUrlRefusal extends ParameterRefusal {
  /// The types a view takes, as the message lists them.
  static const String _urlTypes =
      'String, int, double, num, bool, DateTime, Duration, Uri, an enum, or '
      'an extension type over one of them (extension type ProductId(String '
      'value))';

  /// The refusal of [parameter] of the view [view], whose type reads
  /// [type] (`Item?`, or `Basket, an extension type over List<int>`).
  TypeOutsideUrlRefusal({
    required super.parameter,
    required super.view,
    required String type,
  }) : super(
         reason:
             'has the type $type, which a URL cannot hold. A @NavigatorView '
             'takes only $_urlTypes, so that the screen opens the same from '
             'a link, a reload of the page or the browser history. Pass an '
             'id in the URL instead (required this.'
             '${_idName(parameter.name ?? '')}) and load the object in the '
             'screen, through its ViewModel or a service',
       );

  /// The name of the id the message advises for the parameter [name]:
  /// `itemId` for `item`.
  static String _idName(String name) =>
      name.endsWith('Id') || name == 'id' ? name : '${name}Id';
}
