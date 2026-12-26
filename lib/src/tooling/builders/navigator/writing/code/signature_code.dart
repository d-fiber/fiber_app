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

import 'package:fiber_app/src/tooling/builders/navigator/model/view_declaration.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/view_parameter.dart';

/// The parameters of a method that opens [view] or gives its location, as
/// code, without the parentheses: empty when it takes none.
///
/// A single parameter is positional, a plain one in the path
/// (`StoreId storeId`), an optional one in the query (`[StoreId? storeId]`).
/// Two or more are named, required in the path and nullable in the query.
String signatureCode(ViewDeclaration view) => switch (view.parameters) {
  [] => '',
  [final PathParameter single] => '${single.type} ${single.name}',
  [final single] => '[${single.type}? ${single.name}]',
  final parameters => '{${parameters.map(_namedParameterCode).join(', ')}}',
};

/// [parameter] as a named parameter of the method.
String _namedParameterCode(ViewParameter parameter) => switch (parameter) {
  PathParameter() => 'required ${parameter.type} ${parameter.name}',
  QueryParameter() => '${parameter.type}? ${parameter.name}',
};
