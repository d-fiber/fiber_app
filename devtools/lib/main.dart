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

import 'package:devtools_extensions/devtools_extensions.dart';
import 'package:fiber_provider_devtools/src/views/app/demo_extension_body.dart';
import 'package:fiber_provider_devtools/src/views/app/vm_extension_body.dart';
import 'package:flutter/material.dart';

/// Whether the extension replays a recorded session instead of reading a
/// running app.
///
/// Turn it on with `--dart-define=provider_demo=true` to work on the UI
/// without starting an app.
const demoMode = bool.fromEnvironment('provider_demo');

void main() {
  runApp(const ProviderDevToolsExtension());
}

/// The `provider` tab of DevTools.
///
/// It shows the rebuilds and useless notifies of the inspected app, or of a
/// recorded session in [demoMode].
final class ProviderDevToolsExtension extends StatelessWidget {
  /// The extension, connected to DevTools.
  const ProviderDevToolsExtension({super.key});

  @override
  Widget build(BuildContext context) {
    return const DevToolsExtension(
      child: demoMode ? DemoExtensionBody() : VmExtensionBody(),
    );
  }
}
