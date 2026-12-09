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
/// function-typed formal parameter of a method, setter, operator or constructor
/// of a class using the old syntax.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=remove-old-function-syntax

class C {
  C(int g());
//      ^
// [analyzer] unspecified
// [cfe] unspecified

  C.named([void g()?]);
//              ^
// [analyzer] unspecified
// [cfe] unspecified

  factory C.f({required int g()}) => C.named();
//                          ^
// [analyzer] unspecified
// [cfe] unspecified

  void m1(covariant int g()) {}
//                      ^
// [analyzer] unspecified
// [cfe] unspecified

  static void m2(T g<T>(T x)) {}
//                 ^
// [analyzer] unspecified
// [cfe] unspecified

  set s(void g()) {}
//           ^
// [analyzer] unspecified
// [cfe] unspecified

  int operator +(int g()) => 0;
//                   ^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(C);
}
