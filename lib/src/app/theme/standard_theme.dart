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

import 'package:fiber_app/src/app/platform/fiber_platform_family.dart';
import 'package:fiber_app/src/app/theme/desktop/fiber_theme.dart' as desktop;
import 'package:fiber_app/src/app/theme/fiber_app_theme.dart';
import 'package:fiber_app/src/app/theme/mobile/fiber_theme.dart' as mobile;
import 'package:fiber_app/src/app/theme/web/fiber_theme.dart' as web;
import 'package:flutter/foundation.dart';

/// The theme `FiberApp` shows when it is given none: the standard theme of
/// [family], a red brand on a light grey background in the font of the
/// system.
@internal
FiberAppTheme standardThemeOf(FiberPlatformFamily family) => switch (family) {
  FiberPlatformFamily.mobile => mobile.FiberTheme.standard,
  FiberPlatformFamily.desktop => desktop.FiberTheme.standard,
  FiberPlatformFamily.web => web.FiberTheme.standard,
};
