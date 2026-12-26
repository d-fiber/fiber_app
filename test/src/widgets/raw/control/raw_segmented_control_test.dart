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

import 'package:fiber_app/mobile.dart';
import 'package:fiber_app/src/widgets/raw/control/parts/control_part.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/shown_family.dart';
import '../../../../support/surface_harness.dart';

const List<Segment> _segments = <Segment>[
  Segment(label: 'Day'),
  Segment(
    label: 'Week',
    icon: SizedBox(key: Key('icon'), width: 10, height: 10),
  ),
  Segment(label: 'Month', tooltip: 'The whole month'),
];

const SegmentedControlStyle _style = SegmentedControlStyle(
  motion: MotionFacet(spatial: MotionSpec.timing(duration: Duration(milliseconds: 200))),
  haptics: HapticsFacet(
    rules: <HapticRule>[HapticRule(trigger: HapticTrigger.select, kind: HapticKind.selection)],
  ),
  segment: SegmentStyle(spacing: SpacingFacet(padding: EdgeInsets.all(8), gap: 4)),
  thumb: ControlPartStyle(background: BackgroundFacet(fill: States<Fill>.all(Fill.color(Color(0xFFFFFFFF))))),
  divider: DividerPartStyle(
    separator: SeparatorFacet(color: Color(0xFF999999), thickness: 1, isHiddenNextToActive: true),
  ),
);

Widget _control({required int? selectedIndex, void Function(int index)? onSelected, bool isEnabled = true}) => SizedBox(
  width: 300,
  child: RawSegmentedControl(
    segments: _segments,
    selectedIndex: selectedIndex,
    onSelected: onSelected,
    style: _style,
    isEnabled: isEnabled,
    semanticLabel: 'Period',
  ),
);

Finder get _thumb => find.byType(ControlPart);

void main() {
  testWidgets('with no selected index, shows no thumb and calls onSelected for every tap', (tester) async {
    // Arrange
    final picked = <int>[];
    await pumpSurface(
      tester: tester,
      surface: _control(selectedIndex: null, onSelected: picked.add),
    );

    // Act
    await tester.tap(find.text('Week'));
    await tester.tap(find.text('Week'));
    await tester.tap(find.text('Day'));
    await tester.pump();

    // Assert
    expect(_thumb, findsNothing);
    expect(picked, <int>[1, 1, 0]);
  });

  testWidgets('shows the thumb at once on the segment given after none', (tester) async {
    // Arrange
    await pumpSurface(
      tester: tester,
      surface: _control(selectedIndex: null, onSelected: (index) {}),
    );

    // Act
    await pumpSurface(
      tester: tester,
      surface: _control(selectedIndex: 2, onSelected: (index) {}),
    );
    await tester.pump();

    // Assert
    expect(tester.getCenter(_thumb).dx, tester.getCenter(find.text('Month')).dx);
  });

  testWidgets('gives each segment the same width, its label and its icon apart by the gap', (tester) async {
    // Act
    await pumpSurface(
      tester: tester,
      surface: _control(selectedIndex: 0, onSelected: (index) {}),
    );

    // Assert
    expect(tester.getSize(find.byType(RawSegmentedControl)).width, 300);
    expect(tester.getSize(_thumb).width, 100);
    expect(tester.getTopRight(find.byKey(const Key('icon'))).dx + 4, tester.getTopLeft(find.text('Week')).dx);
  });

  testWidgets('a tap calls onSelected with the index, and the thumb slides once the screen gives it', (tester) async {
    // Arrange
    final picked = <int>[];
    await pumpSurface(
      tester: tester,
      surface: _control(selectedIndex: 0, onSelected: picked.add),
    );
    final start = tester.getCenter(_thumb).dx;

    // Act
    await tester.tap(find.text('Month'));
    await tester.tap(find.text('Day'));
    await pumpSurface(
      tester: tester,
      surface: _control(selectedIndex: 2, onSelected: picked.add),
    );
    await tester.pump(const Duration(milliseconds: 100));
    final halfway = tester.getCenter(_thumb).dx;
    await tester.pumpAndSettle();

    // Assert
    expect(picked, <int>[2]);
    expect(halfway, inExclusiveRange(start, start + 200));
    expect(tester.getCenter(_thumb).dx, start + 200);
  });

  testWidgets('the arrow keys pick the next and the previous segment', (tester) async {
    // Arrange
    final picked = <int>[];
    await pumpSurface(
      tester: tester,
      surface: _control(selectedIndex: 1, onSelected: picked.add),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();

    // Act
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();

    // Assert
    expect(picked, <int>[2, 0]);
  });

  testWidgets('does not answer when disabled', (tester) async {
    // Arrange
    final picked = <int>[];
    await pumpSurface(
      tester: tester,
      surface: _control(selectedIndex: 0, onSelected: picked.add, isEnabled: false),
    );

    // Act
    await tester.tap(find.text('Week'));

    // Assert
    expect(picked, isEmpty);
  });

  testWidgets('hides the dividers next to the selected segment', (tester) async {
    // Act
    await pumpSurface(
      tester: tester,
      surface: _control(selectedIndex: 0, onSelected: (index) {}),
    );

    // Assert
    final opacities = tester
        .widgetList<Opacity>(find.byWidgetPredicate((widget) => widget is Opacity && widget.child is SizedBox))
        .map((opacity) => opacity.opacity)
        .toList();
    expect(opacities, <double>[0, 1]);
  });

  testWidgets('is read as a group of choices, the selected one checked', (tester) async {
    // Arrange
    final semantics = tester.ensureSemantics();

    // Act
    await pumpSurface(
      tester: tester,
      surface: _control(selectedIndex: 1, onSelected: (index) {}),
    );

    // Assert
    expect(find.semantics.byLabel('Period'), findsOne);
    expect(
      tester.getSemantics(find.ancestor(of: find.text('Week'), matching: find.byType(RawSurface)).first),
      isSemantics(label: 'Week', hasCheckedState: true, isChecked: true, isInMutuallyExclusiveGroup: true),
    );
    semantics.dispose();
  });

  testWidgets('vibrates on a phone as a segment is picked', (tester) async {
    // Arrange
    showFamily(PlatformFamily.mobile);
    final calls = recordPlatformCalls(tester);
    await pumpSurface(
      tester: tester,
      surface: _control(selectedIndex: 0, onSelected: (index) {}),
    );

    // Act
    await tester.tap(find.text('Week'));
    await tester.pump();

    // Assert
    expect(calls, <String>['HapticFeedback.vibrate HapticFeedbackType.selectionClick']);
  });

  testWidgets('is as wide as its widest segment times their number when its width is free', (tester) async {
    // Act
    await pumpSurface(
      tester: tester,
      surface: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          RawSegmentedControl(
            segments: const <Segment>[
              Segment(label: 'A'),
              Segment(label: 'Longer'),
            ],
            selectedIndex: 0,
            onSelected: (index) {},
            style: _style,
          ),
        ],
      ),
    );

    // Assert
    final width = tester.getSize(find.byType(RawSegmentedControl)).width;
    expect(tester.getSize(_thumb).width, width / 2);
    expect(width / 2, greaterThanOrEqualTo(tester.getSize(find.text('Longer')).width + 16));
  });
}
