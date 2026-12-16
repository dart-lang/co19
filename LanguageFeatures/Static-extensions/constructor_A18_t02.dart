// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion With this proposal, it is now supported to declare a constructor
/// in an extension, with the same syntax as in a class and in other type
/// introducing membered declarations.
///
/// The semantic interpretation of constructors declared in extensions follows
/// closely from the informal interpretation given above in which the
/// constructor is viewed as a static method whose type parameters are the type
/// parameters of the extension in which it is declared (including their
/// bounds) and whose return type is the on-type of the extension (which may
/// contain references to said type parameters).
///
/// @description Checks that it is a compile-time error to invoke a non-constant
/// constructor declared in an extension in a constant context. Test constant
/// variable initializers, constant collection literals, default values of
/// formal parameters, metadata and initializer lists of constant constructors.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

class C {
  const C();
  factory C.f() => const C();
}

mixin M {}

class MO with M {
  const MO();
}

mixin class MC {
  const MC();
}

enum E {
  e0;

  factory E.f() => e0;
}

extension type const ET(int _) {}

extension ExtC on C {
  factory f1() => const C();
  factory f2() = C.new;
  factory f3() = C.f;
}

extension ExtM on M {
  factory f1() => const MO();
  factory f2() = MO.new;
}

extension ExtMC on MC {
  factory f1() => const MC();
  factory f2() = MC.new;
}

extension ExtE on E {
  factory f1() => E.e0;
  factory f2() = E.f;
}

extension ExtET on ET {
  factory f1() => const ET(1);
  factory f2(int v) = ET.new;
}

const c1 = C.f1();
//         ^^^^
// [analyzer] unspecified
// [cfe] unspecified

const c2 = C.f2();
//         ^^^^
// [analyzer] unspecified
// [cfe] unspecified

const c3 = C.f3();
//         ^^^^
// [analyzer] unspecified
// [cfe] unspecified

const m1 = M.f1();
//         ^^^^
// [analyzer] unspecified
// [cfe] unspecified

const m2 = M.f2();
//         ^^^^
// [analyzer] unspecified
// [cfe] unspecified

const mc1 = MC.f1();
//          ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

const mc2 = MC.f2();
//          ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

const e1 = E.f1();
//         ^^^^
// [analyzer] unspecified
// [cfe] unspecified

const e2 = E.f2();
//         ^^^^
// [analyzer] unspecified
// [cfe] unspecified

const et1 = ET.f1();
//          ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

const et2 = ET.f2(2);
//          ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

class A {
  final Object o;
  const A(this.o);
  const A.f() : o = C.f2();
//                  ^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

void foo([Object o = C.f2()]) {}
//                   ^^^^
// [analyzer] unspecified
// [cfe] unspecified

void bar({Object o = ExtC.f2()}) {}
//                   ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

@A(E.f2())
// ^^^^
// [analyzer] unspecified
// [cfe] unspecified
class B {}

main() {
  const [C.f2()];
//       ^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const {MC.f2()};
//       ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const {1: ET.f2(2)};
//          ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const <Object>[ExtE.f1()];
//               ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  print(A);
  print(B);
  print(foo);
  print(bar);
}
