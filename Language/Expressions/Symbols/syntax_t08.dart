// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A symbol literal denotes a name that would be either a valid
/// declaration name, a valid library name, or `void`.
///
/// <symbolLiteral> ::=
///   '#' (<identifier> ('.' <identifier>)* | <operator> | 'void')
///
/// @description Checks that it is a compile-time error if a symbol literal is
/// not derived from <symbolLiteral>. Test a missing name, a number, a string, a
/// leading or a trailing dot, and a qualified operator.
/// @author sgrekhov22@gmail.com

main() {
  var v1 = #;
//          ^
// [analyzer] unspecified
// [cfe] unspecified

  var v2 = #1;
//         ^
// [analyzer] unspecified
// [cfe] unspecified
//          ^
// [analyzer] unspecified
// [cfe] unspecified

  var v3 = #"foo";
//         ^
// [analyzer] unspecified
// [cfe] unspecified
//          ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v4 = #foo.;
//              ^
// [analyzer] unspecified
// [cfe] unspecified

  var v5 = #.foo;
//          ^
// [analyzer] unspecified
// [cfe] unspecified

  var v6 = #foo.+;
//              ^
// [analyzer] unspecified
// [cfe] unspecified
//               ^
// [analyzer] unspecified
// [cfe] unspecified

  var v7 = #foo.[];
//              ^^
// [analyzer] unspecified
// [cfe] unspecified
//               ^
// [analyzer] unspecified
// [cfe] unspecified
}
