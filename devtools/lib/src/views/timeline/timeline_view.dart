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
import 'package:fiber_provider_devtools/src/model/events/provider_event.dart';
import 'package:fiber_provider_devtools/src/views/timeline/rebuild_tile.dart';
import 'package:fiber_provider_devtools/src/views/timeline/timeline_toolbar.dart';
import 'package:fiber_provider_devtools/src/views/timeline/useless_notify_tile.dart';
import 'package:fiber_provider_devtools/src/views/widgets/empty_message.dart';
import 'package:flutter/material.dart';

/// The live list of the rebuilds and useless notifies, newest first, under
/// its filters.
final class TimelineView extends StatelessWidget {
  /// The state holding the events and the filters.
  final ProviderController controller;

  /// The timeline of [controller].
  const TimelineView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final visible = controller.visibleEvents;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TimelineToolbar(controller: controller, shown: visible.length),
        const Divider(height: 1),
        Expanded(
          child: visible.isEmpty
              ? EmptyMessage(
                  message: controller.events.isEmpty
                      ? 'No event yet. Enable the tracking and interact with '
                            'the app: each ProviderBuilder build and each '
                            'useless notifyListeners() shows up here.'
                      : 'No event matches the filters.',
                )
              : ListView.builder(
                  key: const Key('timeline-list'),
                  itemCount: visible.length,
                  itemBuilder: (context, index) => switch (visible[index]) {
                    final RebuildEvent event => RebuildTile(
                      event: event,
                      notifier: controller.stats?.notifier(
                        controller.notifierIdOf(event),
                      ),
                    ),
                    final UselessNotifyEvent event => UselessNotifyTile(
                      event: event,
                    ),
                  },
                ),
        ),
      ],
    );
  }
}
