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

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The page of one screen of the stack, as its route reads it: the screen,
/// whether another screen covers it, whether the back swipe of iOS closes
/// it, and who receives its result. [isCovered] puts the animations of the
/// screen to sleep.
@internal
abstract base class EntryRoutePage extends Page<Object?> {
  /// Whether another screen of the stack is on top of this one.
  final bool isCovered;

  /// A page keyed by [key], named [name] and carrying [arguments],
  /// covered when [isCovered].
  const EntryRoutePage({
    required LocalKey super.key,
    required String super.name,
    required Object super.arguments,
    required this.isCovered,
  });

  /// The screen.
  Widget get child;

  /// Whether the back swipe of iOS closes the screen.
  bool get isGesturePopAllowed;

  /// Gives [result] to the caller of `push`, once.
  void complete(Object? result);
}
