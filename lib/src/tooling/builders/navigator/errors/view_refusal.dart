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

part 'view_refusals/invalid_view_name_refusal.dart';
part 'view_refusals/missing_constructor_refusal.dart';
part 'view_refusals/repeated_annotation_refusal.dart';
part 'view_refusals/unsupported_transition_refusal.dart';
part 'view_refusals/unsupported_view_class_refusal.dart';
part 'view_refusals/view_outside_root_refusal.dart';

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
