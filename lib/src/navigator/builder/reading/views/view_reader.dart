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
import 'package:fiber_app/src/navigator/builder/checking/declarations/view_class_check.dart';
import 'package:fiber_app/src/navigator/builder/checking/refusals/view_refusal.dart';
import 'package:fiber_app/src/navigator/builder/model/view_declaration.dart';
import 'package:fiber_app/src/navigator/builder/reading/parameters/parameter_reader.dart';
import 'package:fiber_app/src/navigator/builder/reading/views/navigator_view_annotation.dart';
import 'package:fiber_app/src/navigator/builder/reading/views/transition_reader.dart';
import 'package:path/path.dart' show posix;
import 'package:source_gen/source_gen.dart';

/// Reads the `@NavigatorView` classes of a resolved library into the
/// [ViewDeclaration]s the routes are written from.
///
/// [root] is the folder the routes start from (`lib` by default): a view
/// in `lib/shop/` is under `context.navigator.shop`.
///
/// ```dart
/// final views = const ViewReader('lib').viewsOf(library, 'lib/shop/product_view.dart');
/// ```
final class ViewReader {
  /// The folder the routes start from, relative to the package.
  final String root;

  /// The annotation, found by name: it imports Flutter, which the builder,
  /// running outside of an app, cannot load.
  static const TypeChecker _annotation = TypeChecker.typeNamedLiterally(
    'NavigatorView',
    inPackage: 'fiber_app',
  );

  /// A `part` directive, whose file may declare a view the library itself
  /// does not name.
  static final RegExp _partDirective = RegExp(
    r'''^\s*part\s+['"]''',
    multiLine: true,
  );

  /// A reader whose routes start at [root].
  const ViewReader(this.root);

  /// Whether [source] may hold a `@NavigatorView`, a quick look at its
  /// text that lets the build skip the many files that declare no view.
  ///
  /// It also matches `@app.NavigatorView(` behind an import prefix, and
  /// any library with parts, as a part may declare a view.
  static bool mayDeclareView(String source) =>
      source.contains('NavigatorView') || _partDirective.hasMatch(source);

  /// The views [library] declares, in its own file or in its parts, whose
  /// file is at [path] in the package (`lib/shop/product_view.dart`).
  ///
  /// Throws a `ViewRefusal` or a `ParameterRefusal` that names the class
  /// when a view cannot become a route, such as an annotation on a mixin
  /// or given twice.
  List<ViewDeclaration> viewsOf({
    required LibraryElement library,
    required String path,
  }) => [
    for (final element in library.children)
      if (_annotationOf(element) case final annotation?)
        _read(view: viewClassOf(element), annotation: annotation, path: path),
  ];

  /// The `@NavigatorView` of [element], `null` when it has none.
  ///
  /// Throws a [RepeatedAnnotationRefusal] when it has several.
  static NavigatorViewAnnotation? _annotationOf(Element element) =>
      switch (_annotation.annotationsOf(element).toList()) {
        [] => null,
        [final annotation] => NavigatorViewAnnotation(
          ConstantReader(annotation),
        ),
        _ => throw RepeatedAnnotationRefusal(element),
      };

  /// The declaration of [view], marked with [annotation], in the file at
  /// [path].
  ViewDeclaration _read({
    required ClassElement view,
    required NavigatorViewAnnotation annotation,
    required String path,
  }) {
    final name = annotation.name;
    checkViewName(view: view, name: name);
    final className = view.name ?? '';
    final parameters = ParameterReader(className)
        .readAll(publicConstructorOf(view));
    final transition = switch (annotation.transition) {
      final constant? => transitionCodeOf(constant: constant, view: view),
      null => null,
    };
    return ViewDeclaration(
      className: className,
      library: view.library.uri,
      name: name,
      isInitial: annotation.isInitial,
      folders: _foldersOf(view: view, path: path),
      parameters: parameters,
      transition: transition,
      gesturePop: annotation.gesturePop,
    );
  }

  /// The folders between [root] and the file of [view], at [path].
  ///
  /// Throws a [ViewOutsideRootRefusal] when the file is outside of [root].
  List<String> _foldersOf({required ClassElement view, required String path}) {
    final folder = posix.dirname(path);
    if (folder != root && !posix.isWithin(root, folder)) {
      throw ViewOutsideRootRefusal(view: view, folder: folder, root: root);
    }
    return [
      for (final name in posix.split(posix.relative(folder, from: root)))
        if (name != '.') name,
    ];
  }
}
