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
import 'package:fiber_provider_devtools/src/model/stats/notifier_info.dart';
import 'package:fiber_provider_devtools/src/views/style/style_tokens.dart';
import 'package:fiber_provider_devtools/src/views/timeline/timeline_tile_frame.dart';
import 'package:fiber_provider_devtools/src/views/widgets/reason_chip.dart';
import 'package:flutter/material.dart';

/// A row of the timeline for one build of a `ProviderBuilder`: its label,
/// reason, notifier, the changes of the selected value and the origin of the
/// notify.
final class RebuildTile extends StatelessWidget {
  /// The build shown.
  final RebuildEvent event;

  /// The notifier of the builder, or `null` when unknown.
  final NotifierInfo? notifier;

  /// The row of [event], whose builder listens to [notifier].
  const RebuildTile({super.key, required this.event, this.notifier});

  @override
  Widget build(BuildContext context) {
    final hintStyle = TextStyle(color: Theme.of(context).hintColor);
    return TimelineTileFrame(
      accentColor: event.reason.color,
      timestamp: event.timestamp,
      children: [
        _RebuildHeader(event: event, notifier: notifier),
        for (final change in event.changes)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: SelectableText(change, style: monospace),
          ),
        if (event.hiddenChanges > 0)
          Text('... ${event.hiddenChanges} more changes', style: hintStyle),
        if (event.detail case final detail?) Text(detail, style: hintStyle),
        if (event.origin case final origin?) _OriginLine(origin),
      ],
    );
  }
}

final class _RebuildHeader extends StatelessWidget {
  final RebuildEvent event;
  final NotifierInfo? notifier;

  const _RebuildHeader({required this.event, required this.notifier});

  @override
  Widget build(BuildContext context) {
    final hintStyle = TextStyle(color: Theme.of(context).hintColor);
    return Wrap(
      spacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(event.label, style: const TextStyle(fontWeight: FontWeight.bold)),
        ReasonChip(event: event),
        if (notifier case final notifier?)
          Text(notifier.label, style: hintStyle),
        if (event.notifies > 1)
          Text('${event.notifies} notifies', style: hintStyle),
      ],
    );
  }
}

final class _OriginLine extends StatelessWidget {
  final String origin;

  const _OriginLine(this.origin);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Row(
        children: [
          Icon(Icons.call_made, size: 14, color: Theme.of(context).hintColor),
          const SizedBox(width: 4),
          Expanded(child: SelectableText('after $origin', style: monospace)),
        ],
      ),
    );
  }
}
