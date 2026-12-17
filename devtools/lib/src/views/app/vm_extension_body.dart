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
import 'package:fiber_provider_devtools/src/service/vm/vm_provider_service.dart';
import 'package:fiber_provider_devtools/src/views/app/provider_dev_tools_body.dart';
import 'package:material_ui/material_ui.dart';

/// The extension connected to the app that DevTools inspects.
///
/// It must sit below `DevToolsExtension`, which sets up the connection to
/// the app. It owns its [VmProviderService] and disposes it with itself.
final class VmExtensionBody extends StatefulWidget {
  /// The extension talking to the inspected app.
  const VmExtensionBody({super.key});

  @override
  State<VmExtensionBody> createState() => _VmExtensionBodyState();
}

final class _VmExtensionBodyState extends State<VmExtensionBody> {
  late final _service = VmProviderService(serviceManager);

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ProviderDevToolsBody(service: _service);
}
