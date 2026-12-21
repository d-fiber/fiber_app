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

import 'package:source_gen/source_gen.dart';

/// The values given to one `@NavigatorView`, read from its constant.
///
/// The builder cannot create a `NavigatorView`, which imports Flutter, so
/// it reads each field of the constant by its name.
extension type const NavigatorViewAnnotation(ConstantReader _constant) {
  /// The name of the view, in snake_case: its method is the same name in
  /// lowerCamelCase.
  String get name => _constant.read('name').stringValue;

  /// Whether the app starts on the view.
  bool get isInitial => _constant.read('isInitial').boolValue;

  /// Whether the back swipe of iOS closes the view.
  bool get isGesturePopAllowed => _constant.read('isGesturePopAllowed').boolValue;

  /// The `NavigatorTransition` constant given, `null` when it gives none.
  ConstantReader? get transition => switch (_constant.peek('transition')) {
    final transition? when !transition.isNull => transition,
    _ => null,
  };
}
