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
import 'package:flutter/material.dart';

/// How the extension sees the app, as the controls bar shows it.
enum ConnectionStatus {
  /// No app is connected: the controls are disabled.
  disconnected(label: 'No app connected', color: Colors.grey),

  /// An app is connected, but its `provider` service extensions do not
  /// answer: a release build, or no `ProviderBuilder` built yet.
  notAnswering(
    label: 'Connected (provider not answering)',
    color: Colors.orange,
  ),

  /// An app is connected and answers.
  connected(label: 'Connected', color: Colors.green);

  /// The text written next to the dot.
  final String label;

  /// The color of the dot.
  final Color color;

  const ConnectionStatus({required this.label, required this.color});

  /// The status of the app [controller] talks to.
  static ConnectionStatus of(ProviderController controller) {
    if (!controller.isConnected) return disconnected;
    return controller.error == null ? connected : notAnswering;
  }
}
