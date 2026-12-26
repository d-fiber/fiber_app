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

part 'parameter_refusals/hidden_representation_refusal.dart';
part 'parameter_refusals/nullable_representation_refusal.dart';
part 'parameter_refusals/positional_parameter_refusal.dart';
part 'parameter_refusals/private_parameter_type_refusal.dart';
part 'parameter_refusals/reserved_parameter_name_refusal.dart';
part 'parameter_refusals/type_outside_url_refusal.dart';
part 'parameter_refusals/unnamable_parameter_type_refusal.dart';
part 'parameter_refusals/unresolved_parameter_type_refusal.dart';

/// A parameter of a view that the route cannot pass, found while reading
/// the constructor of the view.
///
/// Each subclass is one reason. Its message, which the build stops with,
/// reads `The parameter "id" of ProductView` followed by the reason, and
/// the error points at the parameter in the source.
sealed class ParameterRefusal extends InvalidGenerationSource {
  /// The refusal of [parameter] of the view [view], for [reason].
  ParameterRefusal({required FormalParameterElement parameter, required String view, required String reason})
    : super('The parameter "${parameter.name ?? ''}" of $view $reason.', element: parameter);
}
