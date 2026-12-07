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

// ignore_for_file: avoid_classes_with_only_static_members

import 'dart:math';

import 'package:fiber_app/fiber_app.dart';

enum Mood { calm, busy, angry }

/// A mutable user object: the watches select its fields, the allowed usage.
final class User {
  String name;
  int age;
  final List<String> tags = [];

  User({required this.name, required this.age});
}

/// A [Versioned] box: compared by identity and version, never by content.
/// Every mutation increments the version, as the contract asks.
final class VBox implements Versioned {
  final List<int> items;
  @override
  int version = 0;

  VBox([Iterable<int> items = const []]) : items = List.of(items);

  void add(int item) {
    items.add(item);
    version++;
  }

  @override
  String toString() => 'VBox($items)';
}

final class FuzzState {
  int i = 0;
  int? ni;
  bool b = false;
  String s = '';
  double d = 0;
  num n = 0;
  Mood e = Mood.calm;
  DateTime dt = DateTime.utc(2020);
  List<int> list = [];
  final List<List<int>> lol = [];
  final Set<int> set = {};
  final Map<String, int> map = {};
  final Map<String, List<int>> mapl = {};
  final List<Map<String, List<int>>> deep = [];
  final Map<String, Map<String, Set<int>>> deep2 = {};
  final User user = User(name: 'u', age: 0);
  final List<User> users = [];
  final Map<List<int>, String> lkmap = {};
  final List<Object?> mixed = [];
  VBox vbox = VBox();
}

/// Thrown on purpose by the "throwing select" of the catalog.
final class SelectBoom implements Exception {
  @override
  String toString() => 'SelectBoom';
}

/// A notifier that counts its listeners and its notifies, and listens to a
/// shared bus (stream events), stored with [AutoDisposeExtension.store].
final class FuzzNotifier extends ProviderNotifier<FuzzState> {
  final int tag;
  final List<VoidCallback> _mirror = [];
  int notifies = 0;

  /// Called right before each effective notify (not after dispose).
  void Function(FuzzNotifier notifier)? onNotify;

  FuzzNotifier({required this.tag, required Stream<BusEvent> bus})
    : super(FuzzState()) {
    bus
        .listen((event) {
          if (event.target != tag) return;
          event.apply(state);
          notifyListeners();
        })
        .store(this);
  }

  int get listenerCount => _mirror.length;

  // ignore: invalid_use_of_protected_member
  bool get listened => hasListeners;

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);
    _mirror.add(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
    _mirror.remove(listener);
  }

  @override
  void notifyListeners() {
    if (!disposed) {
      notifies++;
      onNotify?.call(this);
    }
    super.notifyListeners();
  }

  // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
  void notify() => notifyListeners();
}

final class BusEvent {
  final int target;
  final void Function(FuzzState state) apply;

  BusEvent({required this.target, required this.apply});
}

const _strings = ['', 'a', 'b', 'ab', 'é'];
const _doubles = [
  0.0,
  -0.0,
  1.0,
  1.5,
  double.nan,
  double.infinity,
  -1.0,
  1e-300,
];
const List<num> _nums = [0, 1, 1.0, 2, 2.0, -0.0, 0.0];
final _dts = [
  DateTime.utc(2020),
  DateTime.utc(2020).toLocal(),
  DateTime.utc(2021),
  DateTime.fromMicrosecondsSinceEpoch(1577836800000001, isUtc: true),
];

Object? _mixedValue(int a) {
  switch (a % 12) {
    case 0:
      return 1;
    case 1:
      return 1.0;
    case 2:
      return 'x';
    case 3:
      return null;
    case 4:
      return -0.0;
    case 5:
      return 0.0;
    case 6:
      return true;
    case 7:
      return Mood.busy;
    case 8:
      return <int>[a % 3];
    case 9:
      return <int>{a % 3};
    case 10:
      return <String, int>{'k': a % 3};
    default:
      return <List<int>>[
        [a % 2],
      ];
  }
}

/// Number of mutation kinds understood by [mutate].
const mutationKinds = 52;

/// Applies the mutation [kind] with the random parameters [a] and [b].
/// Mutations that do not apply (empty collection, ...) do nothing.
void mutate({
  required FuzzState st,
  required int kind,
  required int a,
  required int b,
}) {
  switch (kind) {
    case 0:
      st.i = a % 4;
    case 1:
      st.ni = a % 3 == 0 ? null : a % 3;
    case 2:
      st.b = a.isEven;
    case 3:
      st.s = _strings[a % _strings.length];
    case 4:
      st.d = _doubles[a % _doubles.length];
    case 5:
      st.n = _nums[a % _nums.length];
    case 6:
      st.e = Mood.values[a % 3];
    case 7:
      st.dt = _dts[a % _dts.length];
    case 8:
      if (st.list.length < 8) {
        st.list.add(a % 5);
      }
    case 9:
      if (st.list.isNotEmpty) {
        st.list.removeAt(a % st.list.length);
      }
    case 10:
      if (st.list.length < 8) {
        st.list.insert(a % (st.list.length + 1), b % 5);
      }
    case 11:
      st.list.clear();
    case 12:
      st.list.sort();
    case 13:
      if (st.list.isNotEmpty) {
        st.list[a % st.list.length] = b % 5;
      }
    case 14:
      st.list = List.of(st.list); // new instance, same content
    case 15:
      st.list.shuffle(Random(a));
    case 16:
      if (st.lol.length < 4) {
        st.lol.add([a % 3]);
      }
    case 17:
      if (st.lol.isNotEmpty && st.lol[a % st.lol.length].length < 4) {
        st.lol[a % st.lol.length].add(b % 3);
      }
    case 18:
      if (st.lol.isNotEmpty) {
        st.lol[a % st.lol.length].clear();
      }
    case 19:
      if (st.lol.length > 1) {
        final i = a % st.lol.length;
        final j = b % st.lol.length;
        final t = st.lol[i];
        st.lol[i] = st.lol[j];
        st.lol[j] = t;
      }
    case 20:
      st.set.add(a % 5);
    case 21:
      st.set.remove(a % 5);
    case 22:
      // Same content, other iteration order.
      st.set
        ..remove(a % 5)
        ..add(a % 5);
    case 23:
      st.set.clear();
    case 24:
      st.map['k${a % 4}'] = b % 3;
    case 25:
      st.map.remove('k${a % 4}');
    case 26:
      // Same content, other iteration order.
      final k = 'k${a % 4}';
      final v = st.map.remove(k) ?? b % 3;
      st.map[k] = v;
    case 27:
      st.map.clear();
    case 28:
      final l = st.mapl.putIfAbsent('k${a % 3}', () => []);
      if (l.length < 4) {
        l.add(b % 3);
      }
    case 29:
      st.mapl['k${a % 3}'] = [];
    case 30:
      st.mapl.remove('k${a % 3}');
    case 31:
      if (st.deep.isEmpty || (a % 4 == 0 && st.deep.length < 3)) {
        st.deep.add({});
      }
      final l = st.deep[a % st.deep.length].putIfAbsent('x${b % 2}', () => []);
      if (l.length < 3) {
        l.add(b % 3);
      }
    case 32:
      if (st.deep.isNotEmpty) {
        final m = st.deep[a % st.deep.length];
        if (m.isEmpty || b.isEven) {
          st.deep.removeAt(a % st.deep.length);
        } else {
          final l = m.values.first;
          if (l.isNotEmpty) {
            l.removeLast();
          }
        }
      }
    case 33:
      st.deep2
          .putIfAbsent('a${a % 2}', () => {})
          .putIfAbsent('b${b % 2}', () => {})
          .add(a % 4);
    case 34:
      final m = st.deep2['a${a % 2}'];
      if (m != null && m.isNotEmpty) {
        final set = m.values.elementAt(b % m.length);
        if (b.isEven) {
          set.clear();
        } else if (set.isNotEmpty) {
          set.remove(set.first);
        }
      }
    case 35:
      st.user.name = _strings[a % _strings.length];
    case 36:
      st.user.age = a % 3;
    case 37:
      if (a.isEven && st.user.tags.length < 3) {
        st.user.tags.add(_strings[b % _strings.length]);
      } else {
        st.user.tags.clear();
      }
    case 38:
      if (st.users.length < 4) {
        st.users.add(User(name: _strings[a % _strings.length], age: b % 3));
      }
    case 39:
      if (st.users.isNotEmpty) {
        st.users.removeAt(a % st.users.length);
      }
    case 40:
      if (st.users.isNotEmpty) {
        final u = st.users[a % st.users.length];
        if (b.isEven) {
          u.name = _strings[b % _strings.length];
        } else {
          u.age = b % 3;
        }
      }
    case 41:
      if (st.users.isNotEmpty) {
        final u = st.users[a % st.users.length];
        if (u.tags.length < 3) {
          u.tags.add(_strings[b % _strings.length]);
        }
      }
    case 42:
      if (st.users.length > 1) {
        final i = a % st.users.length;
        final j = b % st.users.length;
        final t = st.users[i];
        st.users[i] = st.users[j];
        st.users[j] = t;
      }
    case 43:
      if (st.lkmap.length < 4) {
        st.lkmap[[a % 3]] = 'v${b % 2}';
      }
    case 44:
      // Mutates a key in place: list keys hash by identity, so it is allowed.
      if (st.lkmap.isNotEmpty) {
        final key = st.lkmap.keys.elementAt(a % st.lkmap.length);
        if (key.length < 3) {
          key.add(b % 3);
        } else {
          key.clear();
        }
      }
    case 45:
      if (st.lkmap.isNotEmpty) {
        st.lkmap.remove(st.lkmap.keys.elementAt(a % st.lkmap.length));
      }
    case 46:
      if (st.mixed.length < 4) {
        st.mixed.add(_mixedValue(a));
      } else {
        st.mixed[a % st.mixed.length] = _mixedValue(b);
      }
    case 47:
      // Mutates a collection nested in `mixed`, in place.
      for (final v in st.mixed) {
        if (v is List<int>) {
          v.add(b % 3);
          break;
        }
        if (v is Set<int>) {
          v.add(b % 5);
          break;
        }
        if (v is Map<String, int>) {
          v['k'] = b % 4;
          break;
        }
        if (v is List<List<int>> && v.isNotEmpty) {
          v.first.add(b % 2);
          break;
        }
      }
    case 50:
      if (st.vbox.items.length < 6) {
        st.vbox.add(a % 3);
      } else {
        st.vbox = VBox();
      }
    case 51:
      // Another instance, same content.
      st.vbox = VBox(st.vbox.items);
    case 48:
      break; // no change
    case 49:
      // Same values assigned again.
      st
        ..i = st.i
        ..s =
            String.fromCharCodes(st.s.codeUnits) // equal, not identical
        ..d = st.d;
  }
}

String describeMutation({required int kind, required int a, required int b}) =>
    'm$kind($a,$b)';

/// A watch whose select covers everything its builder reads.
final class WatchSpec {
  final String name;

  /// The mutation kinds that change what [select] reads (to focus the fuzz).
  final List<int> kinds;
  final Object? Function(FuzzState s) select;
  final String Function(Object? v) render;

  const WatchSpec({
    required this.name,
    required this.kinds,
    required this.select,
    this.render = _toText,
  });
}

String _toText(Object? v) => '$v';

final List<WatchSpec> catalog = [
  WatchSpec(name: 'i', kinds: const [0, 49], select: (s) => s.i),
  WatchSpec(name: 'ni', kinds: const [1], select: (s) => s.ni),
  WatchSpec(name: 'b', kinds: const [2], select: (s) => s.b),
  WatchSpec(name: 's', kinds: const [3, 49], select: (s) => s.s),
  WatchSpec(name: 'd', kinds: const [4, 49], select: (s) => s.d),
  WatchSpec(name: 'n', kinds: const [5], select: (s) => s.n),
  WatchSpec(name: 'e', kinds: const [6], select: (s) => s.e),
  WatchSpec(name: 'dt', kinds: const [7], select: (s) => s.dt),
  WatchSpec(
    name: 'list',
    kinds: const [8, 9, 10, 11, 12, 13, 14, 15],
    select: (s) => s.list,
  ),
  WatchSpec(name: 'lol', kinds: const [16, 17, 18, 19], select: (s) => s.lol),
  WatchSpec(name: 'set', kinds: const [20, 21, 22, 23], select: (s) => s.set),
  WatchSpec(name: 'map', kinds: const [24, 25, 26, 27], select: (s) => s.map),
  WatchSpec(name: 'mapl', kinds: const [28, 29, 30], select: (s) => s.mapl),
  WatchSpec(name: 'deep', kinds: const [31, 32], select: (s) => s.deep),
  WatchSpec(name: 'deep2', kinds: const [33, 34], select: (s) => s.deep2),
  WatchSpec(
    name: 'userFields',
    kinds: const [35, 36, 37],
    select: (s) => [s.user.name, s.user.age, s.user.tags],
  ),
  WatchSpec(
    name: 'usersFields',
    kinds: const [38, 39, 40, 41, 42],
    select: (s) => [
      for (final u in s.users) [u.name, u.age, u.tags],
    ],
  ),
  WatchSpec(
    name: 'usersLength',
    kinds: const [38, 39],
    select: (s) => s.users.length,
  ),
  WatchSpec(
    name: 'lazyWhere',
    kinds: const [8, 9, 10, 11, 12, 13, 14, 15],
    select: (s) => s.list.where((e) => e.isEven),
  ),
  WatchSpec(
    name: 'mapKeys',
    kinds: const [24, 25, 26, 27],
    select: (s) => s.map.keys,
  ),
  WatchSpec(
    name: 'mapValues',
    kinds: const [24, 25, 26, 27],
    select: (s) => s.map.values,
  ),
  WatchSpec(
    name: 'mapEntries',
    kinds: const [24, 25, 26, 27],
    select: (s) => s.map.entries,
  ),
  WatchSpec(name: 'lkmap', kinds: const [43, 44, 45], select: (s) => s.lkmap),
  WatchSpec(name: 'mixed', kinds: const [46, 47], select: (s) => s.mixed),
  WatchSpec(
    name: 'throwing',
    kinds: const [0, 3],
    select: (s) {
      if (s.i == 3) {
        throw SelectBoom();
      }
      return [s.i, s.s];
    },
  ),
  WatchSpec(
    name: 'multi',
    kinds: const [1, 2, 4, 6, 7],
    select: (s) => [s.e, s.b, s.dt, s.ni, s.d],
  ),
  WatchSpec(
    name: 'firstOrNull',
    kinds: const [8, 9, 10, 11, 12, 13, 14, 15],
    select: (s) => s.list.isEmpty ? null : s.list.first,
  ),
  WatchSpec(
    name: 'mapNames',
    kinds: const [38, 39, 40, 41, 42],
    select: (s) => s.users.map((u) => u.name),
  ),
  WatchSpec(
    name: 'listLength',
    kinds: const [8, 9, 10, 11, 12, 13, 14, 15],
    select: (s) => s.list.length,
    render: (v) => 'len $v',
  ),
  WatchSpec(
    name: 'userTagsField',
    kinds: const [37],
    select: (s) => s.user.tags,
  ),
  WatchSpec(
    name: 'listOfPrimitives',
    kinds: const [0, 3, 6],
    select: (s) => [s.e, s.i, s.s],
  ),
  WatchSpec(
    name: 'intAndList',
    kinds: const [0, 8, 9, 10, 11, 12, 13, 14, 15],
    select: (s) => [s.i, s.list],
  ),
  WatchSpec(
    name: 'mapLengthAndKeys',
    kinds: const [28, 29, 30],
    select: (s) => [s.mapl.length, s.mapl.keys],
  ),
  WatchSpec(
    name: 'lkmapKeys',
    kinds: const [43, 44, 45],
    select: (s) => s.lkmap.keys.toList(),
  ),
  WatchSpec(name: 'versioned', kinds: const [50, 51], select: (s) => s.vbox),
  WatchSpec(
    name: 'versionedInList',
    kinds: const [0, 50, 51],
    select: (s) => [s.i, s.vbox],
  ),
];

/// A random generator that gives the same values for the same seed, so a
/// failing sequence can be replayed.
final class Rng {
  final Random _r;

  Rng(int seed) : _r = Random(seed);

  int next(int max) => _r.nextInt(max);
  bool chance(double p) => _r.nextDouble() < p;
}
