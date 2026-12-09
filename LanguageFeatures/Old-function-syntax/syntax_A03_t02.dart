// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Probably the clearest way to show the grammar changes is a diff:
/// ```diff
///  declaringFormalParameterNoMetadata ::=
/// -    declaringFunctionFormalParameter |
///      fieldFormalParameter |
///      declaringSimpleFormalParameter |
///      superFormalParameter
///
/// -declaringFunctionFormalParameter ::=
/// -    'covariant'? ('var' | 'final')? type? identifier formalParameterPart '?'?
/// ```
/// ...
/// - From `declaringFormalParameterNoMetadata`, remove the
///   `declaringFunctionFormalParameter` branch.
/// - Remove the `declaringFunctionFormalParameter` rule.
///
/// @description Checks that it is a compile-time error to declare a
/// function-typed non-declaring formal parameter of a primary constructor using
/// the old syntax.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=remove-old-function-syntax

class C1(int f());
//           ^
// [analyzer] unspecified
// [cfe] unspecified

class C2([void f()?]);
//             ^
// [analyzer] unspecified
// [cfe] unspecified

class C3({required int f(String s)});
//                     ^
// [analyzer] unspecified
// [cfe] unspecified

enum E(void f()) {
//          ^
// [analyzer] unspecified
// [cfe] unspecified
  e0(print);
}

main() {
  print(C1);
  print(C2);
  print(C3);
  print(E);
}
