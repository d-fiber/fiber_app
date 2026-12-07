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
import 'package:fiber_app/src/navigator/builder/writing/methods/location_code.dart';

/// Checks that the route can pass [parameter] of the view [view]: named,
/// with a name the generated code leaves free, and of a type that
/// resolves (its import is there).
///
/// Throws a [PositionalParameterRefusal], a [ReservedParameterNameRefusal]
/// or an [UnresolvedParameterTypeRefusal] otherwise, in this order.
void checkParameter({
  required FormalParameterElement parameter,
  required String view,
}) {
  final name = parameter.name ?? '';
  if (parameter.isPositional) {
    throw PositionalParameterRefusal(parameter: parameter, view: view);
  }
  if (name.contains(r'$') || _namesOfGeneratedCode.contains(name)) {
    throw ReservedParameterNameRefusal(parameter: parameter, view: view);
  }
  if (parameter.type is InvalidType) {
    throw UnresolvedParameterTypeRefusal(parameter: parameter, view: view);
  }
}

/// The names the generated methods use in their body, which a parameter of
/// the same name would hide: the type argument `T` of the result, and the
/// functions that write a location.
const Set<String> _namesOfGeneratedCode = {'T', ...locationHelperNames};
