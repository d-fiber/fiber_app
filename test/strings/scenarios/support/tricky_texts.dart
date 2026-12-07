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

/// Texts that the generated Dart must escape or keep as they are, by id.
const Map<String, String> trickyTexts = {
  'placeholder': 'Hello {name}, you have {count} messages',
  'dollar': r'Price: $price or ${total} $',
  'backslash': r'C:\Users\new\table \n is not a line break',
  'quotes': '''It's "quoted" and \'\'\' triple''',
  'emoji': 'Done 👍🏽 🇫🇷 👨‍👩‍👧',
  'rtl': 'مرحبا بالعالم שלום',
  'html': '<b>Bold</b> &amp; <a href="x">link</a>',
  'newline': 'First line\nSecond line\n',
  'comment': 'Ends a comment */ and opens one /* and [brackets]',
  'tab': 'Name\tValue',
};

/// [trickyTexts] as a CSV file of one language, every cell quoted.
String trickyCsv() {
  final rows = [
    for (final MapEntry(key: id, value: text) in trickyTexts.entries)
      'content;$id;"${text.replaceAll('"', '""')}"',
  ];
  return 'group;id;en\n${rows.join('\n')}\n';
}
