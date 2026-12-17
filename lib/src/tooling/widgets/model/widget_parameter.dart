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

import 'package:fiber_app/src/tooling/widgets/model/theme_code.dart';

/// A parameter of a generated widget: a field of the widget, a parameter of
/// each of its constructors and an argument of the primitive it builds.
///
/// No value of design is written in the generated code: a parameter is
/// nullable, and the primitive or [fallback] gives its value when a screen
/// gives none. Only a flag has a default, `true` or `false`.
///
/// ```dart
/// const WidgetParameter(name: 'color', type: 'Color?', docs: 'The color of the text.', fallback: ThemeCode.textColor);
/// ```
final class WidgetParameter {
  /// The name of the field and of the parameter.
  final String name;

  /// The type of the field, as written in the code, such as `Color?`.
  final String type;

  /// The documentation of the field, in one paragraph; a sentence about
  /// [fallback] follows when the theme has it.
  final String docs;

  /// Whether every constructor asks for it.
  final bool isRequired;

  /// The default of a flag, `true` or `false`, null for any other type.
  final String? flagDefault;

  /// The value of the theme the widget gives the primitive when the screen
  /// gives none.
  final ThemeCode? fallback;

  /// Whether the parameter turns required, of a type that is not nullable,
  /// when the theme lacks [fallback].
  final bool isRequiredWithoutFallback;

  /// The name of the argument of the primitive, [name] when null.
  final String? argument;

  /// A parameter.
  const WidgetParameter({
    required this.name,
    required this.type,
    required this.docs,
    this.isRequired = false,
    this.flagDefault,
    this.fallback,
    this.isRequiredWithoutFallback = false,
    this.argument,
  });
}
