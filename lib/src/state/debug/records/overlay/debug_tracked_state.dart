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

import 'package:fiber_app/src/state/debug/records/overlay/rebuild_overlay_kind.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The state of a `ProviderBuilder`, a `ProviderOpacity` or a `ProviderPaint`, as
/// the tracking sees it.
///
/// The tracking reads it to adopt the widgets built before it was enabled,
/// without depending on the widgets.
@internal
abstract interface class DebugTrackedState {
  /// The kind of widget it belongs to.
  RebuildOverlayKind get debugOverlayKind;

  /// The `debugLabel` of a `ProviderBuilder`, `null` for the other widgets.
  String? get debugLabel;

  /// The `child` of a `ProviderBuilder`, `null` for the other widgets.
  Widget? get debugChild;
}
