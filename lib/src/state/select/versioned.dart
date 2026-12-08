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

/// An object that a `ProviderBuilder(select:)` or a
/// `ProviderNotifier.listenTo` sees as changed when its [version] changes,
/// without looking at its content.
///
/// A selected list is compared element by element at each notify. For a
/// large collection, a cache or any object whose content is costly to
/// compare, implement [Versioned] and increment [version] on every change a
/// view can see:
///
/// ```dart
/// final class Feed implements Versioned {
///   final List<Post> _posts = [];
///   @override
///   int version = 0;
///
///   List<Post> get posts => _posts;
///   void add(Post post) {
///     _posts.add(post);
///     version++;
///   }
/// }
///
/// ProviderBuilder<FeedVM>(
///   select: (p) => p.state.feed,
///   builder: (p) => FeedList(p.state.feed.posts),
/// )
/// ```
///
/// A change made without incrementing [version] is not seen: the view keeps
/// showing the old content until something else rebuilds it. Keep the fields
/// private and change them through methods that increment it.
///
/// It works the same when selected inside a list
/// (`[p.state.feed, p.state.title]`), and wins over the content comparison
/// of a `List`, `Map` or `Iterable` that implements it.
// ignore: one_member_abstracts, a capability implemented by user classes
abstract interface class Versioned {
  /// The number of changes made to the content so far.
  ///
  /// The same object with the same version is seen as unchanged, whatever
  /// happened to its content in between.
  int get version;
}
