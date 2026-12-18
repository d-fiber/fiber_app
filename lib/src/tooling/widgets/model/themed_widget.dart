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

import 'package:fiber_app/src/tooling/widgets/model/value_source.dart';
import 'package:fiber_app/src/tooling/widgets/model/widget_parameter.dart';

/// A widget the build writes into `lib/gen/widgets/` from the theme of the
/// app, on a primitive of Fiber: [ValueWidget] gets one constructor per value
/// of the theme, such as `Text.title1`, and [StyledWidget] one per style of a
/// part of the theme, such as `Pressable.card`.
///
/// The documentation is written with marks the writer fills from the theme:
/// `{fonts}`, `{spacing}` and `{part}` for the code that reads the part,
/// `{first}` for the first value, `{value}` for the value of a constructor,
/// and the name of a `ThemeCode`, such as `{textColor}`, for its code.
///
/// ```dart
/// for (final widget in themedWidgets) print(widget.path); // icon/icon.g.dart, ...
/// ```
sealed class ThemedWidget {
  /// The name of the generated class, such as `Text`.
  final String name;

  /// The path of its file in `lib/gen/widgets/`, in the tree of the
  /// primitives of Fiber.
  final String path;

  /// The primitive of Fiber it builds, such as `RawText`.
  final String fiberWidget;

  /// Its parameters, in order, after the positional one.
  final List<WidgetParameter> parameters;

  /// The lines of the documentation of the class.
  final List<String> docs;

  /// The last line of the documentation of each constructor.
  final String constructorDocs;

  /// A widget.
  const ThemedWidget({
    required this.name,
    required this.path,
    required this.fiberWidget,
    required this.parameters,
    required this.docs,
    required this.constructorDocs,
  });
}

/// A widget with one constant constructor per value of the theme, such as
/// `Text.title1()` or `Gap.small()`, which reads its value as it builds.
final class ValueWidget extends ThemedWidget {
  /// The values it gets a constructor for.
  final ValueSource source;

  /// The private field that holds the value or the function that reads it.
  final String valueField;

  /// The named argument of the primitive that takes the value, null when
  /// the primitive takes it as its positional argument.
  final String? valueArgument;

  /// The positional parameter of each constructor, passed as the positional
  /// argument of the primitive, null when there is none.
  final WidgetParameter? positional;

  /// A widget built from the values of [source].
  const ValueWidget({
    required super.name,
    required super.path,
    required super.fiberWidget,
    required super.parameters,
    required super.docs,
    required super.constructorDocs,
    required this.source,
    required this.valueField,
    this.valueArgument,
    this.positional,
  });
}

/// A widget with one constant constructor per style of a part of the theme,
/// and one parameter per facet of the style, such as `Pressable(...)` and
/// `Pressable.card(...)`: the getter named [widgetGetter] gives the unnamed
/// constructor, every other getter a named one. A widget with no
/// [widgetGetter], such as `Button`, has only named constructors, and is
/// written only when its part has a style for it.
final class StyledWidget extends ThemedWidget {
  /// The class of the part of the theme that holds the styles, such as
  /// `BaseSurfaces`.
  final String part;

  /// The class of the style, such as `SurfaceStyle`, whose `Has`
  /// mixins give the facets.
  final String style;

  /// The name of the getter of the part that gives the unnamed constructor,
  /// null when the widget has none.
  final String? widgetGetter;

  /// The getters of the part that give no named constructor, those of the
  /// other widgets on the same part.
  final List<String> reservedGetters;

  /// The positional parameter of each constructor, passed as the positional
  /// argument of the primitive, such as the label of a button; null when
  /// there is none.
  final WidgetParameter? positional;

  /// A widget built from the styles of [part].
  const StyledWidget({
    required super.name,
    required super.path,
    required super.fiberWidget,
    required super.parameters,
    required super.docs,
    required super.constructorDocs,
    required this.part,
    required this.style,
    required this.widgetGetter,
    required this.reservedGetters,
    this.positional,
  });
}
