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

import 'package:fiber_app/src/widgets/style/context/conditions/context_variant.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/resolve_context.dart';
import 'package:fiber_app/src/widgets/style/context/sizing/size_basis.dart';
import 'package:fiber_app/src/widgets/style/context/sizing/size_class.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// A value that changes with the room a widget has, such as a row of buttons that becomes a column on a phone.
///
/// Only [compact] is required. A class left null takes the value of the next narrower class given, so that a value
/// names only the widths where it changes; [variants] come first, for a place in a list, an orientation or a large
/// text:
///
/// ```dart
/// const direction = Responsive<Axis>(
///   compact: Axis.vertical,
///   medium: Axis.horizontal,
///   variants: <ContextVariant<Axis>>[
///     ContextVariant<Axis>(when: ContextCondition(isAccessibilityTextSize: true), value: Axis.vertical),
///   ],
/// );
/// direction.resolve(const ResolveContext(windowClass: SizeClass.large)); // Axis.horizontal
/// ```
final class Responsive<T extends Object> with Parity {
  /// The value in a compact width, such as a phone held upright, and when the width is not known.
  final T compact;

  /// The value in a medium width.
  final T? medium;

  /// The value in an expanded width.
  final T? expanded;

  /// The value in a large width.
  final T? large;

  /// The value in an extra large width.
  final T? extraLarge;

  /// Whether the width measured is the one of the window or the one the parent gives.
  final SizeBasis basis;

  /// Values for a context, read before the width; the first whose condition the widget meets wins.
  final List<ContextVariant<T>>? variants;

  /// A value for each class of width, falling back as the class explains.
  const Responsive({
    required this.compact,
    this.medium,
    this.expanded,
    this.large,
    this.extraLarge,
    this.basis = SizeBasis.window,
    this.variants,
  });

  /// [value] at every width.
  const Responsive.all(T value)
    : compact = value,
      medium = null,
      expanded = null,
      large = null,
      extraLarge = null,
      basis = SizeBasis.window,
      variants = null;

  /// The value given for [sizeClass], or null when it is left null.
  T? valueOf(SizeClass sizeClass) => switch (sizeClass) {
    SizeClass.compact => compact,
    SizeClass.medium => medium,
    SizeClass.expanded => expanded,
    SizeClass.large => large,
    SizeClass.extraLarge => extraLarge,
  };

  /// The value for a widget in [context], as the class explains.
  T resolve(ResolveContext context) {
    final variants = this.variants;
    if (variants != null) {
      for (final variant in variants) {
        if (variant.when.matches(context)) return variant.value;
      }
    }
    final sizeClass = switch (basis) {
      SizeBasis.window => context.windowClass,
      SizeBasis.container => context.containerClass,
    };
    if (sizeClass == null) return compact;
    for (var index = sizeClass.index; index > 0; index--) {
      final value = valueOf(SizeClass.values[index]);
      if (value != null) return value;
    }
    return compact;
  }

  /// These values with those given changed; a function given sets its value, to null too.
  Responsive<T> copyWith({
    T? compact,
    T? Function()? medium,
    T? Function()? expanded,
    T? Function()? large,
    T? Function()? extraLarge,
    SizeBasis? basis,
    List<ContextVariant<T>>? Function()? variants,
  }) => Responsive<T>(
    compact: compact ?? this.compact,
    medium: medium == null ? this.medium : medium(),
    expanded: expanded == null ? this.expanded : expanded(),
    large: large == null ? this.large : large(),
    extraLarge: extraLarge == null ? this.extraLarge : extraLarge(),
    basis: basis ?? this.basis,
    variants: variants == null ? this.variants : variants(),
  );

  /// These values, each turned by [convert].
  Responsive<R> map<R extends Object>(R Function(T value) convert) => Responsive<R>(
    compact: convert(compact),
    medium: _mapped(value: medium, convert: convert),
    expanded: _mapped(value: expanded, convert: convert),
    large: _mapped(value: large, convert: convert),
    extraLarge: _mapped(value: extraLarge, convert: convert),
    basis: basis,
    variants: variants?.map((variant) => ContextVariant<R>(when: variant.when, value: convert(variant.value))).toList(),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'compact', value: compact)
    ..value(name: 'medium', value: medium)
    ..value(name: 'expanded', value: expanded)
    ..value(name: 'large', value: large)
    ..value(name: 'extraLarge', value: extraLarge)
    ..value(name: 'basis', value: basis)
    ..value(name: 'variants', value: variants);

  static R? _mapped<T extends Object, R extends Object>({required T? value, required R Function(T value) convert}) =>
      value == null ? null : convert(value);
}
