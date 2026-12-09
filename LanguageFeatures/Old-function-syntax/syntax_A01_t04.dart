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
/// function-typed formal parameter of a member of a mixin, enum, extension or
/// extension type using the old syntax.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=remove-old-function-syntax

mixin M {
  void m(int g()) {}
//           ^
// [analyzer] unspecified
// [cfe] unspecified
}

enum E {
  e0;
  const E();
  const E.named([void g()?]);
//                    ^
// [analyzer] unspecified
// [cfe] unspecified
  void m({required int g()}) {}
//                     ^
// [analyzer] unspecified
// [cfe] unspecified
}

extension Ext on int {
  void m(int g(String s)) {}
//           ^
// [analyzer] unspecified
// [cfe] unspecified
}

extension type ET(int id) {
  ET.named(this.id, void g());
//                       ^
// [analyzer] unspecified
// [cfe] unspecified
  void m([g()?]) {}
//        ^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(M);
  print(E);
  print(ET);
}
