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

import 'package:fiber_app/src/state/debug/trace/stack_frames.dart'
    show debugNotifyCallSite;
import 'package:fiber_app/src/state/debug/trace/stack_frames.dart'
    show debugNotifyOrigin;
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('in web frames, the notifying method is the first app frame', () {
    // Arrange
    final stack = StackTrace.fromString('''
dart-sdk/lib/_internal/js_dev_runtime/patch/core_patch.dart 300:5     get current
package:fiber_app/src/state/debug/provider_debug.dart 712:30                          debugDispatcherNotify
package:fiber_app/src/state/propagation/dispatch/dispatcher.dart 118:7   [_onNotify]
package:flutter/src/foundation/change_notifier.dart 437:24            notifyListeners
cart_vm.dart 42:5                                                     toggle
package:test_api                                                      <fn>
cart_vm.dart 50:3                                                     toggleTwice
===== asynchronous gap ===========================
dart-sdk/lib/async/zone.dart 849:35                                   registerBinaryCallback
''');

    // Act
    final origin = debugNotifyOrigin(stack);
    final callSite = debugNotifyCallSite(stack);

    // Assert
    expect(origin, 'toggle (cart_vm.dart:42:5)');
    expect(callSite, 'toggle (cart_vm.dart:42:5)');
  });

  test('in VM frames, the notifying method is the first app frame', () {
    // Arrange
    final stack = StackTrace.fromString('''
#0      Dispatcher._onNotify (package:fiber_app/src/state/propagation/dispatch/dispatcher.dart:118:7)
#1      ChangeNotifier.notifyListeners (package:flutter/src/foundation/change_notifier.dart:437:24)
#2      CartVM.notifyListeners (package:app/cart_vm.dart:10:11)
#3      CartVM.toggle (package:app/cart_vm.dart:42:5)
#4      main.<anonymous closure> (file:///app/test/cart_test.dart:12:7)
''');

    // Act
    final origin = debugNotifyOrigin(stack);
    final callSite = debugNotifyCallSite(stack);

    // Assert
    expect(origin, 'CartVM.toggle (cart_vm.dart:42:5)');
    expect(callSite, 'CartVM.toggle (package:app/cart_vm.dart:42:5)');
  });

  test('the frames of the dispatch after the notify are left out', () {
    // Arrange
    final stack = StackTrace.fromString('''
#0      ChangeNotifier.notifyListeners (package:flutter/src/foundation/change_notifier.dart:437:24)
#1      Dispatcher.flush (package:fiber_app/src/state/propagation/flush/dispatcher.dart:88:5)
#2      debugDispatcherNotify (package:fiber_app/src/state/debug/provider_debug.dart:712:30)
#3      CartVM.toggle (package:app/cart_vm.dart:42:5)
''');

    // Act
    final origin = debugNotifyOrigin(stack);

    // Assert
    expect(origin, 'CartVM.toggle (cart_vm.dart:42:5)');
  });

  test('a stack of an unknown format gives its raw line', () {
    // Arrange
    final stack = StackTrace.fromString('notifyListeners\nsomewhere odd\n');

    // Act
    final origin = debugNotifyOrigin(stack);

    // Assert
    expect(origin, 'somewhere odd');
  });
}
