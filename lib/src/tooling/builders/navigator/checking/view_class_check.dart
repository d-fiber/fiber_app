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
import 'package:fiber_app/src/tooling/builders/navigator/errors/view_class_problem.dart';
import 'package:fiber_app/src/tooling/builders/navigator/errors/view_refusal.dart';
import 'package:fiber_app/src/tooling/builders/navigator/naming/identifier_problem.dart';
import 'package:fiber_app/src/tooling/builders/navigator/naming/name_cases.dart';
import 'package:source_gen/source_gen.dart';

/// The class of the view marked by the annotation on [view], once checked
/// that a route can build it: a public, concrete, non-generic widget.
///
/// Throws an [UnsupportedViewClassRefusal] that says why otherwise.
ClassElement viewClassOf(Element view) {
  if (view is! ClassElement) {
    throw UnsupportedViewClassRefusal(view: view, problem: ViewClassProblem.notClass);
  }
  final problem = switch (view) {
    _ when (view.name ?? '').startsWith('_') => ViewClassProblem.private,
    _ when view.isAbstract || view.isSealed => ViewClassProblem.notConstructible,
    _ when view.typeParameters.isNotEmpty => ViewClassProblem.generic,
    _ when !_widget.isAssignableFrom(view) => ViewClassProblem.notWidget,
    _ => null,
  };
  if (problem != null) {
    throw UnsupportedViewClassRefusal(view: view, problem: problem);
  }
  return view;
}

/// Checks that [name], given to the `@NavigatorView` of [view], is in
/// snake_case and that its lowerCamelCase form, which becomes its method
/// in `context.navigator`, is a name Dart accepts.
///
/// Throws an [InvalidViewNameRefusal] otherwise.
void checkViewName({required ClassElement view, required String name}) {
  if (!name.isSnakeCase || IdentifierProblem.of(name.camelCase) != null) {
    throw InvalidViewNameRefusal(view: view, name: name);
  }
}

/// The public unnamed constructor of [view], which the route builds the
/// screen with.
///
/// Throws a [MissingConstructorRefusal] when it has none.
ConstructorElement publicConstructorOf(ClassElement view) {
  final constructor = view.unnamedConstructor;
  if (constructor == null || (constructor.name ?? '').startsWith('_')) {
    throw MissingConstructorRefusal(view);
  }
  return constructor;
}

/// The class every screen extends, found by name: it belongs to Flutter,
/// which the builder, running outside of an app, cannot load.
const TypeChecker _widget = TypeChecker.typeNamedLiterally('Widget', inPackage: 'flutter');
