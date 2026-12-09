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
/// @description Checks that it is a compile-time error to declare a super
/// parameter with a formal parameter part.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=remove-old-function-syntax

class A {
  Function f;
  A(this.f);
  A.named({required this.f});
}

class C1 extends A {
  C1(super.f());
//         ^
// [analyzer] unspecified
// [cfe] unspecified
}

class C2 extends A {
  C2([void super.f()?]) : super(print);
//               ^
// [analyzer] unspecified
// [cfe] unspecified
}

class C3 extends A {
  C3.named({required int super.f(int x)}) : super.named();
//                             ^
// [analyzer] unspecified
// [cfe] unspecified
}

class C4 extends A {
  C4(super.f<T>(T x));
//         ^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(C1);
  print(C2);
  print(C3);
  print(C4);
}
