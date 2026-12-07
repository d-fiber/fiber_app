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

import 'package:fiber_provider_devtools/src/model/events/provider_event.dart';
import 'package:fiber_provider_devtools/src/views/style/style_tokens.dart';
import 'package:fiber_provider_devtools/src/views/timeline/timeline_tile_frame.dart';
import 'package:fiber_provider_devtools/src/views/widgets/color_tag.dart';
import 'package:flutter/material.dart';

/// A row of the timeline for a `notifyListeners()` that rebuilt nothing,
/// in red, with the place it came from.
final class UselessNotifyTile extends StatelessWidget {
  /// The useless notify shown.
  final UselessNotifyEvent event;

  /// The row of [event].
  const UselessNotifyTile({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return TimelineTileFrame(
      accentColor: uselessColor,
      backgroundColor: uselessColor.withValues(alpha: 0.06),
      timestamp: event.timestamp,
      children: [
        Wrap(
          spacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              event.notifierLabel,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const ColorTag(color: uselessColor, text: 'useless notify'),
            Text('×${event.count} from this site'),
          ],
        ),
        SelectableText('from ${event.origin}', style: monospace),
      ],
    );
  }
}
