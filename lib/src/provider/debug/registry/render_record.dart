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

import 'package:fiber_app/src/provider/debug/explain/rebuild_explanation.dart';
import 'package:fiber_app/src/provider/debug/overlay/debug_overlay_target.dart';
import 'package:fiber_app/src/provider/debug/overlay/overlay_events.dart';
import 'package:fiber_app/src/provider/debug/overlay/rebuild_overlay_kind.dart';
import 'package:fiber_app/src/provider/debug/overlay/render_update_color.dart';
import 'package:fiber_app/src/provider/debug/trace/creation_location.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// What the tracking knows of a `ProviderOpacity` or a `ProviderPaint`, for
/// the rebuild overlay.
@internal
final class RenderRecord with OverlayEvents implements DebugOverlayTarget {
  @override
  final int id;
  @override
  final RebuildOverlayKind kind;

  /// The runtime type of the widget.
  final String widgetType;

  /// Where the widget was created, see [debugCreationLocation].
  final String? location;
  @override
  State? state;

  /// The render object updates since the tracking was enabled or reset.
  int updates = 0;

  /// The record number [id] of [state], whose widget is of [kind].
  RenderRecord({
    required this.id,
    required State this.state,
    required this.kind,
  }) : widgetType = state.widget.runtimeType.toString(),
       location = debugCreationLocation(state.widget);

  @override
  int get count => updates;

  @override
  String get label => location == null ? widgetType : '$widgetType @ $location';

  @override
  String get badgeText => switch (kind) {
    RebuildOverlayKind.opacity => 'o$count',
    RebuildOverlayKind.builder || RebuildOverlayKind.paint => 'p$count',
  };

  @override
  Color get color => providerRenderUpdateColor;

  @override
  RebuildExplanation? get lastRebuild => null;

  @override
  void onEvent() {
    updates++;
    super.onEvent();
  }

  /// Sets its update counter back to zero.
  void resetCounts() {
    updates = 0;
    resetEvents();
  }
}
