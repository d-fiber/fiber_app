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

import 'dart:math';

import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/src/provider/select/snapshot/snapshot.dart'
    show snapshotMatches, snapshotOf;
import 'package:fiber_app/src/provider/select/snapshot/snapshot_diff.dart'
    show debugSnapshotDiff, debugSnapshotsEqual;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _randomSequences = 2000;
const _stepsPerSequence = 20;

final class Feed implements Versioned {
  final List<int> _items = [];
  @override
  int version = 0;

  List<int> get items => _items;

  void add(int item) {
    _items.add(item);
    version++;
  }

  void addWithoutBumpingTheVersion(int item) => _items.add(item);
}

final class _VersionedList extends Iterable<int> implements Versioned {
  final List<int> inner = [];
  @override
  int version = 0;

  @override
  Iterator<int> get iterator => inner.iterator;
}

final class _FeedState {
  Feed feed = Feed();
  String title = '';
}

final class _FeedVM extends ProviderNotifier<_FeedState> {
  _FeedVM() : super(_FeedState());

  void add(int item) {
    state.feed.add(item);
    notifyListeners();
  }

  void addWithoutBumpingTheVersion(int item) {
    state.feed.addWithoutBumpingTheVersion(item);
    notifyListeners();
  }

  void replaceFeed() {
    state.feed = Feed();
    notifyListeners();
  }

  void touch() => notifyListeners();
}

void main() {
  group('snapshot of a Versioned', () {
    test('matches the same instance with the same version only', () {
      // Arrange
      final feed = Feed();

      // Act
      final snapshot = snapshotOf(feed);

      // Assert
      expect(snapshotMatches(snapshot: snapshot, value: feed), isTrue);

      // Act
      feed.addWithoutBumpingTheVersion(1);

      // Assert
      expect(
        snapshotMatches(snapshot: snapshot, value: feed),
        isTrue,
        reason: 'not bumped',
      );

      // Act
      feed.add(2);

      // Assert
      expect(snapshotMatches(snapshot: snapshot, value: feed), isFalse);
      expect(snapshotMatches(snapshot: snapshotOf(feed), value: feed), isTrue);
      expect(
        snapshotMatches(snapshot: snapshotOf(feed), value: Feed()),
        isFalse,
      );
      expect(snapshotMatches(snapshot: snapshotOf(feed), value: null), isFalse);
      expect(
        snapshotMatches(snapshot: snapshotOf(feed), value: feed.items),
        isFalse,
      );
    });

    test('a Versioned inside lists and maps is compared by version', () {
      // Arrange
      final feed = Feed();

      // Act
      final snapshot = snapshotOf([feed, 'a']);

      // Assert
      expect(snapshotMatches(snapshot: snapshot, value: [feed, 'a']), isTrue);

      // Act
      feed.add(1);

      // Assert
      expect(snapshotMatches(snapshot: snapshot, value: [feed, 'a']), isFalse);

      // Act
      final map = snapshotOf({'f': feed});

      // Assert
      expect(snapshotMatches(snapshot: map, value: {'f': feed}), isTrue);

      // Act
      feed.add(2);

      // Assert
      expect(snapshotMatches(snapshot: map, value: {'f': feed}), isFalse);
    });

    test('a Versioned iterable is not compared by content', () {
      // Arrange
      final list = _VersionedList()..inner.add(1);
      final snapshot = snapshotOf(list);

      // Act
      list.inner.add(2);

      // Assert
      expect(snapshotMatches(snapshot: snapshot, value: list), isTrue);

      // Act
      list.version++;

      // Assert
      expect(snapshotMatches(snapshot: snapshot, value: list), isFalse);
    });

    test('the debug diff shows the version change and the instance '
        'change', () {
      // Arrange
      final feed = Feed();
      final before = snapshotOf(feed);

      // Act
      feed.add(1);
      final after = snapshotOf(feed);

      // Assert
      expect(debugSnapshotsEqual(a: before, b: after), isFalse);
      expect(debugSnapshotsEqual(a: before, b: snapshotOf(Feed())), isFalse);
      expect(debugSnapshotDiff(before: before, after: after).changes, [
        'select Feed version 0 → 1',
      ]);
      expect(
        debugSnapshotDiff(
          before: before,
          after: snapshotOf(Feed()),
        ).changes.single,
        contains('Feed(version 0) → Feed(version 0)'),
      );
    });

    test('random sequences of add, silent add and replace match the rule: '
        'changed if and only if another instance or another version', () {
      // Arrange
      final random = Random(42);

      for (var seed = 0; seed < _randomSequences; seed++) {
        final feeds = [Feed(), Feed()];
        var current = feeds[0];
        var snapshot = snapshotOf([current, 1]);
        var snapshotInstance = current;
        var snapshotVersion = current.version;
        for (var step = 0; step < _stepsPerSequence; step++) {
          // Act
          switch (random.nextInt(4)) {
            case 0:
              current.add(step);
            case 1:
              current.addWithoutBumpingTheVersion(step);
            case 2:
              current = feeds[random.nextInt(2)];
            case 3:
              snapshot = snapshotOf([current, 1]);
              snapshotInstance = current;
              snapshotVersion = current.version;
          }

          // Assert
          final expected =
              identical(current, snapshotInstance) &&
              current.version == snapshotVersion;
          expect(
            snapshotMatches(snapshot: snapshot, value: [current, 1]),
            expected,
            reason: 'seed $seed step $step',
          );
        }
      }
    });
  });

  group('ProviderBuilder(select:) with a Versioned', () {
    testWidgets('rebuilds exactly when the version or instance changes', (
      tester,
    ) async {
      // Arrange
      final vm = _FeedVM();
      addTearDown(vm.dispose);
      var builds = 0;

      // Act
      await tester.pumpWidget(
        Provider.value(
          value: vm,
          builder: (context, provider, child) => ProviderBuilder<_FeedVM>(
            select: (p) => p.state.feed,
            builder: (p) {
              builds++;
              return Text(
                '${p.state.feed.items.length}',
                textDirection: TextDirection.ltr,
              );
            },
          ),
        ),
      );

      // Assert
      expect(builds, 1);

      // Act
      vm.touch();
      await tester.pump();

      // Assert
      expect(builds, 1);

      // Act
      vm.add(1);
      await tester.pump();

      // Assert
      expect(builds, 2);
      expect(find.text('1'), findsOneWidget);

      // Act
      vm.addWithoutBumpingTheVersion(2);
      await tester.pump();

      // Assert
      expect(
        builds,
        2,
        reason:
            'the documented risk: a change without a version bump is not '
            'seen',
      );
      expect(find.text('1'), findsOneWidget);

      // Act
      vm.replaceFeed();
      await tester.pump();

      // Assert
      expect(builds, 3);
      expect(find.text('0'), findsOneWidget);
    });
  });
}
