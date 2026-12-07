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

import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/nullability_suffix.dart';
import 'package:analyzer/dart/element/type.dart';

import 'package:fiber_app/src/navigator/builder/checking/declarations/extension_type_check.dart';
import 'package:fiber_app/src/navigator/builder/checking/refusals/parameter_refusal.dart';
import 'package:fiber_app/src/navigator/builder/model/url_value_kind.dart';

/// The type of a parameter of a view, seen as what it puts in the URL.
///
/// A parameter is a value a URL holds (`int`, an enum...), or an extension
/// type over one (`extension type ProductId(String value)`), written in
/// the URL as the value it wraps.
final class UrlType {
  /// The type the constructor declares.
  final DartType declared;

  /// What the value holds in the URL.
  final UrlValueKind kind;

  /// The extension type [declared] is, `null` when it is not one.
  final ExtensionTypeElement? extensionType;

  /// The type [declared] of a parameter, wrapping its value in
  /// [extensionType] when it is one, whose value is of [kind].
  const UrlType({
    required this.declared,
    required this.kind,
    this.extensionType,
  });

  /// The type of [parameter] of the view [view].
  ///
  /// Throws a [TypeOutsideUrlRefusal] when a URL cannot hold its value, and
  /// the refusals of [checkExtensionType] when it is an extension type the
  /// route cannot build.
  factory UrlType.of({
    required FormalParameterElement parameter,
    required String view,
  }) {
    final declared = parameter.type;
    final extensionType = switch (declared) {
      InterfaceType(element: final ExtensionTypeElement element) => element,
      _ => null,
    };
    final value = extensionType?.representation.type ?? declared;
    final kind = _kindOf(value);
    if (kind == null) {
      throw TypeOutsideUrlRefusal(
        parameter: parameter,
        view: view,
        type: _describe(type: declared, extensionType: extensionType),
      );
    }
    if (extensionType != null) {
      checkExtensionType(
        extensionType: extensionType,
        parameter: parameter,
        view: view,
      );
    }
    return UrlType(
      declared: declared,
      kind: kind,
      extensionType: extensionType,
    );
  }

  /// The type of the value the URL holds: the representation of
  /// [extensionType], else [declared].
  DartType get value => extensionType?.representation.type ?? declared;

  /// Whether the declared type accepts `null`.
  bool get isNullable =>
      declared.nullabilitySuffix == NullabilitySuffix.question;
}

/// What a value of [type] holds in a URL, `null` when no URL can hold it.
UrlValueKind? _kindOf(DartType type) => switch (type) {
  _ when type.isDartCoreString => UrlValueKind.string,
  _ when type.isDartCoreInt => UrlValueKind.integer,
  _ when type.isDartCoreDouble => UrlValueKind.decimal,
  _ when type.isDartCoreNum => UrlValueKind.number,
  _ when type.isDartCoreBool => UrlValueKind.boolean,
  InterfaceType(element: EnumElement()) => UrlValueKind.enumValue,
  InterfaceType(:final element) when element.library.isDartCore =>
    switch (element.name) {
      'DateTime' => UrlValueKind.dateTime,
      'Duration' => UrlValueKind.duration,
      'Uri' => UrlValueKind.uri,
      _ => null,
    },
  _ => null,
};

/// [type] as the refusal of a type outside the URL names it, with the type
/// it wraps when it is the extension type [extensionType].
String _describe({
  required DartType type,
  required ExtensionTypeElement? extensionType,
}) {
  final name = type.getDisplayString();
  return switch (extensionType) {
    final extensionType? =>
      '$name, an extension type over '
          '${extensionType.representation.type.getDisplayString()}',
    null => name,
  };
}
