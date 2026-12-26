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

import 'package:fiber_app/src/tooling/builders/navigator/model/dart_code.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/path_segment.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/view_parameter.dart';
import 'package:fiber_app/src/tooling/builders/navigator/model/view_path.dart';
import 'package:fiber_app/src/tooling/builders/navigator/naming/name_cases.dart';

/// One `@NavigatorView` of the app, as the first pass of the builder reads
/// it from its source and the second one writes it as routes.
///
/// ```dart
/// // lib/store/store_view.dart
/// @NavigatorView(name: 'store')
/// final class StoreView extends StatelessWidget {
///   const StoreView({super.key, required this.storeId, this.tab});
///   ...
/// }
/// // className StoreView, folders [store], isMain, path /store/:storeId
/// ```
final class ViewDeclaration {
  /// The class of the screen.
  final String className;

  /// The library that declares it (`package:app/shop/product_view.dart`).
  final Uri library;

  /// The name given in `@NavigatorView`, in snake_case (`cart_review`).
  final String name;

  /// Whether the app starts on this view.
  final bool isInitial;

  /// The folders between the root of the routes and its file (`[shop]`).
  final List<String> folders;

  /// The parameters of its constructor, `key` aside, in their order.
  final List<ViewParameter> parameters;

  /// Its transition (`NavigatorTransition.fade`), `null` for the one of the
  /// router.
  final DartCode? transition;

  /// Whether the back swipe of iOS closes it.
  final bool isGesturePopAllowed;

  /// Whether it is the main view of its folder: named like the folder
  /// (`store` in `lib/store/`), it opens at the path of the folder and with
  /// a call of the folder (`context.navigator.store()`).
  late final bool isMain = folders.isNotEmpty && folders.last.camelCase == memberName;

  /// The name of its method in `context.navigator` and in `AppLocations`:
  /// [name] in lowerCamelCase, `cartReview` for `cart_review`.
  late final String memberName = name.camelCase;

  /// The path that opens it: `/shop/product/:id`.
  late final ViewPath path = ViewPath([
    for (final folder in folders) FixedSegment(folder.kebabCase),
    if (!isMain) FixedSegment(name.kebabCase),
    for (final parameter in pathParameters) ParameterSegment(parameter),
  ]);

  /// The view [className], declared in [library], named [name].
  ViewDeclaration({
    required this.className,
    required this.library,
    required this.name,
    required this.isInitial,
    required this.folders,
    required this.parameters,
    this.transition,
    this.isGesturePopAllowed = true,
  });

  /// A view saved by [toJson] in the first pass of the builder.
  ///
  /// Throws a [FormatException] when [json] is not one.
  factory ViewDeclaration.fromJson(Map<String, Object?> json) => switch (json) {
    {
      'className': final String className,
      'library': final String library,
      'name': final String name,
      'isInitial': final bool isInitial,
      'folders': final List<Object?> folders,
      'parameters': final List<Object?> parameters,
      'gesturePop': final bool isGesturePopAllowed,
    } =>
      ViewDeclaration(
        className: className,
        library: Uri.parse(library),
        name: name,
        isInitial: isInitial,
        folders: folders.map((folder) => '$folder').toList(),
        parameters: [
          for (final parameter in parameters)
            if (parameter case final Map<String, Object?> saved) ViewParameter.fromJson(saved),
        ],
        transition: switch (json['transition']) {
          final String code => DartCode(code),
          _ => null,
        },
        isGesturePopAllowed: isGesturePopAllowed,
      ),
    _ => throw FormatException('Not a view saved by navigator', json),
  };

  /// The view as the messages of the build name it, with its library, so
  /// that two views of the same class name tell apart:
  /// `ProductView (package:app/shop/product_view.dart)`.
  String get description => '$className ($library)';

  /// The class of the screen, named through its library.
  DartCode get classCode => DartCode.reference(name: className, library: library);

  /// The parameters that go in the path, in their order.
  Iterable<PathParameter> get pathParameters => parameters.whereType<PathParameter>();

  /// The parameters that go in the query, in their order.
  Iterable<QueryParameter> get queryParameters => parameters.whereType<QueryParameter>();

  /// This view as the first pass of the builder saves it for the second
  /// one.
  Map<String, Object?> toJson() => {
    'className': className,
    'library': '$library',
    'name': name,
    'isInitial': isInitial,
    'folders': folders,
    'parameters': parameters.map((parameter) => parameter.toJson()).toList(),
    'transition': transition?.text,
    'gesturePop': isGesturePopAllowed,
  };
}
