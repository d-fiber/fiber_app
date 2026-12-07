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

import 'package:fiber_provider_devtools/src/controller/provider_controller.dart';
import 'package:fiber_provider_devtools/src/controller/timeline/timeline_kind.dart';
import 'package:fiber_provider_devtools/src/model/ids/notifier_id.dart';
import 'package:fiber_provider_devtools/src/model/stats/notifier_info.dart';
import 'package:fiber_provider_devtools/src/views/widgets/labeled_checkbox.dart';
import 'package:flutter/material.dart';

/// The filters of the timeline, its pause and clear buttons, and how many
/// events are shown.
final class TimelineToolbar extends StatelessWidget {
  /// The state holding the events and the filters.
  final ProviderController controller;

  /// How many events match the filters.
  final int shown;

  /// The toolbar of [controller], [shown] events being visible.
  const TimelineToolbar({
    super.key,
    required this.controller,
    required this.shown,
  });

  @override
  Widget build(BuildContext context) {
    final pauseNote = controller.isPaused
        ? ', paused (${controller.droppedEvents} ignored)'
        : '';
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Wrap(
        spacing: 12,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          SizedBox(
            width: 260,
            child: TextField(
              key: const Key('timeline-filter'),
              decoration: const InputDecoration(
                isDense: true,
                prefixIcon: Icon(Icons.search, size: 18),
                hintText: 'Filter: label, origin, change...',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => controller.query = value,
            ),
          ),
          _NotifierFilter(controller),
          _KindFilter(controller),
          LabeledCheckbox(
            key: const Key('hide-first-builds'),
            label: 'Hide first builds',
            value: !controller.showsFirstBuilds,
            onChanged: (hides) => controller.showsFirstBuilds = !hides,
          ),
          IconButton(
            key: const Key('pause-button'),
            tooltip: controller.isPaused ? 'Resume' : 'Pause',
            icon: Icon(controller.isPaused ? Icons.play_arrow : Icons.pause),
            onPressed: controller.togglePause,
          ),
          IconButton(
            key: const Key('clear-button'),
            tooltip: 'Clear the timeline',
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: controller.clearTimeline,
          ),
          Text(
            '$shown / ${controller.events.length} events$pauseNote',
            key: const Key('timeline-count'),
          ),
        ],
      ),
    );
  }
}

/// Shows "All notifiers" when the filtered notifier is no longer in the
/// stats, since a dropdown value must be one of its items.
final class _NotifierFilter extends StatelessWidget {
  final ProviderController controller;

  const _NotifierFilter(this.controller);

  @override
  Widget build(BuildContext context) {
    final notifiers = controller.stats?.notifiers ?? const <NotifierInfo>[];
    final filter = controller.notifierFilter;
    final selected = notifiers.any((notifier) => notifier.id == filter)
        ? filter
        : null;
    return DropdownButton<NotifierId?>(
      key: const Key('notifier-filter'),
      value: selected,
      hint: const Text('All notifiers'),
      items: [
        const DropdownMenuItem<NotifierId?>(child: Text('All notifiers')),
        for (final notifier in notifiers)
          DropdownMenuItem<NotifierId?>(
            value: notifier.id,
            child: Text(notifier.label),
          ),
      ],
      onChanged: (value) => controller.notifierFilter = value,
    );
  }
}

final class _KindFilter extends StatelessWidget {
  final ProviderController controller;

  const _KindFilter(this.controller);

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<TimelineKind>(
      key: const Key('kind-filter'),
      showSelectedIcon: false,
      segments: const [
        ButtonSegment(value: TimelineKind.all, label: Text('All')),
        ButtonSegment(value: TimelineKind.rebuilds, label: Text('Rebuilds')),
        ButtonSegment(
          value: TimelineKind.uselessNotifies,
          label: Text('Useless notifies'),
        ),
      ],
      selected: {controller.kind},
      onSelectionChanged: (selection) => controller.kind = selection.single,
    );
  }
}
