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

@TestOn('browser')
library;

import 'dart:ui_web' as ui_web;

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter_test/flutter_test.dart';

final class _Visitor {
  final String navigatorPlatform;
  final String userAgent;
  final int maxTouchPoints;
  final FiberPlatform expected;

  const _Visitor({
    required this.navigatorPlatform,
    required this.userAgent,
    required this.maxTouchPoints,
    required this.expected,
  });
}

const List<_Visitor> _visitors = <_Visitor>[
  _Visitor(
    navigatorPlatform: 'iPhone',
    userAgent: 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X)',
    maxTouchPoints: 5,
    expected: FiberPlatform.ios,
  ),
  _Visitor(
    navigatorPlatform: 'MacIntel',
    userAgent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)',
    maxTouchPoints: 5,
    expected: FiberPlatform.ios,
  ),
  _Visitor(
    navigatorPlatform: 'MacIntel',
    userAgent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)',
    maxTouchPoints: 0,
    expected: FiberPlatform.macos,
  ),
  _Visitor(
    navigatorPlatform: 'Win32',
    userAgent: 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)',
    maxTouchPoints: 10,
    expected: FiberPlatform.windows,
  ),
  _Visitor(
    navigatorPlatform: 'Linux x86_64',
    userAgent: 'Mozilla/5.0 (X11; Linux x86_64)',
    maxTouchPoints: 0,
    expected: FiberPlatform.linux,
  ),
];

void main() {
  tearDown(() => ui_web.browser.debugOperatingSystemOverride = null);

  group('FiberPlatform in a browser', () {
    for (final visitor in _visitors) {
      test('is ${visitor.expected.name} for ${visitor.navigatorPlatform} '
          'with ${visitor.maxTouchPoints} touch points', () {
        // Arrange
        ui_web.browser.debugOperatingSystemOverride = ui_web.browser
            .detectOperatingSystem(
              overridePlatform: visitor.navigatorPlatform,
              overrideMaxTouchPoints: visitor.maxTouchPoints,
            );

        // Act
        final platform = FiberPlatform.current;

        // Assert
        expect(platform, visitor.expected, reason: visitor.userAgent);
      });
    }
  });
}
