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

/// The segmented controls of a theme, one getter each, which the generated `SegmentedControl` takes: each `SegmentedControlStyle` getter gives a
/// constructor of `SegmentedControl`, such as `SegmentedControl.standard(segments: segments, selectedIndex: state.filter.index, onSelected: provider.filterAt)`.
///
/// Fiber reads none of them, so it asks for none: the app writes `lib/src/common/theme/segmented_controls.dart`, which
/// `fiber create` fills with every value written out, and `Theme` holds it as `static const SegmentedControls segmentedControls =
/// SegmentedControls();`, which it does not give to `BaseTheme`. Another segmented control is one more getter, and a variant of another one
/// is written with `copyWith`. Each getter is read as the segmented control builds, so that a change of mode shows at once:
///
/// ```dart
/// final class SegmentedControls extends BaseSegmentedControls {
///   const SegmentedControls();
///
///   SegmentedControlStyle get standard => SegmentedControlStyle(
///     background: BackgroundFacet(fill: States.all(Fill.color(Theme.colors.surface.fill))),
///     thumb: ControlPartStyle(background: BackgroundFacet(fill: States.all(Fill.color(Theme.colors.background.primary)))),
///   );
/// }
/// ```
abstract base class BaseSegmentedControls {
  /// The segmented controls of a theme.
  const BaseSegmentedControls();
}
