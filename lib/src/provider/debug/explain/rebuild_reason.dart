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

import 'package:flutter/painting.dart';

/// Why a `ProviderBuilder` called its builder, see `RebuildExplanation`.
enum RebuildReason {
  /// The first build, or the first one seen after the tracking was enabled.
  firstBuild(description: 'first build', color: Color(0xFF9E9E9E)),

  /// The notifier above was replaced by another instance.
  notifierChanged(
    description: 'notifier instance changed',
    color: Color(0xFFE53935),
  ),

  /// The parent rebuilt it with a new `ProviderBuilder` widget.
  parentRebuilt(description: 'parent rebuilt it', color: Color(0xFF8E24AA)),

  /// Notified while hidden (`TickerMode` disabled), evaluated when shown.
  shownAgain(
    description: 'shown again after being hidden',
    color: Color(0xFF1E88E5),
  ),

  /// The value returned by `select` changed after a notify.
  selectChanged(description: 'select changed', color: Color(0xFF43A047)),

  /// Notified, without `select`: it rebuilds on every notify.
  noSelect(description: 'notified (no select)', color: Color(0xFFFB8C00)),

  /// Anything else: an inherited dependency changed, a hot reload...
  other(
    description: 'other (dependency changed, hot reload, ...)',
    color: Color(0xFF6D4C41),
  );

  /// The reason in words, as the reports print it.
  final String description;

  /// The color of this reason in the rebuild overlay, see
  /// `ProviderDebug.showRebuildOverlay`.
  final Color color;

  const RebuildReason({required this.description, required this.color});
}
