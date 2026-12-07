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

import 'package:fiber_provider_devtools/src/model/overlay/overlay_badge.dart';
import 'package:fiber_provider_devtools/src/protocol/json/lenient_json.dart';

/// The answer of `ext.provider.overlay`: whether the on-device rebuild
/// overlay is shown, and its badges.
final class OverlayStatus {
  /// Whether the overlay is shown on the device.
  final bool isShown;

  /// The badges of the overlay; only [isShown] is displayed today.
  final List<OverlayBadge> entries;

  /// An overlay shown when [isShown], with [entries].
  const OverlayStatus({required this.isShown, this.entries = const []});

  /// The overlay described by [json]; entries that are not objects are
  /// skipped.
  factory OverlayStatus.fromJson(Map<String, Object?> json) => OverlayStatus(
    isShown: json['enabled'] == true,
    entries: [
      for (final entry in lenientObjects(json['entries']))
        OverlayBadge.fromJson(entry),
    ],
  );

  /// This overlay shown on the device when [isShown], hidden otherwise,
  /// with the same badges.
  OverlayStatus withShown(bool isShown) =>
      OverlayStatus(isShown: isShown, entries: entries);
}
