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

part of '../shape.dart';

/// A shape with a notch cut out for another one, as a bottom bar around its
/// floating button.
final class NotchShape extends Shape {
  /// The shape the notch is cut into.
  final Shape host;

  /// The shape the notch makes room for.
  final Shape guest;

  /// The size of the guest, a square as high as the host when null.
  final Size? guestSize;

  /// Where the guest sits on the host, at the top center when null.
  final AlignmentGeometry? guestAlignment;

  /// The space between the guest and the edge of the notch, in logical
  /// pixels.
  final double? margin;

  /// [host] with a notch for [guest].
  const NotchShape({required this.host, required this.guest, this.guestSize, this.guestAlignment, this.margin});

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) {
    final size = guestSize ?? Size.square(rect.height);
    final center = (guestAlignment ?? Alignment.topCenter).resolve(textDirection).withinRect(rect);
    final guestRect = Rect.fromCenter(center: center, width: size.width, height: size.height).inflate(margin ?? 0);
    return Path.combine(
      PathOperation.difference,
      host.pathOf(rect: rect, textDirection: textDirection),
      guest.pathOf(rect: guestRect, textDirection: textDirection),
    );
  }

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  NotchShape copyWith({
    Shape? host,
    Shape? guest,
    Size? Function()? guestSize,
    AlignmentGeometry? Function()? guestAlignment,
    double? Function()? margin,
  }) => NotchShape(
    host: host ?? this.host,
    guest: guest ?? this.guest,
    guestSize: guestSize == null ? this.guestSize : guestSize(),
    guestAlignment: guestAlignment == null ? this.guestAlignment : guestAlignment(),
    margin: margin == null ? this.margin : margin(),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'host', value: host)
    ..value(name: 'guest', value: guest)
    ..value(name: 'guestSize', value: guestSize)
    ..value(name: 'guestAlignment', value: guestAlignment)
    ..value(name: 'margin', value: margin);
}
