// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A symbol literal denotes a name that would be either a valid
/// declaration name, a valid library name, or `void`.
///
/// <symbolLiteral> ::=
///   '#' (<identifier> ('.' <identifier>)* | <operator> | 'void')
///
/// <operator> ::= '~' | <binaryOperator> | '[]' | '[]='
///
/// <binaryOperator> ::= <multiplicativeOperator> | <additiveOperator>
///   | <shiftOperator> | <relationalOperator> | '==' | <bitwiseOperator>
///
/// @description Checks that it is a compile-time error if a symbol literal
/// contains a token which is not derived from <operator>, for example, `!=`,
/// `!`, `&&`, `||`, `??`, an assignment operator, `++`, `--`, `?.`, `..`, or
/// the name `unary-` of the unary minus operator.
/// @author sgrekhov22@gmail.com

main() {
  var v1 = #!=;
//          ^^
// [analyzer] unspecified
// [cfe] unspecified
//            ^
// [analyzer] unspecified
// [cfe] unspecified

  var v2 = #!;
//          ^
// [analyzer] unspecified
// [cfe] unspecified

  var v3 = #&&;
//         ^
// [analyzer] unspecified
//          ^^
// [analyzer] unspecified
// [cfe] unspecified
//            ^
// [analyzer] unspecified
// [cfe] unspecified

  var v4 = #||;
//         ^
// [analyzer] unspecified
//          ^^
// [analyzer] unspecified
// [cfe] unspecified
//            ^
// [analyzer] unspecified
// [cfe] unspecified

  var v5 = #??;
//          ^^
// [analyzer] unspecified
// [cfe] unspecified
//            ^
// [analyzer] unspecified
// [cfe] unspecified

  var v6 = #=;
//         ^
// [analyzer] unspecified
//          ^
// [analyzer] unspecified
// [cfe] unspecified
//           ^
// [analyzer] unspecified
// [cfe] unspecified

  var v7 = #+=;
//         ^
// [analyzer] unspecified
//          ^^
// [analyzer] unspecified
// [cfe] unspecified
//            ^
// [analyzer] unspecified
// [cfe] unspecified

  var v8 = #++;
//          ^^
// [analyzer] unspecified
// [cfe] unspecified

  var v9 = #--;
//          ^^
// [analyzer] unspecified
// [cfe] unspecified

  var v10 = #?.;
//           ^^
// [analyzer] unspecified
// [cfe] unspecified
//             ^
// [analyzer] unspecified
// [cfe] unspecified

  var v11 = #..;
//           ^^
// [analyzer] unspecified
// [cfe] unspecified
//             ^
// [analyzer] unspecified
// [cfe] unspecified

  var v12 = #unary-;
//                ^
// [analyzer] unspecified
// [cfe] unspecified
//                 ^
// [analyzer] unspecified
// [cfe] unspecified

}
