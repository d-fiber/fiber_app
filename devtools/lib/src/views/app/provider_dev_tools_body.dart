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
import 'package:fiber_provider_devtools/src/service/provider_service.dart';
import 'package:fiber_provider_devtools/src/views/app/provider_screen.dart';
import 'package:flutter/material.dart';

/// The whole extension for a [service]: creates the controller, shows the
/// screen, and disposes the controller with it.
///
/// The service stays owned by the caller, which disposes it.
final class ProviderDevToolsBody extends StatefulWidget {
  /// The connection to the app.
  final ProviderService service;

  /// How often the stats are refreshed, or `null` to refresh only on demand.
  final Duration? pollInterval;

  /// The extension reading [service], refreshed every [pollInterval].
  const ProviderDevToolsBody({
    super.key,
    required this.service,
    this.pollInterval = const Duration(seconds: 1),
  });

  @override
  State<ProviderDevToolsBody> createState() => _ProviderDevToolsBodyState();
}

final class _ProviderDevToolsBodyState extends State<ProviderDevToolsBody> {
  late final _controller = ProviderController(
    service: widget.service,
    pollInterval: widget.pollInterval,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ProviderScreen(controller: _controller);
}
