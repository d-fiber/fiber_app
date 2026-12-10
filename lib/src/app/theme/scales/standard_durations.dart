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

import 'package:fiber_app/src/app/theme/scales/fiber_durations.dart';
import 'package:flutter/foundation.dart';

/// The durations of an app that gives no theme, the same values
/// `fiber create` writes for a new app.
@internal
base class StandardDurations extends FiberDurations {
  /// The durations of the standard theme.
  const StandardDurations();

  @override
  Duration get instant => const Duration(milliseconds: 50);

  @override
  Duration get fastest => const Duration(milliseconds: 100);

  @override
  Duration get faster => const Duration(milliseconds: 200);

  @override
  Duration get fast => const Duration(milliseconds: 250);

  @override
  Duration get normal => const Duration(milliseconds: 300);

  @override
  Duration get slow => const Duration(milliseconds: 500);

  @override
  Duration get slower => const Duration(milliseconds: 1000);

  @override
  Duration get slowest => const Duration(milliseconds: 1500);

  @override
  Duration get themeChange => normal;
}
