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

part of '../parameter_refusal.dart';

/// The parameter has a type a URL cannot hold: an object, a list, a
/// callback.
///
/// The message lists the types a view takes, and advises to pass an id
/// and load the object in the screen.
final class TypeOutsideUrlRefusal extends ParameterRefusal {
  /// The types a view takes, as the message lists them.
  static const String _urlTypes =
      'String, int, double, num, bool, DateTime, Duration, Uri, an enum, or '
      'an extension type over one of them (extension type ProductId(String '
      'value))';

  /// The refusal of [parameter] of the view [view], whose type reads
  /// [type] (`Item?`, or `Basket, an extension type over List<int>`).
  TypeOutsideUrlRefusal({required super.parameter, required super.view, required String type})
    : super(
        reason:
            'has the type $type, which a URL cannot hold. A @NavigatorView '
            'takes only $_urlTypes, so that the screen opens the same from '
            'a link, a reload of the page or the browser history. Pass an '
            'id in the URL instead (required this.'
            '${_idName(parameter.name ?? '')}) and load the object in the '
            'screen, through its ViewModel or a service',
      );

  /// The name of the id the message advises for the parameter [name]:
  /// `itemId` for `item`.
  static String _idName(String name) => name.endsWith('Id') || name == 'id' ? name : '${name}Id';
}
