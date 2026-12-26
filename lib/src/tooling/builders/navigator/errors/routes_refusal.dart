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

import 'package:fiber_app/src/tooling/builders/navigator/errors/member_holder.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/view_declaration.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/view_folder.dart';
import 'package:fiber_app/src/tooling/builders/navigator/naming/identifier_problem.dart';
import 'package:source_gen/source_gen.dart';

part 'routes_refusals/folder_name_taken_refusal.dart';
part 'routes_refusals/initial_view_with_path_parameters_refusal.dart';
part 'routes_refusals/invalid_folder_name_refusal.dart';
part 'routes_refusals/several_initial_views_refusal.dart';
part 'routes_refusals/shared_class_name_refusal.dart';
part 'routes_refusals/shared_path_refusal.dart';
part 'routes_refusals/view_name_taken_refusal.dart';

/// Views that are each fine, but cannot become routes together: two of
/// them open the same path, or their folders clash in the generated
/// classes.
///
/// Each subclass is one reason. Its message, which the build stops with,
/// names the views or the folders involved and says what to change.
sealed class RoutesRefusal extends InvalidGenerationSource {
  /// The refusal with [message].
  RoutesRefusal(super.message);
}
