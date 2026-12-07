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
import 'package:analyzer/dart/element/type.dart';

import 'package:fiber_app/src/navigator/builder/checking/refusals/parameter_refusal.dart';
import 'package:fiber_app/src/navigator/builder/model/dart_code.dart';

/// Names the types of a parameter of a view in the generated code, each
/// declaration through a reference to its library.
///
/// The types a URL holds never have type arguments, so a name is enough.
final class TypeNamer {
  /// The parameter whose types are named.
  final FormalParameterElement parameter;

  /// The class of the view of [parameter].
  final String view;

  /// A namer of the types of [parameter] of the view [view], which it
  /// names in its refusals.
  const TypeNamer({required this.parameter, required this.view});

  /// [type] as code, without its `?`: through its alias when a public one
  /// without type arguments names it.
  ///
  /// Throws a [PrivateParameterTypeRefusal] for a private enum or
  /// extension type, an [UnnamableParameterTypeRefusal] for a type that is
  /// not a declaration.
  DartCode nameOf(DartType type) {
    if (type.alias case final alias?
        when alias.element.isPublic && alias.typeArguments.isEmpty) {
      return _named(alias.element);
    }
    return switch (type) {
      InterfaceType(:final element) => _named(element),
      _ => throw UnnamableParameterTypeRefusal(
        parameter: parameter,
        view: view,
      ),
    };
  }

  /// The declaration [element], named through its library unless it is in
  /// `dart:core`.
  DartCode _named(Element element) {
    final name = element.name ?? '';
    if (!element.isPublic) {
      throw PrivateParameterTypeRefusal(
        parameter: parameter,
        view: view,
        type: name,
      );
    }
    final library = element.library;
    return library == null || library.isDartCore
        ? DartCode(name)
        : DartCode.reference(name: name, library: library.uri);
  }
}
