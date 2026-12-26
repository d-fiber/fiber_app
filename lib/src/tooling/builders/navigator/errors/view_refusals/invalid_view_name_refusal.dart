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

part of '../view_refusal.dart';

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
