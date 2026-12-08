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

/// A part of what Analytika captures on its own, which
/// `AnalytikaCapture.start(parts:)` starts and `AnalytikaCapture` stops
/// and starts again.
///
/// ```dart
/// AnalytikaCapture.start(parts: {CapturePart.screens});
/// AnalytikaCapture.taps.start();
/// ```
///
/// What the app records itself, its events, errors, retries, searches and
/// tabs, and the sessions that hold everything, are not parts: they are
/// recorded whatever runs, as long as the consent is granted.
enum CapturePart {
  /// The taps, long presses, double taps and dead taps, each named after
  /// the widget hit.
  taps,

  /// The bursts of rage taps, found as `RageTapOptions` says. They are
  /// found from the pointers themselves, so they are recorded even while
  /// [taps] is stopped.
  rageTaps,

  /// The time each text field kept the focus. What is typed is never read.
  fields,

  /// How far each screen scrolled, from the vertical list the user last
  /// touched.
  scrolls,

  /// The visits of screens an `AnalytikaNavigatorObserver` sees, and the
  /// dialogs and sheets opened over them. While it is stopped, the visit on
  /// top ends at the next change of screen and no new visit starts; once it
  /// runs again, the screen on top starts a visit.
  screens,

  /// The frames drawn during each visit, the janky ones and the worst one.
  frames;

  /// Every part, which `AnalytikaCapture.start()` starts unless told
  /// otherwise.
  static const Set<CapturePart> every = {
    taps,
    rageTaps,
    fields,
    scrolls,
    screens,
    frames,
  };

  /// Whether this part reads the pointers of the app.
  bool get readsPointers => this == taps || this == rageTaps || this == scrolls;
}
