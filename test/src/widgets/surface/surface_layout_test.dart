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

import '../../../support/surface_harness.dart';

void main() {
  group('sizing', () {
    testWidgets('takes its width and height, scaled with the text when asked', (tester) async {
      // Arrange
      const style = FiberSurfaceStyle(sizing: FiberSizingFacet(width: 120, height: 50, isScaledWithText: true));

      // Act
      await pumpSurface(
        tester,
        const FiberSurface(style: style, child: content),
        media: const MediaQueryData(size: Size(400, 600), textScaler: TextScaler.linear(2)),
      );

      // Assert
      expect(tester.getSize(find.byType(FiberSurface)), const Size(240, 100));
    });

    testWidgets('fills, hugs, keeps a ratio, stays within its bounds and its least target', (tester) async {
      // Arrange
      final cases = <FiberSizingFacet, Size>{
        const FiberSizingFacet(widthMode: FiberSizeMode.fill, height: 30): const Size(800, 30),
        const FiberSizingFacet(width: 300, widthMode: FiberSizeMode.hug, heightMode: FiberSizeMode.hug): const Size(
          100,
          40,
        ),
        const FiberSizingFacet(width: 100, aspectRatio: 2): const Size(100, 50),
        const FiberSizingFacet(minWidth: 150, minHeight: 60): const Size(150, 60),
        const FiberSizingFacet(maxWidth: 80, maxHeight: 30): const Size(80, 30),
        const FiberSizingFacet(isMinTargetKept: true, isShrinkWrapped: true): const Size(100, 48),
        const FiberSizingFacet(widthFactor: 0.5, heightMode: FiberSizeMode.fill, heightFactor: 0.1): const Size(
          400,
          60,
        ),
        const FiberSizingFacet(isExpanded: true): const Size(800, 40),
      };

      for (final entry in cases.entries) {
        // Act
        await pumpSurface(
          tester,
          FiberSurface(
            style: FiberSurfaceStyle(sizing: entry.key),
            child: content,
          ),
        );

        // Assert
        expect(tester.getSize(find.byType(FiberSurface)), entry.value, reason: '${entry.key}');
      }
    });

    testWidgets('takes the width of its content as asked, and sits on its baseline', (tester) async {
      // Arrange
      final cases = <FiberIntrinsicSize>[...FiberIntrinsicSize.values];

      for (final intrinsic in cases) {
        // Act
        await pumpSurface(
          tester,
          FiberSurface(
            style: FiberSurfaceStyle(sizing: FiberSizingFacet(intrinsicWidth: intrinsic, baseline: 20)),
            child: const Text('Hello', key: contentKey),
          ),
        );

        // Assert
        expect(tester.takeException(), isNull);
        expect(tester.getSize(find.byKey(contentKey)).width, greaterThan(0));
      }
    });

    testWidgets('shares the room of a row by its flex', (tester) async {
      // Arrange
      const style = FiberSurfaceStyle(sizing: FiberSizingFacet(flex: 1, flexFit: FlexFit.tight));

      // Act
      await pumpSurface(
        tester,
        const SizedBox(
          width: 300,
          child: Row(
            children: <Widget>[
              FiberSurface(style: style, child: content),
              SizedBox(width: 100),
            ],
          ),
        ),
      );

      // Assert
      expect(tester.getSize(find.byType(FiberSurface)).width, 200);
    });
  });

  group('spacing', () {
    testWidgets('pads its content, sets it within its margin and aligns it', (tester) async {
      // Arrange
      const style = FiberSurfaceStyle(
        sizing: FiberSizingFacet(width: 200, height: 100),
        spacing: FiberSpacingFacet(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.all(5),
          alignment: Alignment.bottomRight,
        ),
      );

      // Act
      await pumpSurface(tester, const FiberSurface(style: style, child: content));

      // Assert
      expect(tester.getSize(find.byType(FiberSurface)), const Size(210, 110));
      final surface = tester.getRect(find.byType(FiberSurface));
      expect(tester.getBottomRight(find.byKey(contentKey)), surface.bottomRight - const Offset(15, 15));
    });

    testWidgets('keeps clear of the system on the edges it names, as a padding or a margin', (tester) async {
      // Arrange
      const media = MediaQueryData(
        size: Size(400, 600),
        padding: EdgeInsets.fromLTRB(4, 20, 6, 30),
        viewPadding: EdgeInsets.fromLTRB(4, 20, 6, 34),
        viewInsets: EdgeInsets.only(bottom: 200),
        systemGestureInsets: EdgeInsets.symmetric(horizontal: 16),
      );
      final cases = <FiberSpacingFacet, Size>{
        const FiberSpacingFacet(safeAreaEdges: <FiberEdge>[FiberEdge.top, FiberEdge.bottom]): const Size(100, 90),
        const FiberSpacingFacet(
          safeAreaEdges: <FiberEdge>[FiberEdge.start, FiberEdge.end, FiberEdge.top, FiberEdge.bottom],
          isBottomPaddingKept: true,
          safeAreaMode: FiberSafeAreaMode.margin,
        ): const Size(
          110,
          94,
        ),
        const FiberSpacingFacet(insetKinds: <FiberInsetKind>[FiberInsetKind.statusBar, FiberInsetKind.navigationBar]):
            const Size(100, 90),
        const FiberSpacingFacet(insetKinds: <FiberInsetKind>[FiberInsetKind.keyboard]): const Size(100, 240),
        const FiberSpacingFacet(insetKinds: <FiberInsetKind>[FiberInsetKind.systemGestures]): const Size(132, 40),
        const FiberSpacingFacet(
          insetKinds: <FiberInsetKind>[FiberInsetKind.displayCutout],
          safeAreaMinimum: EdgeInsets.all(8),
        ): const Size(
          116,
          56,
        ),
        const FiberSpacingFacet(safeAreaEdges: <FiberEdge>[FiberEdge.top], safeAreaMode: FiberSafeAreaMode.ignore):
            const Size(100, 40),
        const FiberSpacingFacet(padding: EdgeInsets.all(2), isScaledWithText: true): const Size(104, 44),
      };

      for (final entry in cases.entries) {
        // Act
        await pumpSurface(
          tester,
          FiberSurface(
            style: FiberSurfaceStyle(spacing: entry.key),
            child: content,
          ),
          media: media,
        );

        // Assert
        expect(tester.getSize(find.byType(FiberSurface)), entry.value, reason: '${entry.key}');
      }
    });
  });

  group('content', () {
    testWidgets('gives its content the text and icon looks of its style, its text scale clamped', (tester) async {
      // Arrange
      const style = FiberSurfaceStyle(
        foreground: FiberForegroundFacet(
          color: FiberStates<Color>.all(Color(0xFF112233)),
          iconFill: FiberStates<double>.all(1),
          iconWeight: FiberStates<double>.all(500),
          iconGrade: FiberStates<double>.all(0),
          iconOpticalSize: FiberStates<double>.all(24),
          iconShadows: <Shadow>[Shadow(blurRadius: 1)],
          isIconTextScaled: true,
        ),
        typography: FiberTypographyFacet(
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          isSoftWrapped: true,
          minTextScale: 1,
          maxTextScale: 1.5,
        ),
      );

      // Act
      await pumpSurface(
        tester,
        const FiberSurface(
          style: style,
          child: Text('Hi', key: contentKey),
        ),
        media: const MediaQueryData(size: Size(400, 600), textScaler: TextScaler.linear(3)),
      );
      final context = tester.element(find.byKey(contentKey));

      // Assert
      final text = DefaultTextStyle.of(context);
      expect(text.style.color, const Color(0xFF112233));
      expect(text.textAlign, TextAlign.center);
      expect(text.maxLines, 2);
      final icon = IconTheme.of(context);
      expect(icon.color, const Color(0xFF112233));
      expect(icon.weight, 500);
      expect(MediaQuery.textScalerOf(context).scale(10), 15);
    });
  });

  group('semantics', () {
    testWidgets('tells a screen reader its role, labels and states', (tester) async {
      // Arrange
      final handle = tester.ensureSemantics();
      const style = FiberSurfaceStyle(
        accessibility: FiberAccessibilityFacet(
          label: 'Wi-Fi',
          hint: 'Turns the network on',
          value: 'On',
          role: FiberSemanticRole.toggle,
          sortKey: 1,
          identifier: 'wifi',
          tapHint: 'switch',
          longPressHint: 'settings',
          isContainer: true,
          controls: <String>['panel'],
          traversalParent: 'parent',
          isAccessibilityFocusBlocked: false,
        ),
      );
      var taps = 0;

      // Act
      await pumpSurface(
        tester,
        FiberSurface(style: style, isSelected: true, onTap: () => taps++, onLongPress: () {}, child: content),
      );
      final node = tester.getSemantics(find.byType(FiberSurface));
      tester.semantics.tap(find.semantics.byLabel('Wi-Fi'));
      await tester.pump(const Duration(milliseconds: 500));

      // Assert
      expect(
        node,
        matchesSemantics(
          label: 'Wi-Fi',
          hint: 'Turns the network on',
          value: 'On',
          identifier: 'wifi',
          hasToggledState: true,
          isToggled: true,
          hasEnabledState: true,
          isEnabled: true,
          hasTapAction: true,
          hasLongPressAction: true,
          onTapHint: 'switch',
          onLongPressHint: 'settings',
        ),
      );
      expect(taps, 1);
      handle.dispose();
    });

    testWidgets('spells out, speaks in its language, merges, leaves out and hides as asked', (tester) async {
      // Arrange
      final handle = tester.ensureSemantics();
      final cases = <FiberAccessibilityFacet>[
        const FiberAccessibilityFacet(label: 'AB12', isSpelledOut: true, labelLocale: Locale('fr')),
        const FiberAccessibilityFacet(label: 'Header', role: FiberSemanticRole.header, headingLevel: 2),
        const FiberAccessibilityFacet(role: FiberSemanticRole.checkbox, isMergingChildren: true, isLiveRegion: true),
        const FiberAccessibilityFacet(
          role: FiberSemanticRole.link,
          isExcludingChildren: true,
          isAccessibilityFocusBlocked: true,
        ),
        const FiberAccessibilityFacet(role: FiberSemanticRole.radio, traversalChild: 'child'),
        const FiberAccessibilityFacet(role: FiberSemanticRole.slider),
        const FiberAccessibilityFacet(role: FiberSemanticRole.image),
        const FiberAccessibilityFacet(role: FiberSemanticRole.textField),
        const FiberAccessibilityFacet(role: FiberSemanticRole.keyboardKey),
        const FiberAccessibilityFacet(label: 'Hidden', isHidden: true),
      ];

      for (final accessibility in cases) {
        // Act
        await pumpSurface(
          tester,
          FiberSurface(
            style: FiberSurfaceStyle(accessibility: accessibility),
            isSelected: true,
            onTap: () {},
            child: const Text('inside'),
          ),
        );

        // Assert
        expect(tester.takeException(), isNull, reason: '$accessibility');
      }
      expect(find.bySemanticsLabel('Hidden'), findsNothing);
      handle.dispose();
    });
  });
}
