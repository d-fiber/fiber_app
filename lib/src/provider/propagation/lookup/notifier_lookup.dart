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

import 'package:fiber_app/src/provider/propagation/lookup/provider_not_found.dart';
import 'package:fiber_app/src/provider/propagation/scope/notifier_scope.dart';
import 'package:fiber_app/src/provider/propagation/scope/notifier_scope_element.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The notifier `T` exposed above [context], by exact type, rebuilding
/// [context] only when it is replaced by another instance.
///
/// Throws a [FlutterError] explaining the likely cause when there is none.
@internal
T lookUpNotifier<T extends ChangeNotifier>(BuildContext context) {
  final scope = _scopeOf<T>(context);
  final notifier = scope.notifier;
  context.dependOnInheritedElement(scope);
  return notifier;
}

/// The notifier `T` exposed above [context], without rebuilding [context]
/// when it is replaced: for a callback, a `create`, or a builder that runs
/// once.
@internal
T findNotifier<T extends ChangeNotifier>(BuildContext context) =>
    _scopeOf<T>(context).notifier;

NotifierScopeElement<T> _scopeOf<T extends ChangeNotifier>(
  BuildContext context,
) {
  final scope = context
      .getElementForInheritedWidgetOfExactType<NotifierScope<T>>();
  if (scope is NotifierScopeElement<T>) return scope;
  throw providerNotFoundError<T>(context);
}
