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

import 'package:fiber_app/src/provider/select/snapshot/snapshot.dart';
import 'package:flutter/foundation.dart';

/// The number of elements of a collection a description shows before
/// `... n more`.
const _maxElements = 5;

/// The longest description, in characters, before it is cut with `...`.
const _maxLength = 60;

/// The nesting depth below which a collection is shown as `...`.
const _maxDepth = 2;

/// A short description of a selected value for the debug tooling:
/// `[1, 2]`, `{'a': 1}`, `'text'`, `Feed(version 3)`.
///
/// It shows at most 5 elements per collection, 3 levels of nesting, and 60
/// characters.
String debugDescribeSnapshot(Object? snapshot) =>
    _describe(snapshot: snapshot, depth: 0);

String _describe({required Object? snapshot, required int depth}) {
  final text = switch (snapshot) {
    IterableSnapshot(:final kind, :final elements) => _describeIterable(
      kind: kind,
      inner: depth > _maxDepth
          ? '...'
          : _describeElements(elements: elements, depth: depth),
    ),
    MapSnapshot(:final keysAndValues) => _describeMap(
      keysAndValues: keysAndValues,
      depth: depth,
    ),
    EntrySnapshot(:final key, :final value) =>
      'MapEntry(${_describe(snapshot: key, depth: depth + 1)}: '
          '${_describe(snapshot: value, depth: depth + 1)})',
    VersionedSnapshot(:final object, :final version) =>
      '${objectRuntimeType(object, 'Versioned')}(version $version)',
    ChangedSnapshot() => '<record>',
    String() => "'$snapshot'",
    _ => _describePlain(snapshot),
  };
  if (text.length > _maxLength) {
    return '${text.substring(0, _maxLength - 1)}...';
  }
  return text;
}

String _describeIterable({required Type kind, required String inner}) {
  if (identical(kind, listKind)) return '[$inner]';
  if (identical(kind, setKind)) return '{$inner}';
  return '($inner)';
}

String _describeElements({
  required List<Object?> elements,
  required int depth,
}) {
  final shown = [
    for (final element in elements.take(_maxElements))
      _describe(snapshot: element, depth: depth + 1),
  ];
  if (elements.length > _maxElements) {
    shown.add('... ${elements.length - _maxElements} more');
  }
  return shown.join(', ');
}

String _describeMap({
  required List<Object?> keysAndValues,
  required int depth,
}) {
  if (depth > _maxDepth) return '{...}';
  final pairs = [
    for (var i = 0; i < keysAndValues.length; i += 2)
      _describePair(
        key: keysAndValues[i],
        value: keysAndValues[i + 1],
        depth: depth + 1,
      ),
  ];
  final more = pairs.length > _maxElements
      ? ', ... ${pairs.length - _maxElements} more'
      : '';
  return '{${pairs.take(_maxElements).join(', ')}$more}';
}

String _describePair({
  required Object? key,
  required Object? value,
  required int depth,
}) =>
    '${_describe(snapshot: key, depth: depth)}: ${_describe(snapshot: value, depth: depth)}';

String _describePlain(Object? value) {
  try {
    return '$value';
  } on Object {
    return '<${value.runtimeType}: toString() threw>';
  }
}
