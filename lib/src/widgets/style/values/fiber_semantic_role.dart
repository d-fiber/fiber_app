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

import 'package:flutter/semantics.dart';

/// What a widget is to a screen reader: a button, a link, a header, a tab,
/// a landmark and every other role the systems read aloud.
///
/// A style sets it once, so that every widget built with it is read the
/// same way; the states, such as checked or selected, come from the widget.
/// A role the systems do not know yet is read as the nearest one they know,
/// or by its content alone, until Flutter knows it:
///
/// ```dart
/// FiberAccessibilityFacet(role: FiberSemanticRole.tab);
/// ```
enum FiberSemanticRole {
  /// No role: the widget is read by its content alone.
  none(SemanticsRole.none),

  /// A button.
  button(SemanticsRole.none, isButton: true),

  /// A link to another place.
  link(SemanticsRole.none, isLink: true),

  /// A header, which a screen reader lets the user jump between.
  header(SemanticsRole.none, isHeader: true),

  /// An image.
  image(SemanticsRole.none, isImage: true),

  /// A field the user types in.
  textField(SemanticsRole.none, isTextField: true),

  /// A field the user types a search in.
  searchBox(SemanticsRole.none, isTextField: true),

  /// A box that is checked or not.
  checkbox(SemanticsRole.none, isCheckable: true),

  /// One choice of a group, of which one only is picked.
  radio(SemanticsRole.none, isCheckable: true, isInMutuallyExclusiveGroup: true),

  /// A switch, on or off.
  toggle(SemanticsRole.none, isToggle: true),

  /// A value picked along a track.
  slider(SemanticsRole.none, isSlider: true),

  /// A key of a keyboard drawn on screen.
  keyboardKey(SemanticsRole.none, isKeyboardKey: true),

  /// A tab.
  tab(SemanticsRole.tab),

  /// The bar that holds the tabs.
  tabBar(SemanticsRole.tabBar),

  /// The content a tab shows.
  tabPanel(SemanticsRole.tabPanel),

  /// A dialog.
  dialog(SemanticsRole.dialog),

  /// A dialog that asks for an answer at once.
  alertDialog(SemanticsRole.alertDialog),

  /// A menu.
  menu(SemanticsRole.menu),

  /// A bar of menus.
  menuBar(SemanticsRole.menuBar),

  /// An item of a menu.
  menuItem(SemanticsRole.menuItem),

  /// An item of a menu that is checked or not.
  menuItemCheckbox(SemanticsRole.menuItemCheckbox),

  /// An item of a menu, one of a group of which one only is picked.
  menuItemRadio(SemanticsRole.menuItemRadio),

  /// A list.
  list(SemanticsRole.list),

  /// An item of a list.
  listItem(SemanticsRole.listItem),

  /// A list the user picks options from.
  listBox(SemanticsRole.list),

  /// An option of a list box.
  option(SemanticsRole.listItem),

  /// A list of articles that grows as the user scrolls.
  feed(SemanticsRole.list),

  /// A table.
  table(SemanticsRole.table),

  /// A row of a table.
  row(SemanticsRole.row),

  /// A cell of a table.
  cell(SemanticsRole.cell),

  /// The header of a column of a table.
  columnHeader(SemanticsRole.columnHeader),

  /// The header of a row of a table, read as a cell until Flutter knows it.
  rowHeader(SemanticsRole.cell),

  /// A grid the user moves through with the arrow keys, read as a table.
  grid(SemanticsRole.table),

  /// A cell of a grid.
  gridCell(SemanticsRole.cell),

  /// A field with a list of choices.
  comboBox(SemanticsRole.comboBox),

  /// A field with buttons that step its value.
  spinButton(SemanticsRole.spinButton),

  /// A group of radios.
  radioGroup(SemanticsRole.radioGroup),

  /// A form.
  form(SemanticsRole.form),

  /// A tooltip.
  tooltip(SemanticsRole.tooltip),

  /// A message about the state of the app, read when it changes.
  status(SemanticsRole.status),

  /// A message that asks for attention at once.
  alert(SemanticsRole.alert),

  /// A list of messages where new ones come at the end, such as a chat, read as a status.
  log(SemanticsRole.status),

  /// A count of time that changes, read as a status.
  timer(SemanticsRole.status),

  /// A bar that shows how far something has gone.
  progressBar(SemanticsRole.progressBar),

  /// A value within a known range, such as the charge of a battery.
  meter(SemanticsRole.progressBar),

  /// A loader with no end known.
  loadingSpinner(SemanticsRole.loadingSpinner),

  /// A handle to drag.
  dragHandle(SemanticsRole.dragHandle),

  /// A key shortcut.
  hotKey(SemanticsRole.hotKey),

  /// The links that move around the app, a landmark a screen reader jumps to.
  navigation(SemanticsRole.navigation),

  /// The main content of the screen, a landmark.
  main(SemanticsRole.main),

  /// Content beside the main one, such as a sidebar, a landmark.
  complementary(SemanticsRole.complementary),

  /// The information at the foot of a page, a landmark.
  contentInfo(SemanticsRole.contentInfo),

  /// A part of the screen important enough to be a landmark; it needs a label.
  region(SemanticsRole.region),

  /// The head of a page, with the name of the app, a landmark on the web.
  banner(SemanticsRole.none),

  /// The part of the screen that searches, a landmark on the web.
  search(SemanticsRole.none),

  /// Widgets that belong together, such as the fields of an address.
  group(SemanticsRole.none),

  /// A bar of buttons.
  toolbar(SemanticsRole.none),

  /// A tree of items that open and close.
  tree(SemanticsRole.none),

  /// An item of a tree.
  treeItem(SemanticsRole.none),

  /// A scroll bar.
  scrollbar(SemanticsRole.none),

  /// A line between two groups.
  separator(SemanticsRole.none),

  /// A remark beside the main content.
  note(SemanticsRole.none),

  /// An illustration with its caption.
  figure(SemanticsRole.none, isImage: true),

  /// A piece of content that stands on its own, such as a post.
  article(SemanticsRole.none),

  /// A paragraph of text.
  paragraph(SemanticsRole.none),

  /// A piece of code.
  code(SemanticsRole.none),

  /// A date or a time.
  time(SemanticsRole.none),

  /// A widget that only decorates: its role is dropped and its content alone is read.
  presentation(SemanticsRole.none);

  /// The role the systems know it by, [SemanticsRole.none] for the roles
  /// they read from a flag or do not know.
  final SemanticsRole semanticsRole;

  /// Whether it is read as a button.
  final bool isButton;

  /// Whether it is read as a link.
  final bool isLink;

  /// Whether it is read as a header.
  final bool isHeader;

  /// Whether it is read as an image.
  final bool isImage;

  /// Whether it is read as a text field.
  final bool isTextField;

  /// Whether it is read as checked or not checked.
  final bool isCheckable;

  /// Whether it is read as one of a group of which one only is picked.
  final bool isInMutuallyExclusiveGroup;

  /// Whether it is read as on or off.
  final bool isToggle;

  /// Whether it is read as a slider.
  final bool isSlider;

  /// Whether it is read as a key of a keyboard.
  final bool isKeyboardKey;

  const FiberSemanticRole(
    this.semanticsRole, {
    this.isButton = false,
    this.isLink = false,
    this.isHeader = false,
    this.isImage = false,
    this.isTextField = false,
    this.isCheckable = false,
    this.isInMutuallyExclusiveGroup = false,
    this.isToggle = false,
    this.isSlider = false,
    this.isKeyboardKey = false,
  });
}
