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

/// The part of Flutter a Fiber app sees, through `fiber_app.dart` alone.
///
/// An app never imports `package:flutter`: `fiber_imports_only` reports it.
/// It reads Flutter here, where every name is chosen, so what a screen may
/// use is one list, reviewed like any other API of Fiber. A name the apps
/// need is added below, in its group; a name that leaves breaks the apps
/// that used it, so it leaves with a new version of Fiber.
///
/// ```dart
/// import 'package:fiber_app/fiber_app.dart';
///
/// final class HelloView extends StatelessWidget {
///   const HelloView({super.key});
///
///   @override
///   Widget build(BuildContext context) => const Center(child: Text('Hello'));
/// }
/// ```
library;

export 'package:fiber_app/src/run_app.dart' show runApp;
export 'package:flutter/foundation.dart' show listEquals;
export 'package:flutter/material.dart'
    show
        // The app and its widgets.
        BuildContext,
        MaterialApp,
        State,
        StatefulWidget,
        StatelessWidget,
        ValueKey,
        VoidCallback,
        Widget,
        // The layout.
        Center,
        Column,
        EdgeInsets,
        Expanded,
        ListView,
        MainAxisSize,
        Padding,
        SizedBox,
        // The texts, the images and the icons.
        BoxFit,
        Icon,
        Icons,
        Image,
        Text,
        TextStyle,
        // The theme.
        Colors,
        Theme,
        ThemeData,
        // The screens of Material.
        AppBar,
        Scaffold,
        // The lists.
        CheckboxListTile,
        ListTile,
        ListTileControlAffinity,
        SwitchListTile,
        // The buttons.
        FilledButton,
        FloatingActionButton,
        IconButton,
        // The fields.
        InputDecoration,
        TextField,
        TextInputType,
        // The controllers, created in the state of a provider, which
        // disposes of them.
        FocusNode,
        ScrollController,
        TextEditingController;
export 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalMaterialLocalizations;
