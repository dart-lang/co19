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
/// declares a constructor named `name` and another one declares a static method
/// named `name`, so that `C.name` is a compile-time error, then the constructor
/// can still be torn off using the fully resolved forms `E1.name` and
/// `E1<TypeArguments>.name`, and the static method can be torn off as
/// `E2.name`.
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
  var fc1 = ExtC1.m;
  Expect.equals("ExtC1.m(1)", fc1("1").id);
  var fc2 = ExtC1<int>.m;
  Expect.equals("ExtC1.m(2)", fc2("2").id);
  var fc3 = ExtC2.m;
  Expect.equals("ExtC2.m(3)", fc3("3"));
  var fc4 = ExtC1.g;
  Expect.equals("ExtC1.g(4)", fc4("4").id);
  var fc5 = ExtC1<int>.s;
  Expect.equals("ExtC1.s(5)", fc5("5").id);
  var fc6 = ExtC1.v;
  Expect.equals("ExtC1.v(6)", fc6("6").id);

  var fm1 = ExtM1.m;
  Expect.equals("ExtM1.m(1)", fm1("1").id);
  var fm2 = ExtM1<int>.m;
  Expect.equals("ExtM1.m(2)", fm2("2").id);
  var fm3 = ExtM2.m;
  Expect.equals("ExtM2.m(3)", fm3("3"));

  var fmc1 = ExtMC1.m;
  Expect.equals("ExtMC1.m(1)", fmc1("1").id);
  var fmc2 = ExtMC1<int>.m;
  Expect.equals("ExtMC1.m(2)", fmc2("2").id);
  var fmc3 = ExtMC2.m;
  Expect.equals("ExtMC2.m(3)", fmc3("3"));

  var fe1 = ExtE1.m;
  Expect.equals(E.e0, fe1());
  var fe2 = ExtE1<int>.m;
  Expect.equals(E.e0, fe2());
  var fe3 = ExtE2.m;
  Expect.equals("ExtE2.m()", fe3());

  var fet1 = ExtET1.m;
  Expect.equals("ExtET1.m(1)", fet1("1").id);
  var fet2 = ExtET1<int>.m;
  Expect.equals("ExtET1.m(2)", fet2("2").id);
  var fet3 = ExtET2.m;
  Expect.equals("ExtET2.m(3)", fet3("3"));
}
