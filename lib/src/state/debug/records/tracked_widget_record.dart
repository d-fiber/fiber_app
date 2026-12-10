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

import 'package:fiber_app/src/state/debug/overlay/debug_overlay_target.dart';
import 'package:fiber_app/src/state/debug/overlay/overlay_events.dart';
import 'package:fiber_app/src/state/debug/overlay/rebuild_overlay_kind_text.dart';
import 'package:fiber_app/src/state/debug/trace/creation_location.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// What the tracking knows of a widget it shows a badge for: a
/// `ProviderBuilder`, a `ProviderOpacity` or a `ProviderPaint`.
///
/// It names the widget by its type and creation line, and writes its badge
/// from its [kind] and [count]:
///
/// ```dart
/// record.creationLabel; // 'ProviderPaint<CartVM> @ cart_view.dart:12:5'
/// record.badgeText; // 'p3'
/// ```
@internal
abstract base class TrackedWidgetRecord with OverlayEvents implements DebugOverlayTarget {
  /// The runtime type of the widget.
  final String widgetType;

  /// Where the widget was created, see [debugCreationLocation].
  final String? location;

  @override
  State? state;

  /// The record of [state], named after its widget.
  TrackedWidgetRecord(State this.state)
    : widgetType = state.widget.runtimeType.toString(),
      location = debugCreationLocation(state.widget);

  /// The widget type, followed by [location] when it is known.
  String get creationLabel => location == null ? widgetType : '$widgetType @ $location';

  @override
  String get badgeText => '${kind.badgePrefix}$count';
}
