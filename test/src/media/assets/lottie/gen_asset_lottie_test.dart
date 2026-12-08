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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../assets/support/fake_asset_bundle.dart';
import '../../../../assets/support/fixtures.dart';

/// Shows [lottie] and waits for it to load, then gives the duration its
/// `onLoaded` reported, `null` when it never loaded.
Future<Duration?> _loadedDuration({
  required WidgetTester tester,
  required GenAssetLottie lottie,
  required String fixture,
}) async {
  Duration? loaded;
  final bundle = FakeAssetBundle({lottie.path: fixtureBytes(fixture)});
  await tester.runAsync(() async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: lottie.lottie(
          width: 10,
          height: 10,
          isAnimated: false,
          bundle: bundle,
          onLoaded: (duration) => loaded = duration,
        ),
      ),
    );
    for (var tries = 0; tries < 50 && loaded == null; tries++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
  });
  await tester.pump();
  return loaded;
}

void main() {
  testWidgets('a JSON animation loads and gives its duration', (tester) async {
    // Arrange
    const lottie = GenAssetLottie('assets/animations/dot.json');

    // Act
    final duration = await _loadedDuration(
      tester: tester,
      lottie: lottie,
      fixture: 'lottie/dot.json',
    );

    // Assert
    expect(duration, const Duration(seconds: 2));
  });

  testWidgets('a .lottie archive loads and gives its duration', (tester) async {
    // Arrange
    const lottie = GenAssetLottie('assets/animations/dot.lottie');

    // Act
    final duration = await _loadedDuration(
      tester: tester,
      lottie: lottie,
      fixture: 'lottie/dot.lottie',
    );

    // Assert
    expect(duration, const Duration(seconds: 2));
  });
}
