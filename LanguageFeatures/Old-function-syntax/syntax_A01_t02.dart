// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Probably the clearest way to show the grammar changes is a diff:
/// ```diff
///  // Function-typed parameters:
///  normalFormalParameterNoMetadata ::=
/// -    functionFormalParameter |
///      fieldFormalParameter |
///      simpleFormalParameter |
///      superFormalParameter
///
/// -functionFormalParameter ::=
/// -    'covariant'? type? identifier formalParameterPart '?'?
/// ```
/// ...
/// - From `normalFormalParameterNoMetadata`, remove the `functionFormalParameter`
///   branch.
/// - Remove the `functionFormalParameter` rule.
///
/// @description Checks that it is a compile-time error to declare a
/// function-typed formal parameter of a local function or a function literal
/// using the old syntax.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=remove-old-function-syntax

main() {
  void f1(int g()) {}
//            ^
// [analyzer] unspecified
// [cfe] unspecified

  void f2([void g()?]) {}
//              ^
// [analyzer] unspecified
// [cfe] unspecified

  void f3({required String g(int x)}) {}
//                         ^
// [analyzer] unspecified
// [cfe] unspecified

  var f4 = (int g()) {};
//              ^
// [analyzer] unspecified
// [cfe] unspecified

  var f5 = ([g()?]) {};
//           ^
// [analyzer] unspecified
// [cfe] unspecified

  var f6 = ({int g(int x)?}) {};
//               ^
// [analyzer] unspecified
// [cfe] unspecified

  print(f1);
  print(f2);
  print(f3);
  print(f4);
  print(f5);
  print(f6);
}
