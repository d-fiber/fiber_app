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

/// The layout of the screens of a theme: the padding around a page, the
/// padding inside a block of content, and the other measures that place
/// the content on a screen the app adds, such as its widest line.
///
/// They are not steps of the scale of spaces: a page keeps its padding
/// when the spaces between its items change, so they live apart, in
/// `lib/src/common/theme/layout.dart`, each an `EdgeInsets` a `Padding`
/// takes as it is, which the `Gap` and the `Separator` the build generates
/// from the spaces leave out. Fiber reads none of them, so it asks for
/// none: the app changes, renames, adds or removes a value there:
///
/// ```dart
/// final class Layout extends FiberLayout {
///   const Layout();
///
///   EdgeInsets get page => const EdgeInsets.all(16);
///
///   EdgeInsets get content => const EdgeInsets.all(10);
/// }
///
/// Padding(padding: Theme.layout.page, child: content);
/// ```
abstract base class FiberLayout {
  /// The layout of a theme.
  const FiberLayout();
}
