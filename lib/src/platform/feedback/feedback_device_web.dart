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

import 'dart:js_interop';
import 'dart:ui_web' as ui_web;

import 'package:meta/meta.dart';
import 'package:web/web.dart' as web;

/// Whether the app runs on an iPhone, an iPad or an Android device, where
/// the plugin of fiber_app plays the haptics and the sounds. Never in a
/// browser, which plays the sounds itself.
@internal
bool get isFeedbackDevice => false;

/// Plays the sound file of the assets at [asset] in the browser, at
/// [volume] from 0 to 1. A browser that refuses to play before the user
/// touched the page stays quiet.
@internal
Future<void> playBrowserSound({required String asset, required double volume}) async {
  final audio = web.HTMLAudioElement()
    ..src = ui_web.assetManager.getAssetUrl(asset)
    ..volume = volume.clamp(0, 1);
  try {
    await audio.play().toDart;
  } on Object {
    return;
  }
}
