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

import 'package:fiber_app/src/values/feedback/native/feedback_api.g.dart';
import 'package:fiber_app/src/values/feedback/native/feedback_device.dart';
import 'package:flutter/services.dart';
import 'package:meta/meta.dart';

/// The host of the plugin of fiber_app, which plays the exact haptics and
/// the sound files of the app on iOS and Android; null off those devices
/// and in tests, where the callers play what Flutter has instead.
///
/// A test sets it to a fake host to read the calls:
///
/// ```dart
/// feedbackHost = FakeFeedbackHost();
/// ```
@internal
FeedbackHostApi? feedbackHost = isFeedbackDevice ? FeedbackHostApi() : null;

/// Plays [haptic] through [feedbackHost], or gives null without a host. A
/// host that fails, such as an app built without the plugin, plays
/// [fallback].
///
/// ```dart
/// playNativeHaptic(haptic: NativeHaptic.toggleOn, fallback: HapticFeedback.mediumImpact) ??
///     HapticFeedback.mediumImpact();
/// ```
@internal
Future<void>? playNativeHaptic({required NativeHaptic haptic, required Future<void> Function() fallback}) =>
    feedbackHost?.playHaptic(haptic).catchError((_) => fallback(), test: _isChannelError);

/// Plays [sound] through [feedbackHost], or gives null without a host.
@internal
Future<void>? playNativeSound(SoundMessage sound) =>
    feedbackHost?.playSound(sound).catchError((_) {}, test: _isChannelError);

bool _isChannelError(Object error) => error is PlatformException || error is MissingPluginException;
