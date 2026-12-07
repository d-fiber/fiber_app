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

/// [source] with each `Assets` chain of [renamed] replaced by its new
/// chain, as [ChainRenamer.rename] does.
String renameChains({
  required String source,
  required Map<String, String> renamed,
}) => ChainRenamer(renamed).rename(source);

/// Renames old `Assets` chains into new ones in Dart sources.
///
/// `clean` uses it after a deletion changed some getters, so the code that
/// read `Assets.logo.png` keeps compiling as `Assets.logo`. Create one for
/// all the renames, then give it each file:
///
/// ```dart
/// ChainRenamer({'Assets.logo.png': 'Assets.logo'})
///     .rename('Image.asset(Assets.logo.png)'); // Image.asset(Assets.logo)
/// ```
final class ChainRenamer {
  /// The new chain of each old one.
  final Map<String, String> _renamed;

  /// Matches any old chain, the longest first, or `null` when there is
  /// none.
  final RegExp? _pattern;

  /// Creates a renamer of each key of [renamed] into its value.
  ChainRenamer(Map<String, String> renamed)
    : _renamed = Map.of(renamed),
      _pattern = _patternOf(renamed.keys);

  /// [source] with each old chain replaced by its new chain.
  ///
  /// Spaces, line breaks and comments between the dots are allowed, and
  /// kept where the chain keeps its members. Each chain is replaced once:
  /// a new chain that is also an old one (`A` to `B`, then `B` to `C`) is
  /// not replaced again.
  String rename(String source) {
    final pattern = _pattern;
    if (pattern == null) return source;
    return source.replaceAllMapped(
      pattern,
      (match) => _renamedText(match.group(0) ?? ''),
    );
  }

  /// [text], an old chain as written in the source, turned into its new
  /// chain: each member is replaced in place, so the spaces and comments
  /// between the members that stay are kept, and the members the new
  /// chain no longer has are dropped with what is between them.
  String _renamedText(String text) {
    final oldMembers = [
      for (final match in _token.allMatches(text))
        if (!text.startsWith('/', match.start)) match,
    ];
    final newChain = _renamed[oldMembers.map(_textOf).join('.')];
    if (newChain == null) return text;
    final newMembers = newChain.split('.');
    final buffer = StringBuffer();
    var cursor = 0;
    final keptCount = oldMembers.length < newMembers.length
        ? oldMembers.length
        : newMembers.length;
    for (var index = 0; index < keptCount; index++) {
      buffer
        ..write(text.substring(cursor, oldMembers[index].start))
        ..write(newMembers[index]);
      cursor = oldMembers[index].end;
    }
    if (newMembers.length > oldMembers.length) {
      buffer.write('.${newMembers.skip(oldMembers.length).join('.')}');
    }
    if (oldMembers.length <= newMembers.length) {
      buffer.write(text.substring(cursor));
    }
    return buffer.toString();
  }

  /// The text [match] matched.
  static String _textOf(Match match) => match.group(0) ?? '';

  /// One pattern that matches any of [chains], the longest first, or
  /// `null` when [chains] is empty.
  static RegExp? _patternOf(Iterable<String> chains) {
    if (chains.isEmpty) return null;
    final longestFirst = chains.toList()
      ..sort((first, second) => second.length.compareTo(first.length));
    final alternatives = [
      for (final chain in longestFirst)
        chain.split('.').map(RegExp.escape).join('$_gap\\.$_gap'),
    ];
    return RegExp('(?<![\\w\$])(?:${alternatives.join('|')})(?![\\w\$])');
  }
}

/// What may stand around a dot of a chain: white space, a line comment
/// with its line break, a block comment.
const String _gap = r'(?:\s|//[^\n]*\n|/\*[\s\S]*?\*/)*';

/// A comment or an identifier, to find the members of a chain as written.
final RegExp _token = RegExp(r'/\*[\s\S]*?\*/|//[^\n]*|[A-Za-z_$][\w$]*');
