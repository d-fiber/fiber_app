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

part of '../image_placeholder.dart';

/// The initials of a name in the room of the image, as an avatar.
final class InitialsPlaceholder extends ImagePlaceholder {
  /// The style of the initials.
  final TextStyle? textStyle;

  /// What the room is painted with under the initials.
  final Fill? fill;

  /// The values given, the others left unset.
  const InitialsPlaceholder({this.textStyle, this.fill});

  /// These values with those given changed; a function given sets its value, to null too.
  InitialsPlaceholder copyWith({TextStyle? Function()? textStyle, Fill? Function()? fill}) => InitialsPlaceholder(
    textStyle: textStyle == null ? this.textStyle : textStyle(),
    fill: fill == null ? this.fill : fill(),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'textStyle', value: textStyle)
    ..value(name: 'fill', value: fill);
}
