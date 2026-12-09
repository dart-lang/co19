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
/// function-typed formal parameter of an abstract or external member using the
/// old syntax.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=remove-old-function-syntax

abstract class C {
  void m1(int g());
//            ^
// [analyzer] unspecified
// [cfe] unspecified

  external void m2([void g()?]);
//                       ^
// [analyzer] unspecified
// [cfe] unspecified

  set s(covariant int g());
//                    ^
// [analyzer] unspecified
// [cfe] unspecified
}

external void f({int g()?});
//                   ^
// [analyzer] unspecified
// [cfe] unspecified

main() {
  print(C);
  print(f);
}
