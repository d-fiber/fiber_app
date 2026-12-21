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

import 'package:flutter/widgets.dart';

/// The texts of an app, in every language it is written in, as the root of the app
/// takes them: the `S.delegate` the strings tool generates.
///
/// A `LocalizationsDelegate` alone does not say which languages it has.
/// This one does, with [supportedLocales], so the root of the app takes the strings
/// in one value: it shows the language of the device when the strings have
/// it, the first of [supportedLocales] otherwise, and follows the device
/// when its language changes.
///
/// ```dart
/// App(router: router(), title: () => S.app.title, theme: const Theme(), strings: S.delegate);
/// ```
///
/// The strings tool writes the delegate: an app never extends it by hand,
/// except a test that gives the root of the app texts of its own.
abstract base class BaseStringsDelegate<T> extends LocalizationsDelegate<T> {
  /// The texts of an app.
  const BaseStringsDelegate();

  /// One locale per language of the texts, the first one shown when the
  /// device speaks none of them.
  List<Locale> get supportedLocales;
}
