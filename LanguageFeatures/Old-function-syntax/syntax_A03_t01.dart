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
/// function-typed declaring formal parameter of a primary constructor using
/// the old syntax.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=remove-old-function-syntax

class C1(var int f());
//               ^
// [analyzer] unspecified
// [cfe] unspecified

class C2(final void f(int x));
//                  ^
// [analyzer] unspecified
// [cfe] unspecified

class C3([var void f()?]);
//                 ^
// [analyzer] unspecified
// [cfe] unspecified

class C4({required final int f(String s)});
//                           ^
// [analyzer] unspecified
// [cfe] unspecified

class C5(covariant var int f());
//                         ^
// [analyzer] unspecified
// [cfe] unspecified

extension type ET(int f());
//                    ^
// [analyzer] unspecified
// [cfe] unspecified

enum E(final void f()) {
//                ^
// [analyzer] unspecified
// [cfe] unspecified
  e0(print);
}

main() {
  print(C1);
  print(C2);
  print(C3);
  print(C4);
  print(C5);
  print(ET);
  print(E);
}
