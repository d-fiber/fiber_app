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

import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app_example/src/rows_router.dart';
import 'package:flutter/widgets.dart' hide runApp;

Future<void> main() => runApp(widgetsExample());

/// A list and the page of a row, under [FiberWidgetsApp]: run it on a Mac,
/// a PC, a phone and in a browser to feel each system's scrolling and keys.
///
/// It behaves like [platform], the device when null.
FiberApp widgetsExample({FiberPlatform? platform}) => FiberApp(
  services: _noServices,
  router: rowsRouter,
  identity: const FiberAppIdentity(title: 'Fiber widgets'),
  platform: platform,
  builder: (context, child) => ColoredBox(
    color: const Color(0xFFFFFFFF),
    child: DefaultTextStyle(
      style: const TextStyle(color: Color(0xFF1C1B1F), fontSize: 16),
      child: child ?? const SizedBox(),
    ),
  ),
);

/// The services of the example, which has none: an app gives the
/// generated `FiberServices.initialize`.
Future<void> _noServices() async {}
