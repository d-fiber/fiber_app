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

import 'dart:async';

import 'package:fiber_provider_devtools/src/service/offline/fake_provider_service.dart';
import 'package:fiber_provider_devtools/src/service/offline/recorded_session.dart';
import 'package:fiber_provider_devtools/src/views/app/provider_dev_tools_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// The extension without an app: it replays the recorded session of
/// `assets/recorded/session.json` in a loop.
///
/// It shows a progress indicator while the asset loads, and owns the
/// [FakeProviderService] it creates.
final class DemoExtensionBody extends StatefulWidget {
  /// The extension in demo mode.
  const DemoExtensionBody({super.key});

  @override
  State<DemoExtensionBody> createState() => _DemoExtensionBodyState();
}

final class _DemoExtensionBodyState extends State<DemoExtensionBody> {
  FakeProviderService? _service;

  @override
  void initState() {
    super.initState();
    unawaited(_loadSession());
  }

  @override
  void dispose() {
    _service?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return switch (_service) {
      final service? => ProviderDevToolsBody(service: service),
      null => const Center(child: CircularProgressIndicator()),
    };
  }

  Future<void> _loadSession() async {
    final json = await rootBundle.loadString('assets/recorded/session.json');
    if (!mounted) return;
    setState(() {
      _service = FakeProviderService.fromSession(RecordedSession.decode(json))
        ..replay();
    });
  }
}
