// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Probably the clearest way to show the grammar changes is a diff:
/// ```diff
///  // Function typedefs:
///  typeAlias ::=
/// -    'typedef' typeWithParameters '=' type ';' |
/// -    'typedef' functionTypeAlias
/// -
/// -functionTypeAlias ::= functionPrefix formalParameterPart ';'
/// +    'typedef' typeWithParameters '=' type ';'
/// -
/// -functionPrefix ::= type identifier | identifier
/// ```
/// ...
/// - From `typeAlias`, remove the `'typedef' functionTypeAlias` branch.
/// - Remove the `functionTypeAlias` rule.
/// - Remove the `functionPrefix` rule, which was only used by
///   `functionTypeAlias`.
///
/// @description Checks that it is a compile-time error to declare a type alias
/// using the old function type alias syntax.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=remove-old-function-syntax

typedef int F1(String s);
//          ^^
// [analyzer] unspecified
// [cfe] unspecified

typedef F2();
//      ^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void F3([int x]);
//           ^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void F4({required int x});
//           ^^
// [analyzer] unspecified
// [cfe] unspecified

typedef T F5<T>(T x);
//        ^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void F6(int g());
//           ^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F7(String);
//          ^^
// [analyzer] unspecified
// [cfe] unspecified

main() {
  print(F1);
  print(F2);
  print(F3);
  print(F4);
  print(F5);
  print(F6);
  print(F7);
}
