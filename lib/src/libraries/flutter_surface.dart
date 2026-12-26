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

/// The part of Flutter a Fiber app sees, through the library of its family
/// alone, `package:fiber_app/mobile.dart`, `package:fiber_app/desktop.dart`
/// or `package:fiber_app/web.dart`.
///
/// An app never imports `package:flutter`: `fiber_imports_only` reports it.
/// It reads Flutter here, where every name is chosen, so what a screen may
/// use is one list, reviewed like any other API of Fiber. A name the apps
/// need is added below, in its group; a name that leaves breaks the apps
/// that used it, so it leaves with a new version of Fiber.
///
/// The `Text` of Flutter is not among them: the app writes its texts with
/// its own `Text`, generated into `lib/gen/widgets/text/text.g.dart` from the
/// styles of its theme, such as `Text.title1(S.home.title)`, so that the
/// two names never meet in a screen. Nor are its `Icon` and `Icons`: the
/// app draws its own `Icon`, generated into `lib/gen/widgets/icon/icon.g.dart`
/// from the icons of its family, such as `Icon.checkmark()`, each with the
/// glyph of the system it runs on. Nor are the widgets Fiber draws itself:
/// the buttons, `FilledButton`, `FloatingActionButton` and `IconButton`,
/// which the app writes as its own `Button` and `IconButton`, generated from
/// the buttons of its theme, such as `Button.primary(S.task.save)`, and
/// `MaterialApp` with its `ThemeData`, which the root of the app replaces, and the
/// controls, `CheckboxListTile` and `SwitchListTile` with their
/// `ListTileControlAffinity`, which the app writes as its own `Switch`,
/// `Checkbox`, `Radio` and `SegmentedControl`, generated from the controls of
/// its theme, such as `Switch.standard(isOn: state.isDone, onChanged:
/// provider.setDone)`, next to its own `Text` in a row.
///
/// ```dart
/// import 'package:fiber_app/mobile.dart';
///
/// final class HelloView extends StatelessWidget {
///   const HelloView({super.key});
///
///   @override
///   Widget build(BuildContext context) => const Center(child: Icon.checkmark());
/// }
/// ```
library;

export 'dart:ui' show AppLifecycleState, BoxHeightStyle, BoxWidthStyle, ImageFilter, SemanticsRole;

export 'package:fiber_app/src/app/run_app.dart' show runApp;
export 'package:flutter/foundation.dart' show listEquals;
export 'package:flutter/gestures.dart' show DragStartBehavior, PointerDeviceKind;
export 'package:flutter/services.dart' show LogicalKeyboardKey, SystemSoundType;
export 'package:material_ui/material_ui.dart'
    show
        BuildContext,
        State,
        StatefulWidget,
        StatelessWidget,
        ValueKey,
        Key,
        Locale,
        TextDirection,
        Brightness,
        Orientation,
        VoidCallback,
        Widget,
        Center,
        ClipRRect,
        Column,
        Row,
        EdgeInsets,
        EdgeInsetsDirectional,
        EdgeInsetsGeometry,
        BorderRadius,
        Radius,
        BorderRadiusDirectional,
        BorderRadiusGeometry,
        OutlinedBorder,
        Border,
        BorderSide,
        BoxDecoration,
        BoxShadow,
        BlurStyle,
        Shadow,
        BlendMode,
        Clip,
        StrokeCap,
        StrokeJoin,
        DecoratedBox,
        Align,
        Alignment,
        AlignmentDirectional,
        AlignmentGeometry,
        ClipOval,
        ClipPath,
        ClipRect,
        CustomClipper,
        Offset,
        Opacity,
        Path,
        Rect,
        Size,
        Transform,
        Matrix4,
        ColorFilter,
        TileMode,
        FilterQuality,
        Gradient,
        LinearGradient,
        RadialGradient,
        SweepGradient,
        Curve,
        Cubic,
        Curves,
        SpringDescription,
        MouseCursor,
        SystemMouseCursors,
        HitTestBehavior,
        ShortcutActivator,
        SingleActivator,
        CharacterActivator,
        Expanded,
        ListView,
        NeverScrollableScrollPhysics,
        Axis,
        MainAxisSize,
        MainAxisAlignment,
        CrossAxisAlignment,
        FlexFit,
        WrapAlignment,
        TextBaseline,
        Padding,
        SizedBox,
        BoxFit,
        ImageProvider,
        AssetImage,
        NetworkImage,
        ImageRepeat,
        Image,
        TextAlign,
        TextDecoration,
        TextOverflow,
        TextStyle,
        StrutStyle,
        TextHeightBehavior,
        TextWidthBasis,
        TextAlignVertical,
        AppBar,
        Scaffold,
        ListTile,
        InputDecoration,
        TextField,
        TextInputType,
        FocusNode,
        ScrollController,
        TextEditingController,
        GlobalMaterialLocalizations;
