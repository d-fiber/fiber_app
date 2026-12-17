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

import 'package:fiber_app/src/widgets/style/core/fiber_style.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// A named part of a widget made of parts, such as the container or the
/// placeholder of a text field, with the style of that part.
///
/// The names come from an enum of the widget, so that a part is never
/// misspelled:
///
/// ```dart
/// enum TextFieldPart { container, placeholder }
///
/// FiberPart<TextFieldPart>(name: TextFieldPart.placeholder, style: placeholder);
/// ```
final class FiberPart<P extends Enum> with Parity {
  /// The name of the part.
  final P name;

  /// The style of the part, with the facets the part declares.
  final FiberStyle style;

  /// The part [name], drawn with [style].
  const FiberPart({required this.name, required this.style});

  @override
  void props(ParityProps props) => props
    ..value('name', name)
    ..value('style', style);
}
