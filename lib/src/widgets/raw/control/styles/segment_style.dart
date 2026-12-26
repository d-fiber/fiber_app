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

import 'package:fiber_app/src/widgets/facets/box/spacing/has_spacing.dart';
import 'package:fiber_app/src/widgets/facets/box/spacing/spacing_facet.dart';
import 'package:fiber_app/src/widgets/facets/content/foreground/foreground_facet.dart';
import 'package:fiber_app/src/widgets/facets/content/foreground/has_foreground.dart';
import 'package:fiber_app/src/widgets/facets/content/typography/has_typography.dart';
import 'package:fiber_app/src/widgets/facets/content/typography/typography_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/feedback/feedback_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/feedback/has_feedback.dart';
import 'package:fiber_app/src/widgets/style/core/style.dart';

/// The style of the segments of a segmented control: the space around their label and icon, their text and their
/// colors.
final class SegmentStyle extends Style with HasSpacing, HasTypography, HasForeground, HasFeedback {
  @override
  final SpacingFacet? spacing;

  @override
  final TypographyFacet? typography;

  @override
  final ForegroundFacet? foreground;

  @override
  final FeedbackFacet? feedback;

  /// A style with the facets given, every other left unset.
  const SegmentStyle({this.spacing, this.typography, this.foreground, this.feedback});

  /// This style with those given changed; a function given sets its facet, to null too.
  SegmentStyle copyWith({
    SpacingFacet? Function()? spacing,
    TypographyFacet? Function()? typography,
    ForegroundFacet? Function()? foreground,
    FeedbackFacet? Function()? feedback,
  }) => SegmentStyle(
    spacing: spacing == null ? this.spacing : spacing(),
    typography: typography == null ? this.typography : typography(),
    foreground: foreground == null ? this.foreground : foreground(),
    feedback: feedback == null ? this.feedback : feedback(),
  );

  /// This style with the facets of [other] merged over it, field by field: a field [other] sets wins, a field it leaves
  /// null keeps this one.
  SegmentStyle merge(SegmentStyle? other) => other == null
      ? this
      : SegmentStyle(
          spacing: spacing?.merge(other.spacing) ?? other.spacing,
          typography: typography?.merge(other.typography) ?? other.typography,
          foreground: foreground?.merge(other.foreground) ?? other.foreground,
          feedback: feedback?.merge(other.feedback) ?? other.feedback,
        );
}
