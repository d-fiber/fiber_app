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

import 'package:fiber_app/desktop.dart';
import 'package:fiber_app/src/app/theme/core/shown_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

const DesktopValue<String> _value = DesktopValue<String>(macos: 'macos', windows: 'windows', linux: 'linux');

const DesktopValue<String Function()> _style = DesktopValue<String Function()>(
  macos: _macos,
  windows: _windows,
  linux: _linux,
);

String _macos() => 'macos';

String _windows() => 'windows';

String _linux() => 'linux';

void _show(DevicePlatform platform) {
  ShownTheme.current.adaptedPlatform = platform;
  addTearDown(ShownTheme.current.reset);
}

void main() {
  group('DesktopValue', () {
    final expected = <DevicePlatform, String>{
      DevicePlatform.macos: 'macos',
      DevicePlatform.windows: 'windows',
      DevicePlatform.linux: 'linux',
      DevicePlatform.ios: 'macos',
      DevicePlatform.android: 'windows',
    };
    for (final MapEntry(key: platform, value: name) in expected.entries) {
      test('gives the $name value on ${platform.name}', () {
        // Arrange
        _show(platform);

        // Act
        final value = _value.current;

        // Assert
        expect(value, name);
      });
    }

    test('follows the platform a test forces outside the root of the app', () {
      // Arrange
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);

      // Act
      final value = _value.current;

      // Assert
      expect(value, 'linux');
    });

    test('gives the function of the system, for a style built at run time', () {
      // Arrange
      _show(DevicePlatform.windows);

      // Act
      final value = _style.current();

      // Assert
      expect(value, 'windows');
    });
  });
}
