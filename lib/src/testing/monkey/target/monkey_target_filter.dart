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

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// The targets the monkey may touch, from the `exclude` and `only` finders
/// of `monkeyTest`, evaluated on the current tree.
///
/// A target is matched if it is inside a matched widget, or if it is the
/// nearest target containing one: `find.text('Delete')` designates its
/// button, not a gesture detector wrapping the whole page.
@internal
final class MonkeyTargetFilter {
  final List<Element> _excluded;

  /// The allowed elements, or `null` when everything is allowed.
  final List<Element>? _allowed;

  /// The filter of [exclude] and [only] on the current tree.
  MonkeyTargetFilter({required List<Finder> exclude, required Finder? only})
    : _excluded = _withTargets([for (final finder in exclude) ...finder.evaluate()]),
      _allowed = only == null ? null : _withTargets(only.evaluate());

  /// Whether the monkey may touch [element].
  bool allows(Element element) {
    final excluded = _excluded;
    final allowed = _allowed;
    var isAllowed = allowed == null || allowed.contains(element);
    var isExcluded = excluded.contains(element);
    if (isExcluded || isAllowed && excluded.isEmpty) {
      return !isExcluded && isAllowed;
    }
    element.visitAncestorElements((ancestor) {
      if (excluded.contains(ancestor)) {
        isExcluded = true;
        return false;
      }
      if (!isAllowed && (allowed?.contains(ancestor) ?? false)) {
        isAllowed = true;
      }
      return true;
    });
    return isAllowed && !isExcluded;
  }
}

/// [elements], and the nearest target (gesture detector, scrollable, text
/// field) containing each one, each element once.
List<Element> _withTargets(Iterable<Element> elements) {
  final result = <Element>[];
  void keep(Element element) {
    if (!result.contains(element)) result.add(element);
  }

  for (final element in elements) {
    keep(element);
    element.visitAncestorElements((ancestor) {
      if (_isTarget(ancestor.widget)) {
        keep(ancestor);
        return false;
      }
      return true;
    });
  }
  return result;
}

bool _isTarget(Widget widget) => widget is RawGestureDetector || widget is Scrollable || widget is EditableText;
