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

import 'package:fiber_app/src/platform/device_platform.dart';
import 'package:fiber_app/src/theme/core/shown_theme.dart';
import 'package:fiber_app/src/theme/families/desktop/base_icon_sizes.dart' as desktop;
import 'package:fiber_app/src/theme/families/mobile/base_icon_sizes.dart' as mobile;
import 'package:fiber_app/src/theme/families/web/base_icon_sizes.dart' as web;
import 'package:fiber_app/src/theme/tokens/space/sizes/family_icon_sizes.dart';
import 'package:flutter_test/flutter_test.dart';

final class _MobileIconSizes extends mobile.BaseIconSizes {
  const _MobileIconSizes();

  double get large => 32;
}

final class _DesktopIconSizes extends desktop.BaseIconSizes {
  const _DesktopIconSizes();
}

final class _WebIconSizes extends web.BaseIconSizes {
  const _WebIconSizes();
}

final class _OwnIconSizes extends mobile.BaseIconSizes {
  const _OwnIconSizes();

  @override
  double get standard => 20;
}

void main() {
  test('draws an icon of a phone at 24 on Android and 22 on Apple systems', () {
    // Act
    final sizes = _standardOn(const _MobileIconSizes());

    // Assert
    expect(sizes, <double>[24, 22, 22, 24, 24]);
  });

  test('draws an icon of a computer at 16 on every computer', () {
    // Act
    final sizes = _standardOn(const _DesktopIconSizes());

    // Assert
    expect(sizes, <double>[16, 16, 16, 16, 16]);
  });

  test('draws an icon of a page at 24 in every browser', () {
    // Act
    final sizes = _standardOn(const _WebIconSizes());

    // Assert
    expect(sizes, <double>[24, 24, 24, 24, 24]);
  });

  test('keeps the sizes the app adds and the standard size it writes', () {
    // Act
    const added = _MobileIconSizes();
    final own = _standardOn(const _OwnIconSizes());

    // Assert
    expect(added.large, 32);
    expect(own, <double>[20, 20, 20, 20, 20]);
  });
}

/// The standard size of [sizes] on each system, in the order of
/// [DevicePlatform.values].
List<double> _standardOn(FamilyIconSizes sizes) {
  addTearDown(ShownTheme.current.reset);
  final standards = <double>[];
  for (final platform in DevicePlatform.values) {
    ShownTheme.current.adaptedPlatform = platform;
    standards.add(sizes.standard);
  }
  return standards;
}
