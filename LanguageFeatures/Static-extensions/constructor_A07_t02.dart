// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion If an extension declaration declares a factory constructor, then
/// the downwards context for the purposes of inference of the body of the
/// constructor (or for inferring the type arguments to the redirectee in the
/// case of a redirecting factory constructor) is the un-instantiated on-type of
/// the extension.
/// ...
/// It is a compile-time error if a redirecting factory constructor declared in
/// an extension has a redirection target which is not a subtype of the
/// un-instantiated on-type of the extension (after inference has been performed).
///
/// @description Checks that it is a compile-time error if a redirecting factory
/// constructor declared in an extension redirects to a constructor declared in
/// another extension, and the on-type of that extension (after inference has
/// been performed) is not a subtype of the un-instantiated on-type of the
/// redirecting constructor's extension.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

class A {}

class C<X> extends A {}

extension ExtA on A {
  factory a() => C<int>();
}

extension ExtC2<T> on C<T> {
  factory ext() => C<T>();
}

extension ExtCL<T> on C<List<T>> {
  factory l() => C<List<T>>();
}

extension ExtCN on C<num> {
  factory n() => C<num>();
}

extension ExtC<T> on C<T> {
  factory f1() = A.a;
//               ^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f2() = C<int>.ext;
//               ^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f3() = ExtC2<String>.ext;
//               ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f4() = ExtCL.l;
//               ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f5() = C<List<int>>.l;
//               ^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f6() = C.n;
//               ^^^
// [analyzer] unspecified
// [cfe] unspecified
}

mixin M<X> {}

class MO<X> with M<X> {}

extension ExtM2<T> on M<T> {
  factory ext() => MO<T>();
}

extension ExtML<T> on M<List<T>> {
  factory l() => MO<List<T>>();
}

extension ExtMN on M<num> {
  factory n() => MO<num>();
}

extension ExtM<T> on M<T> {
  factory f2() = M<int>.ext;
//               ^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f3() = ExtM2<String>.ext;
//               ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f4() = ExtML.l;
//               ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f5() = M<List<int>>.l;
//               ^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f6() = M.n;
//               ^^^
// [analyzer] unspecified
// [cfe] unspecified
}

mixin class MC<X> {}

extension ExtMC2<T> on MC<T> {
  factory ext() => MC<T>();
}

extension ExtMCL<T> on MC<List<T>> {
  factory l() => MC<List<T>>();
}

extension ExtMCN on MC<num> {
  factory n() => MC<num>();
}

extension ExtMC<T> on MC<T> {
  factory f2() = MC<int>.ext;
//               ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f3() = ExtMC2<String>.ext;
//               ^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f4() = ExtMCL.l;
//               ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f5() = MC<List<int>>.l;
//               ^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f6() = MC.n;
//               ^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

enum E<X> {
  e0<Never>();
}

extension ExtE2<T> on E<T> {
  factory ext() => E.e0;
}

extension ExtEL<T> on E<List<T>> {
  factory l() => E.e0;
}

extension ExtEN on E<num> {
  factory n() => E.e0;
}

extension ExtE<T> on E<T> {
  factory f2() = E<int>.ext;
//               ^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f3() = ExtE2<String>.ext;
//               ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f4() = ExtEL.l;
//               ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f5() = E<List<int>>.l;
//               ^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f6() = E.n;
//               ^^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension type ET<X>(int _) {}

extension ExtET2<T> on ET<T> {
  factory ext(int v) => ET<T>(v);
}

extension ExtETL<T> on ET<List<T>> {
  factory l(int v) => ET<List<T>>(v);
}

extension ExtETN on ET<num> {
  factory n(int v) => ET<num>(v);
}

extension ExtET<T> on ET<T> {
  factory f2(int v) = ET<int>.ext;
//                    ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f3(int v) = ExtET2<String>.ext;
//                    ^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f4(int v) = ExtETL.l;
//                    ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f5(int v) = ET<List<int>>.l;
//                    ^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f6(int v) = ET.n;
//                    ^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(C);
  print(M);
  print(MC);
  print(E);
  print(ET);
}
