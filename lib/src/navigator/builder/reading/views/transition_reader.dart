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

import 'package:analyzer/dart/constant/value.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:fiber_app/src/navigator/builder/checking/refusals/view_refusal.dart';
import 'package:fiber_app/src/navigator/builder/model/dart_code.dart';
import 'package:source_gen/source_gen.dart';

/// The `transition` [constant] of the annotation of [view], as the code of
/// its `ViewRoute` writes it: `NavigatorTransition.fade`, or
/// `NavigatorTransition.custom(builder: ...)` with the builder named
/// through its library.
///
/// The constant is read by the class of its value, so a transition given
/// through a constant of the app (`const appFade = NavigatorTransition.fade`)
/// reads the same.
///
/// Throws an [UnsupportedTransitionRefusal] for a custom transition whose
/// builder is not a public top-level or static function, which the
/// generated file could not name.
DartCode transitionCodeOf({
  required ConstantReader constant,
  required ClassElement view,
}) {
  final transition = constant.objectValue;
  final className = transition.type?.element?.name;
  if (_namedTransitions[className] case final name?) {
    return DartCode('NavigatorTransition.$name');
  }
  final builder = _builderOf(transition);
  if (builder == null) {
    throw UnsupportedTransitionRefusal(view);
  }
  final duration = _microsecondsOf(transition.getField('duration'));
  final reverse = _microsecondsOf(transition.getField('_reverseDuration'));
  return DartCode(
    [
      'NavigatorTransition.custom(builder: $builder',
      if (duration != null) ', duration: Duration(microseconds: $duration)',
      if (reverse != null)
        ', reverseDuration: Duration(microseconds: $reverse)',
      ')',
    ].join(),
  );
}

/// The constant of `NavigatorTransition` each of its classes stands for,
/// by the name of the class.
const Map<String, String> _namedTransitions = {
  'SystemNavigatorTransition': 'system',
  'FadeNavigatorTransition': 'fade',
  'InstantNavigatorTransition': 'none',
  'MaterialNavigatorTransition': 'material',
  'CupertinoNavigatorTransition': 'cupertino',
};

/// The builder of the custom [transition], named through its library,
/// `null` when it is not a public top-level or static function.
DartCode? _builderOf(DartObject transition) =>
    switch (transition.getField('builder')?.toFunctionValue()) {
      TopLevelFunctionElement(:final name?, :final library, isPublic: true) =>
        DartCode.reference(name: name, library: library.uri),
      MethodElement(
        isStatic: true,
        isPublic: true,
        :final name?,
        enclosingElement: InterfaceElement(
          name: final owner?,
          isPublic: true,
          :final library,
        ),
      ) =>
        DartCode.reference(name: '$owner.$name', library: library.uri),
      _ => null,
    };

/// The microseconds of the constant [duration], `null` for `null`.
int? _microsecondsOf(DartObject? duration) =>
    duration?.getField('inMicroseconds')?.toIntValue();
