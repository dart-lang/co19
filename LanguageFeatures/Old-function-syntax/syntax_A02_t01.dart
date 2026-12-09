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
/// initializing formal parameter with a formal parameter part.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=remove-old-function-syntax

class C {
  Function f;
  C(this.f());
//       ^
// [analyzer] unspecified
// [cfe] unspecified

  C.c1([void this.f()?]) : f = print;
//                ^
// [analyzer] unspecified
// [cfe] unspecified

  C.c2({required int this.f(int x)});
//                        ^
// [analyzer] unspecified
// [cfe] unspecified

  C.c3(this.f<T>(T x));
//          ^
// [analyzer] unspecified
// [cfe] unspecified
}

enum E {
  e0(print);
  final Function f;
  const E(this.f(int x));
//             ^
// [analyzer] unspecified
// [cfe] unspecified
}

extension type ET(Function f) {
  ET.named(void this.f());
//                   ^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(C);
  print(E);
  print(ET);
}
