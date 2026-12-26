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

import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// A segment of a segmented control: its label, and an icon and a tooltip when given.
final class Segment with Parity {
  /// The text of the segment, which a screen reader reads even when an icon shows alone.
  final String label;

  /// The icon before the label.
  final Widget? icon;

  /// A text shown next to the segment while the mouse rests on it, on a computer and in a browser only.
  final String? tooltip;

  /// The values given, the others left unset.
  const Segment({required this.label, this.icon, this.tooltip});

  /// These values with those given changed; a function given sets its value, to null too.
  Segment copyWith({String? label, Widget? Function()? icon, String? Function()? tooltip}) => Segment(
    label: label ?? this.label,
    icon: icon == null ? this.icon : icon(),
    tooltip: tooltip == null ? this.tooltip : tooltip(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  Segment merge(Segment? other) =>
      other == null ? this : Segment(label: other.label, icon: other.icon ?? icon, tooltip: other.tooltip ?? tooltip);

  @override
  void props(ParityProps props) => props
    ..value(name: 'label', value: label)
    ..value(name: 'icon', value: icon)
    ..value(name: 'tooltip', value: tooltip);
}
