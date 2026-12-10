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

/// The code generation of the app: each time the app runs
/// `dart run fiber_app:build`, it writes `lib/gen/app/routes.g.dart` from
/// the `@NavigatorView` screens, and `lib/gen/widgets/` from the theme of
/// `lib/src/common/theme/`: one file per widget, in the tree of the
/// widgets of `fiber_app`, and the barrel `widgets.g.dart` a screen
/// imports.
///
/// An app never imports this library: `build.yaml` names its builders,
/// `fiber_app|views`, `fiber_app|routes` and `fiber_app|widgets`.
library;

import 'package:build/build.dart';
import 'package:fiber_app/src/tooling/navigator/builders/routes_builder.dart';
import 'package:fiber_app/src/tooling/navigator/builders/view_collector.dart';
import 'package:fiber_app/src/tooling/widgets/builders/widgets_builder.dart';

/// Reads the `@NavigatorView` classes of each library. The `root` option
/// sets the folder the routes start from (`lib` by default).
Builder viewCollector(BuilderOptions options) => ViewCollector(options.config['root'] as String? ?? 'lib');

/// Writes `lib/gen/app/routes.g.dart` from every view.
Builder routesBuilder(BuilderOptions options) => RoutesBuilder();

/// Writes `lib/gen/widgets/`, the `Text`, `RichText` and `LinkText` of the
/// app in `text/`, its `Gap` and `Separator` in `layout/`, one constructor
/// per name of its theme, and the barrel `widgets.g.dart` that exports
/// them.
Builder widgetsBuilder(BuilderOptions options) => WidgetsBuilder();
