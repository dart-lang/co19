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
/// function-typed formal parameter of a top-level function using the old
/// syntax.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=remove-old-function-syntax

f1(int g()) {}
//     ^
// [analyzer] unspecified
// [cfe] unspecified

f2(g(int x)) {}
// ^
// [analyzer] unspecified
// [cfe] unspecified

f3([void g()?]) {}
//       ^
// [analyzer] unspecified
// [cfe] unspecified

f4({String g(String s)?}) {}
//         ^
// [analyzer] unspecified
// [cfe] unspecified

f5({required int g()}) {}
//               ^
// [analyzer] unspecified
// [cfe] unspecified

f6(T g<T>(T x)) {}
//   ^
// [analyzer] unspecified
// [cfe] unspecified

f7(@Object() void g()) {}
//                ^
// [analyzer] unspecified
// [cfe] unspecified

main() {
  print(f1);
  print(f2);
  print(f3);
  print(f4);
  print(f5);
  print(f6);
  print(f7);
}
