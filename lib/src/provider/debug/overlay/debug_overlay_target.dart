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
import 'package:fiber_app/src/provider/debug/overlay/rebuild_overlay_kind.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// A widget tracked for the rebuild overlay: a `ProviderBuilder`, a
/// `ProviderOpacity` or a `ProviderPaint`.
@internal
abstract interface class DebugOverlayTarget {
  /// The number of the widget among those of its [kind], from 1.
  int get id;

  /// The name shown in the descriptions of its badge.
  String get label;

  /// The kind of widget.
  RebuildOverlayKind get kind;

  /// The state of the widget, `null` once disposed.
  State? get state;

  /// The builds or updates since the tracking was enabled or reset.
  int get count;

  /// The text of its badge: [count], prefixed by `o` for a
  /// `ProviderOpacity` and `p` for a `ProviderPaint`.
  String get badgeText;

  /// The color of its flash and of the border of its badge: the color of
  /// the reason of the last build for a `ProviderBuilder`, the render
  /// update color otherwise.
  Color get color;

  /// The explanation of the last build, `null` for opacity and paint
  /// widgets.
  RebuildExplanation? get lastRebuild;

  /// The `SchedulerBinding.currentSystemFrameTimeStamp` of the last build or
  /// update, `null` if there was none.
  Duration? get lastEventTime;

  /// The number of builds or updates after [time].
  int eventsSince(Duration time);
}
