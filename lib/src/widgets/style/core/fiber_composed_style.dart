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

import 'package:fiber_app/src/widgets/style/core/fiber_part.dart';
import 'package:fiber_app/src/widgets/style/core/fiber_style.dart';
import 'package:fiber_app/src/widgets/style/states/fiber_active_states.dart';
import 'package:fiber_app/src/widgets/style/states/fiber_resolve_context.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The style of a widget made of parts, such as a text field with its container, its placeholder and its helper text:
/// each part is a style with the facets of its own, and the style may declare facets of its own through its mixins too.
///
/// The generated widget takes one parameter per part, so that a screen changes the placeholder alone:
///
/// ```dart
/// enum SearchPart { container, placeholder }
///
/// final class SearchStyle extends FiberComposedStyle<SearchPart> {
///   final ContainerStyle? container;
///   final LabelStyle? placeholder;
///
///   const SearchStyle({this.container, this.placeholder});
///
///   @override
///   List<FiberPart<SearchPart>> get parts => <FiberPart<SearchPart>>[
///     if (container case final container?) FiberPart<SearchPart>(name: SearchPart.container, style: container),
///     if (placeholder case final placeholder?) FiberPart<SearchPart>(name: SearchPart.placeholder, style: placeholder),
///   ];
/// }
/// ```
///
/// A part follows the states of the whole widget, plus its own: the thumb of a switch follows the hover of the switch,
/// and its own drag, through [contextOfPart].
abstract base class FiberComposedStyle<P extends Enum> extends FiberStyle {
  /// A style made of parts.
  const FiberComposedStyle();

  /// The parts the style gives, each with its name; a part left unset is not in the list.
  List<FiberPart<P>> get parts;

  /// The style of the part [name], or null when the style leaves it unset.
  FiberStyle? partOf(P name) {
    for (final part in parts) {
      if (part.name == name) {
        return part.style;
      }
    }
    return null;
  }

  @override
  void props(ParityProps props) {
    super.props(props);
    props.value('parts', parts);
  }

  /// The context a part is resolved in: the context of the whole widget, with the states of the part joined to its
  /// states.
  ///
  /// ```dart
  /// final thumb = FiberComposedStyle.contextOfPart(switchContext, partStates: FiberActiveStates(isDragged: true));
  /// ```
  static FiberResolveContext contextOfPart(
    FiberResolveContext widget, {
    FiberActiveStates partStates = FiberActiveStates.none,
  }) => widget.copyWith(states: widget.states.union(partStates));
}
