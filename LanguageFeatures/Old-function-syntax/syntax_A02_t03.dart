// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Probably the clearest way to show the grammar changes is a diff:
/// ```diff
///  fieldFormalParameter ::=
/// -    type? 'this' '.' identifier (formalParameterPart '?'?)?
/// +    type? 'this' '.' identifier
///
///  superFormalParameter ::=
/// -    type? 'super' '.' identifier (formalParameterPart '?'?)?
/// +    type? 'super' '.' identifier
/// ```
/// ...
/// - From `fieldFormalParameter` and `superFormalParameter`, remove the trailing
///   `(formalParameterPart '?'?)?`.
///
/// @description Checks that it is a compile-time error to declare an
/// initializing formal or a super parameter with a formal parameter part in a
/// primary constructor.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=remove-old-function-syntax

class A {
  Function f;
  A(this.f);
}

class C1(super.f()) extends A;
//             ^
// [analyzer] unspecified
// [cfe] unspecified

class C2(void super.f(int x)?) extends A;
//                  ^
// [analyzer] unspecified
// [cfe] unspecified

class C3([void this.f()?]) {
//                  ^
// [analyzer] unspecified
// [cfe] unspecified
  Function? f;
}

main() {
  print(C1);
  print(C2);
  print(C3);
}
