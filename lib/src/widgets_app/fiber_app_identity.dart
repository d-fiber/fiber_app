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

import 'package:fiber_parity/parity.dart';
import 'package:flutter/widgets.dart';

/// How the system names and colors the app: in its task switcher, and in
/// the tab of a browser.
///
/// The name and the color are not shown by the app itself but by the
/// system around it, so they stand apart from the pages and the theme.
/// [onGenerateTitle] takes over from [title] when it is given: it runs
/// below the localizations, so the name follows the language of the user.
///
/// ```dart
/// FiberApp(
///   services: FiberServices.initialize,
///   router: router,
///   identity: FiberAppIdentity(onGenerateTitle: (_) => S.app.title),
/// );
///
/// const FiberAppIdentity(title: 'Tasks', color: Color(0xFF3F51B5));
/// ```
@immutable
final class FiberAppIdentity with Parity {
  /// The color Android shows behind the app in the list of recent apps
  /// when [color] is left out: opaque blue.
  static const Color defaultColor = Color(0xFF2196F3);

  /// The name of the app in the task switcher of the system, and of the
  /// tab in a browser; empty by default.
  final String title;

  /// Builds the [title] in the language of the user, from a context that
  /// already reads the localizations.
  final GenerateAppTitle? onGenerateTitle;

  /// The color of the app in the task switcher of Android, see
  /// [defaultColor].
  final Color color;

  /// The name and the color of an app, each value left out set to its
  /// default.
  const FiberAppIdentity({
    this.title = '',
    this.onGenerateTitle,
    this.color = defaultColor,
  });

  @override
  void props(ParityProps props) => props
    ..value('title', title)
    ..value('onGenerateTitle', onGenerateTitle)
    ..value('color', color);
}
