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

import 'package:fiber_app/src/values/design/icon/icon_glyph.dart';
import 'package:fiber_app/src/widgets/raw/text/read_more_trigger_builder.dart';

part 'read_more_triggers/custom_read_more_trigger.dart';
part 'read_more_triggers/icon_read_more_trigger.dart';
part 'read_more_triggers/text_read_more_trigger.dart';

/// What a `ReadMore.fade` shows under the text to open it: the words of
/// `more`, an icon, or a widget of the app.
///
/// ```dart
/// ReadMore.fade(more: S.common.readMore);
/// ReadMore.fade(more: S.common.readMore, trigger: ReadMoreTrigger.icon(FamilyIcons.chevronDown.current));
/// ReadMore.fade(
///   more: S.common.readMore,
///   trigger: ReadMoreTrigger.custom((isOpen, toggle) => Button.text(S.common.readMore, onTap: toggle)),
/// );
/// ```
///
/// The list of kinds is closed: a new kind would be a new major version.
sealed class ReadMoreTrigger {
  const ReadMoreTrigger._();

  /// The words of `more`, in the color of the text: the default.
  const factory ReadMoreTrigger.text() = TextReadMoreTrigger;

  /// An icon of [glyph], in the color and at the size of the text, which a
  /// screen reader reads as the words of `more`.
  const factory ReadMoreTrigger.icon(IconGlyph glyph) = IconReadMoreTrigger;

  /// The widget that [builder] returns, which opens the text by calling
  /// its `toggle`.
  const factory ReadMoreTrigger.custom(ReadMoreTriggerBuilder builder) = CustomReadMoreTrigger;
}
