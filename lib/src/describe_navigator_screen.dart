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

import 'package:fiber_analytika/analytika.dart';
import 'package:fiber_analytika_capture/analytika_capture.dart';
import 'package:fiber_navigator/navigator.dart';
import 'package:flutter/widgets.dart';

/// The name of the screen of a location no route of an `AppRouter` opens.
const ScreenName notFoundScreen = ScreenName('notFound');

/// The screen a route of an `AppRouter` shows, as the analytics record it:
/// named by the pattern of its route, such as `/store/:storeId`, with the
/// parameters of its path and of its query, `null` for a route of another
/// router.
///
/// With it, the visits of `/store/12` and `/store/40` count as one screen,
/// with the store as a parameter. `FiberApp.initialize()` already sets it;
/// an app without `FiberApp` sets it itself:
///
/// ```dart
/// AnalytikaCapture.describer = describeNavigatorScreen;
/// ```
///
/// A location no route matches, which shows the not found screen, is
/// named [notFoundScreen], without parameters: its path may hold anything,
/// an id included.
ScreenDescription? describeNavigatorScreen(RouteSettings settings) {
  final state = settings.arguments;
  if (state is! RouteState) return null;
  final pattern = state.pattern;
  if (pattern == null) return const ScreenDescription(name: notFoundScreen);
  return ScreenDescription(
    name: ScreenName(pattern.path),
    parameters: [
      for (final MapEntry(:key, :value) in state.pathParameters.entries)
        ScreenParameter(
          name: ScreenParameterName(key),
          value: value,
          source: ScreenParameterSource.path,
        ),
      for (final MapEntry(:key, :value) in state.queryParameters.entries)
        ScreenParameter(
          name: ScreenParameterName(key),
          value: value,
          source: ScreenParameterSource.query,
        ),
    ],
  );
}
