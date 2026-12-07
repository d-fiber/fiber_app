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

import 'package:flutter/material.dart';
import 'package:strings_example/gen/strings.g.dart';

/// The screen of the example: its texts in the language of the app, a
/// button per language of [S.languages], and one that goes back to the
/// language of the phone.
final class HomePage extends StatelessWidget {
  /// Called with the language the user picks, `null` for the language of
  /// the phone.
  final ValueChanged<Language?> onLanguageChosen;

  /// The screen, which gives the language the user picks to
  /// [onLanguageChosen], `null` for the language of the phone.
  const HomePage({required this.onLanguageChosen, super.key});

  @override
  Widget build(BuildContext context) {
    S.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(S.home.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(S.home.hint),
          Text(S.home.next),
          Text(S.common.next),
          Text(S.home.englishOnly),
          TextButton(
            onPressed: () => onLanguageChosen(null),
            child: Text(S.home.phoneLanguage),
          ),
          for (final language in S.languages)
            TextButton(
              onPressed: () => onLanguageChosen(language),
              child: Text(language.tag),
            ),
        ],
      ),
    );
  }
}
