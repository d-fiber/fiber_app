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
import 'package:fiber_app/src/app/platform/device_platform.dart';
import 'package:fiber_app/src/app/theme/core/shown_theme.dart';
import 'package:fiber_app/theme/desktop.dart';
import 'package:flutter_test/flutter_test.dart';

const DesktopStyle<String> _style = DesktopStyle<String>(macos: _macos, windows: _windows, linux: _linux);

String _macos() => 'macos';

String _windows() => 'windows';

String _linux() => 'linux';

void _show(DevicePlatform platform) {
  ShownTheme.current.adaptedPlatform = platform;
  addTearDown(ShownTheme.current.reset);
}

void main() {
  group('DesktopStyle', () {
    final expected = <DevicePlatform, String>{
      DevicePlatform.macos: 'macos',
      DevicePlatform.windows: 'windows',
      DevicePlatform.linux: 'linux',
      DevicePlatform.ios: 'macos',
      DevicePlatform.android: 'windows',
    };
    for (final MapEntry(key: platform, value: name) in expected.entries) {
      test('builds the $name value on ${platform.name}', () {
        // Arrange
        _show(platform);

        // Act
        final value = _style.current;

        // Assert
        expect(value, name);
      });
    }
  });
}
