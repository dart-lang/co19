// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion In the case where `D` does not declare any static members whose
/// basename is the basename of `m`, and `D` does not declare any constructors
/// named `C.m2` where `m2` is the basename of `m`, let `M` be the set
/// containing each accessible extension whose on-declaration is `D`, and whose
/// static members include one with the name `m`, or which declares a
/// constructor named `C.m`.
///
/// Otherwise (when `D` does not declare such a constructor), an error occurs if
/// `M` is empty, or `M` contains more than one member.
///
/// In other words, no attempt is made to disambiguate static member
/// invocations based on their signature or the on-type of the enclosing
/// extension declaration.
///
/// @description Checks that it is a compile-time error to invoke `m` if `M`
/// contains more than one member, even if the on-types of the extensions are
/// different instantiations of the on-declaration (including an on-type denoted
/// by a type alias) and the static members have different signatures.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

class C<T> {}

mixin M<T> {}

extension type ET<T>(int _) {}

enum E<T> { e0<Never>() }

typedef CAlias = C<String>;

extension ExtC1 on C<int> {
  static int foo() => 1;
  static int get bar => 1;
  static int baz = 1;
  static void set qux(int _) {}
}

extension ExtC2 on C<String> {
  static int foo(int x) => x;
  static String get bar => "2";
}

extension ExtC3 on CAlias {
  static String baz = "3";
  static void set qux(String _) {}
}

extension ExtC4<T> on C<T> {
  static int quux() => 4;
}

extension ExtC5 on C<num> {
  static int quux() => 5;
}

extension ExtM1 on M<int> {
  static int foo() => 1;
  static int get bar => 1;
  static int baz = 1;
  static void set qux(int _) {}
}

extension ExtM2<T extends num> on M<T> {
  static int foo() => 2;
  static String get bar => "2";
  static String baz = "2";
  static void set qux(String _) {}
}

extension ExtET1 on ET<int> {
  static int foo() => 1;
  static int get bar => 1;
  static int baz = 1;
  static void set qux(int _) {}
}

extension ExtET2 on ET<String> {
  static String foo(String s) => s;
  static String get bar => "2";
  static String baz = "2";
  static void set qux(String _) {}
}

extension ExtE1 on E<int> {
  static int foo() => 1;
  static int get bar => 1;
  static int baz = 1;
  static void set qux(int _) {}
}

extension ExtE2<T> on E<T> {
  static int foo() => 2;
  static String get bar => "2";
  static String baz = "2";
  static void set qux(String _) {}
}

main() {
  C.foo();
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  C.bar;
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  C.baz;
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  C.qux = 1;
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  C.quux();
//  ^^^^
// [analyzer] unspecified
// [cfe] unspecified

  M.foo();
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M.bar;
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M.baz;
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M.qux = 1;
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET.foo();
//   ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET.bar;
//   ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET.baz;
//   ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET.qux = 1;
//   ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E.foo();
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E.bar;
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E.baz;
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E.qux = 1;
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified
}
