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

import 'dart:async';

import 'package:fiber_app/mobile.dart';
import 'package:flutter/widgets.dart' hide Text;
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/surface_harness.dart';

const Key _leadingKey = Key('leading');
const Key _trailingKey = Key('trailing');
const Widget _leading = SizedBox(key: _leadingKey, width: 16, height: 16);
const Widget _trailing = SizedBox(key: _trailingKey, width: 16, height: 16);

const ButtonStyle _plain = ButtonStyle(spacing: SpacingFacet(gap: 8));

const ButtonStyle _delayed = ButtonStyle(activation: ActivationFacet(loadingDelay: Duration(milliseconds: 100)));

ButtonStyle _layout(LayoutFacet layout) => ButtonStyle(spacing: const SpacingFacet(gap: 8), layout: layout);

Future<void> _pumpLoading({
  required WidgetTester tester,
  required ButtonStyle style,
  Widget? leading,
  Widget? trailing,
}) => pumpSurface(
  tester: tester,
  surface: RawButton(label: 'Save', style: style, isLoading: true, onTap: () {}, leading: leading, trailing: trailing),
);

void main() {
  group('content', () {
    testWidgets('shows the label between its leading and trailing slots, apart by the gap', (tester) async {
      // Act
      await pumpSurface(
        tester: tester,
        surface: RawButton(label: 'Save', style: _plain, onTap: () {}, leading: _leading, trailing: _trailing),
      );

      // Assert
      final label = tester.getRect(find.text('Save'));
      expect(tester.getTopRight(find.byKey(_leadingKey)).dx, label.left - 8);
      expect(tester.getTopLeft(find.byKey(_trailingKey)).dx, label.right + 8);
      expect(find.byType(RawSpinner), findsNothing);
    });

    testWidgets('writes the label in the case of the typography', (tester) async {
      // Arrange
      const cases = <TextCase, String>{
        TextCase.upper: 'SAVE THE TASK',
        TextCase.lower: 'save the task',
        TextCase.title: 'Save The Task',
        TextCase.none: 'save the Task',
      };

      for (final MapEntry(key: textCase, value: shown) in cases.entries) {
        // Act
        await pumpSurface(
          tester: tester,
          surface: RawButton(
            label: 'save the Task',
            style: ButtonStyle(typography: TypographyFacet(textCase: textCase)),
            onTap: () {},
          ),
        );

        // Assert
        expect(find.text(shown), findsOneWidget, reason: '$textCase');
      }
    });

    testWidgets('puts the leading slot after the label, above it or under it', (tester) async {
      for (final placement in SlotPlacement.values) {
        // Act
        await pumpSurface(
          tester: tester,
          surface: RawButton(
            label: 'Save',
            style: _layout(LayoutFacet(slotPlacement: placement)),
            onTap: () {},
            leading: _leading,
          ),
        );

        // Assert
        final label = tester.getCenter(find.text('Save'));
        final leading = tester.getCenter(find.byKey(_leadingKey));
        switch (placement) {
          case SlotPlacement.start:
            expect(leading.dx, lessThan(label.dx));
          case SlotPlacement.end:
            expect(leading.dx, greaterThan(label.dx));
          case SlotPlacement.top:
            expect(leading.dy, lessThan(label.dy));
          case SlotPlacement.bottom:
            expect(leading.dy, greaterThan(label.dy));
        }
      }
    });

    testWidgets('gives each slot its own gap and square, and pins the trailing slot to the end', (tester) async {
      // Act
      await pumpSurface(
        tester: tester,
        surface: SizedBox(
          width: 300,
          child: RawButton(
            label: 'Save',
            style: _layout(
              const LayoutFacet(
                leadingGap: 4,
                trailingGap: 12,
                leadingSize: 20,
                trailingSize: 24,
                isTrailingPinned: true,
              ),
            ),
            onTap: () {},
            leading: _leading,
            trailing: _trailing,
          ),
        ),
      );

      // Assert
      final button = tester.getRect(find.byType(RawButton));
      final label = tester.getRect(find.text('Save'));
      expect(tester.getRect(find.byKey(_leadingKey)).left, button.left + 2);
      expect(label.left - tester.getRect(find.byKey(_leadingKey)).right, 6);
      expect(tester.getRect(find.byKey(_trailingKey)).right, button.right - 4);
      expect(button.width, 300);
    });

    testWidgets('expands the label and aligns it in its room', (tester) async {
      // Act
      await pumpSurface(
        tester: tester,
        surface: SizedBox(
          width: 300,
          child: RawButton(
            label: 'Save',
            style: _layout(const LayoutFacet(isLabelExpanded: true, labelAlignment: Alignment.centerRight)),
            onTap: () {},
            leading: _leading,
          ),
        ),
      );

      // Assert
      expect(tester.getRect(find.text('Save')).right, tester.getRect(find.byType(RawButton)).right);
    });

    testWidgets('fills its row when the sizing asks for it', (tester) async {
      // Act
      await pumpSurface(
        tester: tester,
        surface: SizedBox(
          width: 300,
          child: RawButton(
            label: 'Save',
            style: const ButtonStyle(sizing: SizingFacet(isExpanded: true)),
            onTap: () {},
          ),
        ),
      );

      // Assert
      expect(tester.getSize(find.byType(RawButton)).width, 300);
    });

    testWidgets('gives the slots their room first when the layout puts the label first', (tester) async {
      // Act
      await pumpSurface(
        tester: tester,
        surface: SizedBox(
          width: 80,
          child: RawButton(
            label: 'Save',
            style: _layout(const LayoutFacet(layoutPriority: LayoutPriority.label)),
            onTap: () {},
            leading: _leading,
            trailing: _trailing,
          ),
        ),
      );

      // Assert
      expect(tester.takeException(), isNull);
      expect(tester.getSize(find.byKey(_leadingKey)).width, lessThanOrEqualTo(16));
    });

    testWidgets('follows the reading direction of the layout', (tester) async {
      // Act
      await pumpSurface(
        tester: tester,
        surface: RawButton(
          label: 'Save',
          style: _layout(const LayoutFacet(textDirection: ReadingDirection.rtl)),
          onTap: () {},
          leading: _leading,
        ),
      );

      // Assert
      expect(tester.getCenter(find.byKey(_leadingKey)).dx, greaterThan(tester.getCenter(find.text('Save')).dx));
    });
  });

  group('label visibility', () {
    testWidgets('a hidden label is still read by a screen reader', (tester) async {
      // Arrange
      final semantics = tester.ensureSemantics();

      // Act
      await pumpSurface(
        tester: tester,
        surface: RawButton(
          label: 'Save',
          style: _layout(const LayoutFacet(labelVisibility: Responsive.all(States.all(LabelVisibility.hidden)))),
          onTap: () {},
        ),
      );

      // Assert
      expect(find.text('Save'), findsNothing);
      expect(find.bySemanticsLabel('Save'), findsOneWidget);
      semantics.dispose();
    });

    testWidgets('a label shown when roomy drops when the button is too narrow', (tester) async {
      // Arrange
      final style = _layout(const LayoutFacet(labelVisibility: Responsive.all(States.all(LabelVisibility.whenRoomy))));

      // Act
      await pumpSurface(
        tester: tester,
        surface: SizedBox(
          width: 30,
          child: RawButton(label: 'A long label', style: style, onTap: () {}, leading: _leading),
        ),
      );
      final isNarrowShown = find.text('A long label').evaluate().isNotEmpty;
      await pumpSurface(
        tester: tester,
        surface: SizedBox(
          width: 390,
          child: RawButton(label: 'A long label', style: style, onTap: () {}, leading: _leading),
        ),
      );

      // Assert
      expect(isNarrowShown, isFalse);
      expect(find.text('A long label'), findsOneWidget);
    });

    testWidgets('an icon-only button when tight keeps its leading slot alone', (tester) async {
      // Act
      await pumpSurface(
        tester: tester,
        surface: SizedBox(
          width: 30,
          child: RawButton(
            label: 'A long label',
            style: _layout(const LayoutFacet(isIconOnlyWhenTight: true)),
            onTap: () {},
            leading: _leading,
            trailing: _trailing,
          ),
        ),
      );

      // Assert
      expect(find.byKey(_leadingKey), findsOneWidget);
      expect(find.byKey(_trailingKey), findsNothing);
      expect(find.text('A long label'), findsNothing);
    });

    testWidgets('a slot shown while focused waits for the focus', (tester) async {
      // Arrange
      final focus = FocusNode();
      addTearDown(focus.dispose);
      final button = RawButton(
        label: 'Save',
        style: _layout(
          const LayoutFacet(
            leadingVisibility: SlotVisibility.whileFocused,
            trailingVisibility: SlotVisibility.whenFilled,
          ),
        ),
        onTap: () {},
        focusNode: focus,
        leading: _leading,
        trailing: _trailing,
      );
      await pumpSurface(tester: tester, surface: button);
      final isShownAtRest = find.byKey(_leadingKey).evaluate().isNotEmpty;

      // Act
      focus.requestFocus();
      await tester.pump();

      // Assert
      expect(isShownAtRest, isFalse);
      expect(find.byKey(_leadingKey), findsOneWidget);
      expect(find.byKey(_trailingKey), findsNothing);
    });
  });

  group('action', () {
    testWidgets('a tap and a long press run their actions', (tester) async {
      // Arrange
      final calls = <String>[];
      await pumpSurface(
        tester: tester,
        surface: RawButton(
          label: 'Save',
          style: _plain,
          onTap: () => calls.add('tap'),
          onLongPress: () => calls.add('long'),
        ),
      );

      // Act
      await tester.tap(find.text('Save'));
      await tester.longPress(find.text('Save'));

      // Assert
      expect(calls, <String>['tap', 'long']);
    });

    testWidgets('a future shows the loader after its delay and blocks the next taps until it ends', (tester) async {
      // Arrange
      final done = Completer<void>();
      var taps = 0;
      await pumpSurface(
        tester: tester,
        surface: RawButton(
          label: 'Save',
          style: _delayed,
          onTap: () {
            taps++;
            return done.future;
          },
        ),
      );

      // Act
      await tester.tap(find.text('Save'));
      await tester.pump();
      final isShownAtOnce = find.byType(RawSpinner).evaluate().isNotEmpty;
      await tester.pump(const Duration(milliseconds: 100));
      final isShownAfterDelay = find.byType(RawSpinner).evaluate().isNotEmpty;
      await tester.tap(find.byType(RawButton));
      done.complete();
      await tester.pump();
      await tester.pump();

      // Assert
      expect(taps, 1);
      expect(isShownAtOnce, isFalse);
      expect(isShownAfterDelay, isTrue);
      expect(find.byType(RawSpinner), findsNothing);
    });

    testWidgets('a disabled button and a button without action answer nothing', (tester) async {
      // Arrange
      var taps = 0;
      final semantics = tester.ensureSemantics();
      await pumpSurface(
        tester: tester,
        surface: RawButton(label: 'Save', style: _plain, isEnabled: false, onTap: () => taps++),
      );

      // Act
      await tester.tap(find.text('Save'));
      final disabled = tester.getSemantics(find.bySemanticsLabel('Save'));
      await pumpSurface(
        tester: tester,
        surface: const RawButton(label: 'Save', style: _plain),
      );
      await tester.tap(find.text('Save'));

      // Assert
      expect(taps, 0);
      expect(disabled, isSemantics(isButton: true, hasEnabledState: true, isEnabled: false));
      semantics.dispose();
    });

    testWidgets('a selected button is read as selected', (tester) async {
      // Arrange
      final semantics = tester.ensureSemantics();

      // Act
      await pumpSurface(
        tester: tester,
        surface: RawButton(label: 'Save', style: _plain, isSelected: true, onTap: () {}),
      );

      // Assert
      expect(
        tester.getSemantics(find.bySemanticsLabel('Save')),
        isSemantics(isButton: true, hasSelectedState: true, isSelected: true),
      );
      semantics.dispose();
    });
  });

  group('loader', () {
    testWidgets('replaces the content and keeps the width of the button', (tester) async {
      // Arrange
      await pumpSurface(
        tester: tester,
        surface: RawButton(label: 'Save the task', style: _plain, onTap: () {}),
      );
      final width = tester.getSize(find.byType(RawButton)).width;

      // Act
      await pumpSurface(
        tester: tester,
        surface: RawButton(label: 'Save the task', style: _plain, isLoading: true, onTap: () {}),
      );

      // Assert
      expect(find.byType(RawSpinner), findsOneWidget);
      expect(tester.getSize(find.byType(RawButton)).width, width);
    });

    testWidgets('takes the indicator of the style and the loader color of its foreground', (tester) async {
      // Act
      await _pumpLoading(
        tester: tester,
        style: const ButtonStyle(
          indicator: IndicatorFacet(loaderKind: LoaderKind.dots, size: 18, strokeWidth: 3),
          foreground: ForegroundFacet(loaderColor: States.all(Color(0xFF00FF00))),
        ),
      );

      // Assert
      final spinner = tester.widget<RawSpinner>(find.byType(RawSpinner));
      expect(spinner.kind, LoaderKind.dots);
      expect(spinner.size, 18);
      expect(spinner.strokeWidth, 3);
      expect(spinner.color, const Color(0xFF00FF00));
    });

    testWidgets('shows a loader given in place of the spinner', (tester) async {
      // Act
      await pumpSurface(
        tester: tester,
        surface: RawButton(
          label: 'Save',
          style: _plain,
          isLoading: true,
          onTap: () {},
          loader: const SizedBox(key: _trailingKey),
        ),
      );

      // Assert
      expect(find.byKey(_trailingKey), findsOneWidget);
      expect(find.byType(RawSpinner), findsNothing);
    });

    testWidgets('sits in a slot or over the content as the layout places it', (tester) async {
      for (final placement in <LoaderPlacement>[
        LoaderPlacement.leading,
        LoaderPlacement.trailing,
        LoaderPlacement.overlay,
      ]) {
        // Act
        await _pumpLoading(
          tester: tester,
          style: _layout(LayoutFacet(loaderPlacement: placement)),
          leading: _leading,
        );

        // Assert
        expect(find.byType(RawSpinner), findsOneWidget, reason: '$placement');
        expect(find.text('Save'), findsOneWidget, reason: '$placement');
      }
    });

    testWidgets('hides the slots the layout hides while it loads', (tester) async {
      // Act
      await _pumpLoading(
        tester: tester,
        style: _layout(
          const LayoutFacet(
            loaderPlacement: LoaderPlacement.overlay,
            isLeadingHiddenWhileLoading: true,
            isTrailingHiddenWhileLoading: true,
          ),
        ),
        leading: _leading,
        trailing: _trailing,
      );

      // Assert
      expect(find.byKey(_leadingKey), findsNothing);
      expect(find.byKey(_trailingKey), findsNothing);
    });

    testWidgets('lets the button shrink to the loader when the layout does not keep its width', (tester) async {
      // Arrange
      final style = _layout(const LayoutFacet(isWidthKeptWhileLoading: false));
      await pumpSurface(
        tester: tester,
        surface: RawButton(label: 'Save the task', style: style, onTap: () {}),
      );
      final width = tester.getSize(find.byType(RawButton)).width;

      // Act
      await pumpSurface(
        tester: tester,
        surface: RawButton(label: 'Save the task', style: style, isLoading: true, onTap: () {}),
      );

      // Assert
      expect(tester.getSize(find.byType(RawButton)).width, lessThan(width));
    });
  });

  group('swap', () {
    Future<void> swap({required WidgetTester tester, required MotionFacet motion, bool isReduced = false}) async {
      final style = ButtonStyle(motion: motion);
      final media = MediaQueryData(size: const Size(400, 600), disableAnimations: isReduced);
      await pumpSurface(
        tester: tester,
        surface: RawButton(label: 'Save', style: style, onTap: () {}),
        media: media,
      );
      await pumpSurface(
        tester: tester,
        surface: RawButton(label: 'Save', style: style, isLoading: true, onTap: () {}),
        media: media,
      );
      await tester.pump(const Duration(milliseconds: 50));
    }

    testWidgets('moves the content out and the loader in along each kind of swap', (tester) async {
      for (final kind in ContentSwap.values) {
        // Act
        await swap(
          tester: tester,
          motion: MotionFacet(
            contentSwap: const MotionSpec.timing(duration: Duration(milliseconds: 200), curve: Easing.linear),
            contentSwapKind: kind,
          ),
        );

        // Assert
        expect(find.byType(RawSpinner), findsOneWidget, reason: '$kind');
        final isSliding = kind.name.startsWith('slide') || kind == ContentSwap.push;
        expect(find.byType(ClipRect).evaluate().isNotEmpty, isSliding, reason: '$kind');
        await tester.pump(const Duration(milliseconds: 200));
      }
    });

    testWidgets('fades when the system asks for less motion', (tester) async {
      // Act
      await swap(
        tester: tester,
        motion: const MotionFacet(
          contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 200), curve: Easing.linear),
          contentSwapKind: ContentSwap.slideUp,
          reducedMotion: ReducedMotion.fade,
        ),
        isReduced: true,
      );

      // Assert
      expect(find.byType(Opacity), findsWidgets);
      await tester.pump(const Duration(milliseconds: 200));
    });

    testWidgets('mirrors a slide in a language read from right to left', (tester) async {
      // Arrange
      const motion = MotionFacet(
        contentSwap: MotionSpec.timing(duration: Duration(milliseconds: 200), curve: Easing.linear),
        contentSwapKind: ContentSwap.slideStart,
      );

      // Act
      await swap(tester: tester, motion: motion);
      final ltr = tester.widgetList<FractionalTranslation>(find.byType(FractionalTranslation)).first.translation;
      await tester.pump(const Duration(milliseconds: 200));
      await pumpSurface(
        tester: tester,
        surface: const Directionality(
          textDirection: TextDirection.rtl,
          child: RawButton(
            label: 'Save',
            style: ButtonStyle(motion: motion),
          ),
        ),
      );
      await pumpSurface(
        tester: tester,
        surface: const Directionality(
          textDirection: TextDirection.rtl,
          child: RawButton(
            label: 'Save',
            style: ButtonStyle(motion: motion),
            isLoading: true,
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 50));
      final rtl = tester.widgetList<FractionalTranslation>(find.byType(FractionalTranslation)).first.translation;
      await tester.pump(const Duration(milliseconds: 200));

      // Assert
      expect(rtl.dx, -ltr.dx);
    });
  });

  group('RawIconButton', () {
    testWidgets('shows its icon, says its tooltip and runs its action', (tester) async {
      // Arrange
      final semantics = tester.ensureSemantics();
      var taps = 0;
      await pumpSurface(
        tester: tester,
        surface: RawIconButton(icon: content, style: const IconButtonStyle(), tooltip: 'Close', onTap: () => taps++),
      );

      // Act
      await tester.tap(find.byKey(contentKey));

      // Assert
      expect(taps, 1);
      expect(tester.getSemantics(find.byKey(contentKey)), isSemantics(isButton: true, tooltip: 'Close'));
      semantics.dispose();
    });

    testWidgets('shows the loader in place of its icon and keeps its size', (tester) async {
      // Arrange
      await pumpSurface(
        tester: tester,
        surface: RawIconButton(icon: content, style: const IconButtonStyle(), onTap: () {}),
      );
      final size = tester.getSize(find.byType(RawIconButton));

      // Act
      await pumpSurface(
        tester: tester,
        surface: RawIconButton(icon: content, style: const IconButtonStyle(), isLoading: true, onTap: () {}),
      );

      // Assert
      expect(find.byType(RawSpinner), findsOneWidget);
      expect(tester.getSize(find.byType(RawIconButton)), size);
    });
  });
}
