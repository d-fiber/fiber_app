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
import 'package:fiber_app/src/tooling/builders/navigator/naming/identifier_problem.dart';
import 'package:fiber_app/src/tooling/builders/navigator/naming/name_cases.dart';
import 'package:source_gen/source_gen.dart';

/// A class marked `@NavigatorView` that the builder cannot turn into a
/// route, found while reading it.
///
/// Each subclass is one reason. Its message, which the build stops with,
/// names the class and says what to change, and the error points at the
/// class in the source.
sealed class ViewRefusal extends InvalidGenerationSource {
  /// The refusal of [view] with [message].
  ViewRefusal({required String message, required Element view}) : super(message, element: view);
}

/// The `name` of the annotation is not in snake_case, or its
/// lowerCamelCase form would not name the method of `context.navigator`.
///
/// The message gives the name to write when the builder can tell it:
/// `cartReview` asks for `cart_review`.
final class InvalidViewNameRefusal extends ViewRefusal {
  /// The refusal of [view], whose annotation says [name].
  InvalidViewNameRefusal({required ClassElement view, required String name})
    : super(message: _messageOf(name), view: view);

  /// The message for [name]: the name to write, and the method it gives.
  static String _messageOf(String name) {
    final fixed = name.snakeCase;
    final problem = IdentifierProblem.of(fixed.camelCase);
    final advice = fixed.isSnakeCase && problem == null
        ? "write @NavigatorView(name: '$fixed'), which becomes the method context.navigator.${fixed.camelCase}()"
        : "write lowercase letters, digits and underscores, starting with a letter, such as 'cart_review'"
              '${problem == null ? '' : " ('${fixed.camelCase}' ${problem.description})"}';
    return "@NavigatorView(name: '$name') must be a snake_case name: $advice.";
  }
}

/// The declaration is not a public, concrete, non-generic widget class,
/// which the route could build.
final class UnsupportedViewClassRefusal extends ViewRefusal {
  /// The refusal of [view], for [problem].
  UnsupportedViewClassRefusal({required Element view, required ViewClassProblem problem})
    : super(
        message:
            '@NavigatorView goes on a public, concrete, non-generic widget: '
            '${view.name ?? ''} ${problem.description}.',
        view: view,
      );
}

/// The class has `@NavigatorView` more than once, which would give it two
/// names and two paths.
final class RepeatedAnnotationRefusal extends ViewRefusal {
  /// The refusal of [view].
  RepeatedAnnotationRefusal(Element view)
    : super(
        message:
            '${view.name ?? ''} has @NavigatorView more than once: keep one, '
            'a view has one name and one path.',
        view: view,
      );
}

/// The class has no public unnamed constructor, which the route builds the
/// screen with.
final class MissingConstructorRefusal extends ViewRefusal {
  /// The refusal of [view].
  MissingConstructorRefusal(ClassElement view)
    : super(
        message:
            '${view.name ?? ''} needs a public unnamed constructor: the route '
            'builds the screen with it.',
        view: view,
      );
}

/// The `transition` of the annotation is a custom one whose builder the
/// generated file cannot name.
final class UnsupportedTransitionRefusal extends ViewRefusal {
  /// The refusal of [view].
  UnsupportedTransitionRefusal(ClassElement view)
    : super(
        message:
            'transition: give NavigatorTransition.system, fade, none, material, '
            'cupertino, or NavigatorTransition.custom with a public top-level or '
            'static builder function.',
        view: view,
      );
}

/// The file of the view is outside the folder the routes start from.
final class ViewOutsideRootRefusal extends ViewRefusal {
  /// The refusal of [view], whose file is in [folder], outside of [root].
  ViewOutsideRootRefusal({required ClassElement view, required String folder, required String root})
    : super(
        message:
            'This view is in $folder, outside of the root of the routes '
            '($root, the "root" option of fiber_app|views in build.yaml).',
        view: view,
      );
}
