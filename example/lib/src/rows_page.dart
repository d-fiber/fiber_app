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

import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app_example/src/rows_router.dart';
import 'package:flutter/widgets.dart';

/// A long list, to feel how the system scrolls, whose rows open a page.
final class RowsPage extends StatelessWidget {
  /// The router that opens the page of a row.
  final RowsRouter router;

  /// The list of the example.
  const RowsPage(this.router, {super.key});

  @override
  Widget build(BuildContext context) {
    final platform = FiberPlatformScope.of(context);
    return SafeArea(
      child: ListView.builder(
        itemCount: 60,
        itemBuilder: (context, row) => GestureDetector(
          onTap: () => router.open(row),
          child: Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: AlignmentDirectional.centerStart,
            child: Row(
              children: <Widget>[
                Hero(
                  tag: row,
                  child: Container(
                    width: 24,
                    height: 24,
                    color: const Color(0xFF3F51B5),
                  ),
                ),
                const SizedBox(width: 16),
                Text(row == 0 ? 'Behaves like ${platform.name}' : 'Row $row'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
