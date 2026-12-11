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
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

Future<BuildContext> _listIn(WidgetTester tester, FiberPlatform platform, {double? scrollbarThickness}) async {
  await tester.pumpWidget(
    Directionality(
      textDirection: TextDirection.ltr,
      child: ScrollConfiguration(
        behavior: FiberScrollBehavior(platform, scrollbarThickness: scrollbarThickness),
        child: ListView(
          children: <Widget>[for (var row = 0; row < 50; row++) SizedBox(height: 40, child: Text('$row'))],
        ),
      ),
    ),
  );
  return tester.element(find.byType(ListView));
}

void main() {
  group('FiberScrollBehavior', () {
    testWidgets('bounces on iOS', (tester) async {
      // Arrange
      final context = await _listIn(tester, FiberPlatform.ios);

      // Act
      final physics = const FiberScrollBehavior(FiberPlatform.ios).getScrollPhysics(context);

      // Assert
      expect(
        physics,
        isA<BouncingScrollPhysics>().having(
          (bouncing) => bouncing.decelerationRate,
          'decelerationRate',
          ScrollDecelerationRate.normal,
        ),
      );
    });

    testWidgets('bounces with the slowdown of a trackpad on macOS', (tester) async {
      // Arrange
      final context = await _listIn(tester, FiberPlatform.macos);

      // Act
      final physics = const FiberScrollBehavior(FiberPlatform.macos).getScrollPhysics(context);

      // Assert
      expect(
        physics,
        isA<BouncingScrollPhysics>().having(
          (bouncing) => bouncing.decelerationRate,
          'decelerationRate',
          ScrollDecelerationRate.fast,
        ),
      );
    });

    for (final platform in <FiberPlatform>[FiberPlatform.android, FiberPlatform.windows, FiberPlatform.linux]) {
      testWidgets('stops at the edges on ${platform.name}', (tester) async {
        // Arrange
        final context = await _listIn(tester, platform);

        // Act
        final physics = FiberScrollBehavior(platform).getScrollPhysics(context);

        // Assert
        expect(physics, isA<ClampingScrollPhysics>());
      });
    }

    testWidgets('stretches the content past the edges on Android', (tester) async {
      // Arrange
      const platform = FiberPlatform.android;

      // Act
      await _listIn(tester, platform);

      // Assert
      expect(find.byType(StretchingOverscrollIndicator), findsOneWidget);
      expect(find.byType(GlowingOverscrollIndicator), findsNothing);
    });

    for (final platform in <FiberPlatform>[
      FiberPlatform.ios,
      FiberPlatform.macos,
      FiberPlatform.windows,
      FiberPlatform.linux,
    ]) {
      testWidgets('shows no overscroll effect on ${platform.name}', (tester) async {
        // Arrange
        final target = platform;

        // Act
        await _listIn(tester, target);

        // Assert
        expect(find.byType(StretchingOverscrollIndicator), findsNothing);
        expect(find.byType(GlowingOverscrollIndicator), findsNothing);
      });
    }

    for (final platform in FiberPlatform.values) {
      testWidgets('${platform.isDesktop ? 'shows' : 'hides'} the scrollbar '
          'on ${platform.name}', (tester) async {
        // Arrange
        final target = platform;

        // Act
        await _listIn(tester, target);

        // Assert
        expect(find.byType(RawScrollbar), platform.isDesktop ? findsOneWidget : findsNothing);
      });
    }

    testWidgets('draws the scrollbar of a computer at its thickness', (tester) async {
      // Arrange
      const thickness = 12.0;

      // Act
      await _listIn(tester, FiberPlatform.linux, scrollbarThickness: thickness);

      // Assert
      expect(tester.widget<RawScrollbar>(find.byType(RawScrollbar)).thickness, thickness);
    });

    test('tells the lists when the thickness of the scrollbars changes', () {
      // Arrange
      const before = FiberScrollBehavior(FiberPlatform.macos, scrollbarThickness: 6);

      // Act
      final isChanging = const FiberScrollBehavior(FiberPlatform.macos, scrollbarThickness: 8).shouldNotify(before);

      // Assert
      expect(isChanging, isTrue);
    });

    test('drags with touch, a stylus and a trackpad, not a mouse', () {
      // Arrange
      const behavior = FiberScrollBehavior(FiberPlatform.windows);

      // Act
      final devices = behavior.dragDevices;

      // Assert
      expect(devices, contains(PointerDeviceKind.touch));
      expect(devices, contains(PointerDeviceKind.stylus));
      expect(devices, contains(PointerDeviceKind.trackpad));
      expect(devices, isNot(contains(PointerDeviceKind.mouse)));
    });

    test('tells its lists only when the platform changes', () {
      // Arrange
      const before = FiberScrollBehavior(FiberPlatform.ios);

      // Act
      final isSame = const FiberScrollBehavior(FiberPlatform.ios).shouldNotify(before);
      final isNotifyingOther = const FiberScrollBehavior(FiberPlatform.linux).shouldNotify(before);

      // Assert
      expect(isSame, isFalse);
      expect(isNotifyingOther, isTrue);
    });
  });
}
