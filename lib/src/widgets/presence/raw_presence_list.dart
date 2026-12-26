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

import 'package:fiber_app/src/widgets/facets/effect/motion/motion_facet.dart';
import 'package:fiber_app/src/widgets/presence/raw_presence.dart';
import 'package:flutter/widgets.dart';

/// A list whose children come in one after the other, and play their going before they leave it.
///
/// Each child is wrapped in a [RawPresence] that knows its place: on the first build, the children come in along the
/// `appear` of [motion], each waiting its index times the `stagger`; a child added later comes in on its own, and a
/// child taken away stays in its place while it plays `disappear`, then leaves. [builder] lays the children out, in a
/// column, a row or any other widget:
///
/// ```dart
/// RawPresenceList(
///   motion: MotionFacet(
///     appear: const MotionSpec.themed(SpringToken.defaultEffects),
///     appearFrom: const TransitionValues(opacity: 0, offset: AdaptiveOffset(dx: 0, dy: 16)),
///     disappear: const MotionSpec.themed(SpringToken.fastEffects),
///     stagger: const Duration(milliseconds: 40),
///   ),
///   builder: (context, children) => Column(children: children),
///   children: <Widget>[for (final task in provider.state.tasks) TaskRow(key: ValueKey(task.id), task: task)],
/// );
/// ```
///
/// Give each child a key, so that the list knows which one was added or taken away; a child with no key is known by
/// its place. With a [motion] that sets only `stagger`, the children play the motion of their own style, such as the
/// `appear` of a `RawSurface`, one after the other, and the list waits for their going before they leave.
final class RawPresenceList extends StatefulWidget {
  /// The children on the screen, in their order.
  final List<Widget> children;

  /// How the children come and go, and the time between two of them.
  final MotionFacet? motion;

  /// Lays out the children, those that are leaving included, such as in a `Column`.
  final Widget Function(BuildContext context, List<Widget> children) builder;

  /// [children] laid out by [builder], coming and going along [motion].
  const RawPresenceList({required this.children, required this.builder, super.key, this.motion});

  @override
  State<RawPresenceList> createState() => _RawPresenceListState();
}

final class _RawPresenceListState extends State<RawPresenceList> {
  List<_Entry> _entries = <_Entry>[];

  @override
  void initState() {
    super.initState();
    _entries = _merged(old: const <_Entry>[], children: widget.children);
  }

  @override
  void didUpdateWidget(RawPresenceList oldWidget) {
    super.didUpdateWidget(oldWidget);
    _entries = _merged(old: _entries, children: widget.children);
  }

  static Key _keyOf({required Widget child, required int index}) => child.key ?? ValueKey<int>(index);

  /// The entries once [children] take the place of [old]: the children in their order, and those taken away still in
  /// their place, leaving.
  static List<_Entry> _merged({required List<_Entry> old, required List<Widget> children}) {
    final keys = <Key>[
      for (var index = 0; index < children.length; index++) _keyOf(child: children[index], index: index),
    ];
    final positions = <Key, int>{for (var index = 0; index < keys.length; index++) keys[index]: index};
    final previous = <Key, _Entry>{for (final entry in old) entry.key: entry};
    final merged = <_Entry>[];
    var next = 0;
    var inserted = 0;
    void addUpTo(int end) {
      for (; next <= end && next < children.length; next++) {
        final key = keys[next];
        final entry = previous[key];
        merged.add(
          entry == null
              ? _Entry(key: key, child: children[next], index: inserted++, isShown: true)
              : _Entry(key: key, child: children[next], index: entry.index, isShown: true),
        );
      }
    }

    for (final entry in old) {
      final position = positions[entry.key];
      if (position == null) {
        merged.add(_Entry(key: entry.key, child: entry.child, index: entry.index, isShown: false));
      } else {
        addUpTo(position);
      }
    }
    addUpTo(children.length - 1);
    return merged;
  }

  void _drop(Key key) {
    if (!mounted) return;
    setState(
      () => _entries = <_Entry>[
        for (final entry in _entries)
          if (entry.isShown || entry.key != key) entry,
      ],
    );
  }

  @override
  Widget build(BuildContext context) => widget.builder(
    context,
    _entries
        .map<Widget>(
          (entry) => RawPresence(
            key: entry.key,
            motion: widget.motion,
            isShown: entry.isShown,
            index: entry.index,
            onHidden: () => _drop(entry.key),
            child: entry.child,
          ),
        )
        .toList(),
  );
}

/// A child of the list, with the index it came in at and whether it is still on the screen.
final class _Entry {
  final Key key;
  final Widget child;
  final int index;
  final bool isShown;

  const _Entry({required this.key, required this.child, required this.index, required this.isShown});
}
