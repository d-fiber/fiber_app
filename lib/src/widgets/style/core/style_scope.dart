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

import 'package:fiber_app/src/widgets/style/context/sizing/control_size.dart';
import 'package:fiber_app/src/widgets/style/context/sizing/density.dart';
import 'package:flutter/widgets.dart';

/// Gives a size and a density to the controls of a part of a screen, such as a toolbar whose buttons are all small.
///
/// The widgets below read it when they pick the value of a facet: a value given for a context with
/// `ContextCondition.controlSizes` or `ContextCondition.densities` applies inside the scope only. A scope
/// inside another keeps what it does not set from the outer one:
///
/// ```dart
/// StyleScope(controlSize: ControlSize.small, child: Row(children: [undo, redo, share]));
/// ```
final class StyleScope extends InheritedWidget {
  /// The size of the controls below, that of the scope above when null.
  final ControlSize? controlSize;

  /// The density of the controls below, that of the scope above when null.
  final Density? density;

  /// Gives [controlSize] and [density] to [child].
  const StyleScope({required super.child, super.key, this.controlSize, this.density});

  /// The size of the controls at [context], from the nearest scope that sets one, or null outside any.
  static ControlSize? controlSizeOf(BuildContext context) =>
      _nearestSet(context: context, read: (scope) => scope.controlSize);

  /// The density at [context], from the nearest scope that sets one, or null outside any.
  static Density? densityOf(BuildContext context) => _nearestSet(context: context, read: (scope) => scope.density);

  /// The first value [read] gives from the scopes above [context], nearest first, each scope met becoming a
  /// dependency of [context] so that it builds again when one of them changes.
  static T? _nearestSet<T extends Object>({
    required BuildContext context,
    required T? Function(StyleScope scope) read,
  }) {
    var element = context.getElementForInheritedWidgetOfExactType<StyleScope>();
    while (element is _StyleScopeElement) {
      context.dependOnInheritedElement(element);
      if (read(element.widget) case final value?) {
        return value;
      }
      element = element._outer;
    }
    return null;
  }

  @override
  bool updateShouldNotify(StyleScope oldWidget) => controlSize != oldWidget.controlSize || density != oldWidget.density;

  @override
  InheritedElement createElement() => _StyleScopeElement(this);
}

/// The element of a [StyleScope], which finds the scope around it.
final class _StyleScopeElement extends InheritedElement {
  _StyleScopeElement(StyleScope super.widget);

  @override
  StyleScope get widget => super.widget as StyleScope;

  /// The scope around this one.
  _StyleScopeElement? get _outer {
    _StyleScopeElement? outer;
    visitAncestorElements((ancestor) {
      if (ancestor is _StyleScopeElement) {
        outer = ancestor;
        return false;
      }
      return true;
    });
    return outer;
  }
}
