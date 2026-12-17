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

import 'package:fiber_app/src/widgets/style/context/fiber_states.dart';
import 'package:fiber_app/src/widgets/style/interaction/pointer/fiber_tooltip_style.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// How a widget answers the mouse, on a computer and in a browser: its cursor and its tooltip.
///
/// A phone or a tablet with a mouse connected reads it too, while the generated widgets of a mobile app leave it out:
///
/// ```dart
/// FiberPointerFacet(cursor: FiberStates<MouseCursor>(normal: SystemMouseCursors.click, disabled: SystemMouseCursors.basic));
/// ```
final class FiberPointerFacet with Parity {
  /// The cursor over the widget, per state.
  final FiberStates<MouseCursor>? cursor;

  /// The look and timing of the tooltip of the widget.
  final FiberTooltipStyle? tooltip;

  /// Whether the widget hides the widgets under it from the mouse.
  final bool? isOpaque;

  /// Whether a right click opens the menu of the widget.
  final bool? isContextMenuEnabled;

  /// Each value left unset unless given.
  const FiberPointerFacet({this.cursor, this.tooltip, this.isOpaque, this.isContextMenuEnabled});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberPointerFacet copyWith({
    FiberStates<MouseCursor>? Function()? cursor,
    FiberTooltipStyle? Function()? tooltip,
    bool? Function()? isOpaque,
    bool? Function()? isContextMenuEnabled,
  }) => FiberPointerFacet(
    cursor: cursor == null ? this.cursor : cursor(),
    tooltip: tooltip == null ? this.tooltip : tooltip(),
    isOpaque: isOpaque == null ? this.isOpaque : isOpaque(),
    isContextMenuEnabled: isContextMenuEnabled == null ? this.isContextMenuEnabled : isContextMenuEnabled(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberPointerFacet merge(FiberPointerFacet? other) => other == null
      ? this
      : FiberPointerFacet(
          cursor: other.cursor ?? cursor,
          tooltip: other.tooltip ?? tooltip,
          isOpaque: other.isOpaque ?? isOpaque,
          isContextMenuEnabled: other.isContextMenuEnabled ?? isContextMenuEnabled,
        );

  @override
  void props(ParityProps props) => props
    ..value('cursor', cursor)
    ..value('tooltip', tooltip)
    ..value('isOpaque', isOpaque)
    ..value('isContextMenuEnabled', isContextMenuEnabled);
}
