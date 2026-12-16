// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Assume that `E` denotes an extension declaration `D` which
/// declares a constructor whose uniform base constructor name is `name` (where
/// as per above, `name` may be `new`).
///
/// In that case an invocation of the form `E<TypeArguments>.name(arguments)` or
/// `E.name(arguments)` is a fully resolved invocation of said constructor
/// declaration, and a reference of the form `E<TypeArguments>.name` or
/// `E.name` is a fully resolved tearoff of said constructor declaration.
/// ...
/// Fully resolved invocations and tearoffs of constructors declared in
/// extensions are not expected to be common in actual source code. However,
/// such invocations and tearoffs can be used in order to resolve name clashes
/// when multiple extensions are accessible and two or more of them declare a
/// constructor with the same name, or one declares a constructor named `name`
/// and another declares a static member named `name`.
///
/// @description Checks that if one extension with the on-declaration `C`
/// declares a constructor named `name` and another one declares a static member
/// with the basename `name`, so that `C.name` is a compile-time error, then the
/// constructor can still be invoked using the fully resolved forms
/// `E1.name(arguments)` and `E1<TypeArguments>.name(arguments)`, and the static
/// member can be accessed as `E2.name`. Test static methods, getters, setters
/// and variables.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';

class C<X> {
  final String id;
  C._(this.id);
}

mixin M<X> {
  String get id;
}

class MO<X> with M<X> {
  final String id;
  MO._(this.id);
}

mixin class MC<X> {
  String id = "";
  MC._();
}

enum E<X> {
  e0<Never>._();

  const E._();
}

extension type ET<X>._(String id) {}

String log = "";

extension ExtC1<T> on C<T> {
  factory m(String id) => C<T>._("ExtC1.m($id)");
  factory g(String id) => C<T>._("ExtC1.g($id)");
  factory s(String id) => C<T>._("ExtC1.s($id)");
  factory v(String id) => C<T>._("ExtC1.v($id)");
}

extension ExtC2 on C {
  static String m(String id) => "ExtC2.m($id)";
  static String get g => "ExtC2.g";
  static set s(String id) {
    log = "ExtC2.s($id)";
  }
  static String v = "ExtC2.v";
}

extension ExtM1<T> on M<T> {
  factory m(String id) => MO<T>._("ExtM1.m($id)");
}

extension ExtM2 on M {
  static String m(String id) => "ExtM2.m($id)";
}

extension ExtMC1<T> on MC<T> {
  factory m(String id) => MC<T>._()..id = "ExtMC1.m($id)";
}

extension ExtMC2 on MC {
  static String m(String id) => "ExtMC2.m($id)";
}

extension ExtE1<T> on E<T> {
  factory m() => E.e0;
}

extension ExtE2 on E {
  static String m() => "ExtE2.m()";
}

extension ExtET1<T> on ET<T> {
  factory m(String id) => ET<T>._("ExtET1.m($id)");
}

extension ExtET2 on ET {
  static String m(String id) => "ExtET2.m($id)";
}

main() {
  Expect.equals("ExtC1.m(1)", ExtC1.m("1").id);
  Expect.equals("ExtC1.m(2)", ExtC1<int>.m("2").id);
  Expect.equals("ExtC2.m(3)", ExtC2.m("3"));
  Expect.equals("ExtC1.g(1)", ExtC1.g("1").id);
  Expect.equals("ExtC1.g(2)", ExtC1<int>.g("2").id);
  Expect.equals("ExtC2.g", ExtC2.g);
  Expect.equals("ExtC1.s(1)", ExtC1.s("1").id);
  Expect.equals("ExtC1.s(2)", ExtC1<int>.s("2").id);
  ExtC2.s = "3";
  Expect.equals("ExtC2.s(3)", log);
  Expect.equals("ExtC1.v(1)", ExtC1.v("1").id);
  Expect.equals("ExtC1.v(2)", ExtC1<int>.v("2").id);
  Expect.equals("ExtC2.v", ExtC2.v);
  ExtC2.v = "x";
  Expect.equals("x", ExtC2.v);

  Expect.equals("ExtM1.m(1)", ExtM1.m("1").id);
  Expect.equals("ExtM1.m(2)", ExtM1<int>.m("2").id);
  Expect.equals("ExtM2.m(3)", ExtM2.m("3"));

  Expect.equals("ExtMC1.m(1)", ExtMC1.m("1").id);
  Expect.equals("ExtMC1.m(2)", ExtMC1<int>.m("2").id);
  Expect.equals("ExtMC2.m(3)", ExtMC2.m("3"));

  Expect.equals(E.e0, ExtE1.m());
  Expect.equals(E.e0, ExtE1<int>.m());
  Expect.equals("ExtE2.m()", ExtE2.m());

  Expect.equals("ExtET1.m(1)", ExtET1.m("1").id);
  Expect.equals("ExtET1.m(2)", ExtET1<int>.m("2").id);
  Expect.equals("ExtET2.m(3)", ExtET2.m("3"));
}
