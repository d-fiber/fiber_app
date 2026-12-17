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

import 'package:fiber_app/src/widgets/style/core/fiber_facet_kind.dart';
import 'package:fiber_app/src/widgets/style/core/fiber_facet_mixin.dart';
import 'package:fiber_app/src/widgets/style/core/fiber_style.dart';
import 'package:fiber_app/src/widgets/style/effect/state_event/fiber_state_event_facet.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The state event facet of a style: a style that mixes it in lets the app
/// set its [stateEvent], and its widget takes a `stateEvent:` to change it on one screen.
///
/// ```dart
/// final class CardStyle extends FiberStyle with HasStateEvent {
///   @override
///   final FiberStateEventFacet? stateEvent;
///
///   const CardStyle({this.stateEvent});
/// }
/// ```
@FiberFacetMixin(FiberFacetKind.stateEvent)
base mixin HasStateEvent on FiberStyle {
  /// The stateEvent of the style, left to the widget when null.
  FiberStateEventFacet? get stateEvent;

  @override
  List<FiberFacetKind> get facets => <FiberFacetKind>[...super.facets, FiberFacetKind.stateEvent];

  @override
  void props(ParityProps props) {
    super.props(props);
    props.value('stateEvent', stateEvent);
  }
}
