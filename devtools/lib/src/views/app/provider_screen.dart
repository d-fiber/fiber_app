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
import 'package:fiber_provider_devtools/src/views/controls/controls_bar.dart';
import 'package:fiber_provider_devtools/src/views/graph/graph_view.dart';
import 'package:fiber_provider_devtools/src/views/tables/tables_view.dart';
import 'package:fiber_provider_devtools/src/views/timeline/timeline_view.dart';
import 'package:flutter/material.dart';

/// The controls on top, then the Timeline, Builders & notifiers and Graph
/// tabs.
///
/// The error banner only shows while an app is connected: without one, the
/// status of the controls bar already says so.
final class ProviderScreen extends StatelessWidget {
  /// The state shown and changed by the screen.
  final ProviderController controller;

  /// The screen of [controller].
  const ProviderScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Material(
      child: DefaultTabController(
        length: 3,
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ControlsBar(controller: controller),
              if (controller.error case final error?
                  when controller.isConnected)
                MaterialBanner(
                  key: const Key('error-banner'),
                  content: Text(error),
                  leading: const Icon(Icons.warning_amber),
                  actions: const [SizedBox.shrink()],
                ),
              const TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                tabs: [
                  Tab(text: 'Timeline'),
                  Tab(text: 'Builders & notifiers'),
                  Tab(text: 'Graph'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    TimelineView(controller: controller),
                    TablesView(controller: controller),
                    GraphView(controller: controller),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
