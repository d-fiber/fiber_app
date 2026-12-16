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

/// [element] as the monkey log shows it, e.g. `ElevatedButton "Add"`,
/// `ListView`, `TextField "Name"`.
///
/// The type is the nearest widget written by the app or the test rather
/// than by Flutter, or else the nearest one that is not a layout, semantics
/// or gesture wrapper. A `ValueKey` and the first text found below are added
/// when there are some.
@internal
String describeTarget(Element element) {
  final key = element.widget.key;
  final text = _firstText(element);
  return [
    _describeType(element),
    // Global and unique keys print a hash code, which changes between runs.
    if (key is ValueKey) '$key',
    if (text != null) '"$text"',
  ].join(' ');
}

/// The widgets in the way between a gesture detector and the widget the user
/// wrote: never the type shown.
const _plumbing = [
  'RawGestureDetector',
  'GestureDetector',
  'Semantics',
  'MouseRegion',
  'Listener',
  'Focus',
  'Actions',
  'Shortcuts',
  'FocusableActionDetector',
  'DefaultSelectionStyle',
  'IconTheme',
  'DefaultTextStyle',
  'Material',
  'InkWell',
  'InkResponse',
  'Builder',
  'ConstrainedBox',
  'Padding',
  'Align',
  'Center',
  'SizedBox',
  'Container',
  'AnimatedDefaultTextStyle',
  'PhysicalModel',
  'NotificationListener',
  'TapRegion',
  'TextFieldTapRegion',
  'ExcludeSemantics',
  'MergeSemantics',
  'IgnorePointer',
  'AbsorbPointer',
  'RepaintBoundary',
  'KeyedSubtree',
  'Scrollable',
  'EditableText',
  'TextSelectionGestureDetector',
  'CompositedTransformTarget',
  'UnmanagedRestorationScope',
  'BlockSemantics',
  'AnimatedBuilder',
  'ListenableBuilder',
  'CustomPaint',
  'PrimaryScrollController',
  'InputDecorator',
  'Ink',
  'Opacity',
  'FadeTransition',
  'Transform',
  'Stack',
  'Positioned',
  'Expanded',
  'Flexible',
  'Row',
  'Column',
  'ColoredBox',
  'DecoratedBox',
  'ClipRRect',
  'ClipPath',
  'Offstage',
  'TickerMode',
  'ScrollConfiguration',
  'Viewport',
  'LayoutBuilder',
  'Baseline',
];

/// How many ancestors are looked at for a widget created by the app.
const _maxAncestors = 40;

String _describeType(Element element) {
  String? local;
  String? public;
  var depth = 0;
  void consider(Element candidate) {
    final widget = candidate.widget;
    final name = widget.runtimeType.toString();
    if (_isWrittenByApp(widget)) {
      local = name;
    } else if (public == null && !name.startsWith('_') && !_plumbing.contains(name.split('<').first)) {
      public = name;
    }
  }

  consider(element);
  if (local == null) {
    element.visitAncestorElements((ancestor) {
      consider(ancestor);
      return local == null && ++depth < _maxAncestors;
    });
  }
  return local ?? public ?? element.widget.runtimeType.toString();
}

/// Whether [widget] was created by the app or the test, rather than by
/// Flutter or by its libraries of Material and Cupertino, whose widgets
/// Flutter takes for those of the app since they are not in its own package.
bool _isWrittenByApp(Widget widget) {
  if (!debugIsWidgetLocalCreation(widget)) return false;
  final node = widget.toDiagnosticsNode().toJsonMap(
    InspectorSerializationDelegate(service: WidgetInspectorService.instance),
  );
  final location = node['creationLocation'];
  final file = location is Map<String, Object?> ? location['file'] : null;
  return file is! String || !_designLibrary.hasMatch(file);
}

/// A file of `material_ui` or `cupertino_ui`, in the pub cache or in a
/// checkout: `.../material_ui-1.14.0/lib/src/ink_well.dart`.
final RegExp _designLibrary = RegExp(r'[/\\](material_ui|cupertino_ui)(-[^/\\]+)?[/\\]lib[/\\]');

/// The first text below [root], cut to 30 characters, or `null`.
String? _firstText(Element root) {
  String? found;
  void visit(Element element) {
    if (found != null) return;
    found = switch (element.widget) {
      final Text text => text.data ?? text.textSpan?.toPlainText(),
      final RichText text => text.text.toPlainText(),
      final EditableText field => field.controller.text,
      _ => null,
    };
    if (found == null) {
      element.visitChildElements(visit);
    }
  }

  visit(root);
  return switch (found) {
    null => null,
    final text when text.length > 30 => '${text.substring(0, 27)}...',
    final text => text,
  };
}
