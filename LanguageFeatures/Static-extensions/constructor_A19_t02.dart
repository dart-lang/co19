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
/// @description Checks that if two extensions with the same on-declaration `C`
/// declare constructors with the same name, so that `C.name` is a compile-time
/// error, then the constructors can still be torn off using the fully resolved
/// forms `E.name` and `E<TypeArguments>.name`.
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
  e0<Never>._(),
  e1<Never>._(),
  e2<Never>._(),
  e3<Never>._();

  const E._();
}

extension type ET<X>._(String id) {}

extension ExtC1<T> on C<T> {
  factory named(String id) => C<T>._("ExtC1.named($id)");
  factory(String id) => C<T>._("ExtC1($id)");
}

extension ExtC2 on C<int> {
  factory named(String id) => C<int>._("ExtC2.named($id)");
  factory(String id) => C<int>._("ExtC2($id)");
}

extension ExtM1<T> on M<T> {
  factory named(String id) => MO<T>._("ExtM1.named($id)");
  factory(String id) => MO<T>._("ExtM1($id)");
}

extension ExtM2 on M<int> {
  factory named(String id) => MO<int>._("ExtM2.named($id)");
  factory(String id) => MO<int>._("ExtM2($id)");
}

extension ExtMC1<T> on MC<T> {
  factory named(String id) => MC<T>._()..id = "ExtMC1.named($id)";
  factory(String id) => MC<T>._()..id = "ExtMC1($id)";
}

extension ExtMC2 on MC<int> {
  factory named(String id) => MC<int>._()..id = "ExtMC2.named($id)";
  factory(String id) => MC<int>._()..id = "ExtMC2($id)";
}

extension ExtE1<T> on E<T> {
  factory named() => E.e0;
  factory() => E.e1;
}

extension ExtE2 on E<int> {
  factory named() => E.e2;
  factory() => E.e3;
}

extension ExtET1<T> on ET<T> {
  factory named(String id) => ET<T>._("ExtET1.named($id)");
  factory(String id) => ET<T>._("ExtET1($id)");
}

extension ExtET2 on ET<int> {
  factory named(String id) => ET<int>._("ExtET2.named($id)");
  factory(String id) => ET<int>._("ExtET2($id)");
}

main() {
  var fc1 = ExtC1.named;
  Expect.equals("ExtC1.named(1)", fc1("1").id);
  var fc2 = ExtC1<int>.named;
  Expect.equals("ExtC1.named(2)", fc2("2").id);
  var fc3 = ExtC2.named;
  Expect.equals("ExtC2.named(3)", fc3("3").id);
  var fc4 = ExtC1.new;
  Expect.equals("ExtC1(4)", fc4("4").id);
  var fc5 = ExtC1<int>.new;
  Expect.equals("ExtC1(5)", fc5("5").id);
  var fc6 = ExtC2.new;
  Expect.equals("ExtC2(6)", fc6("6").id);

  var fm1 = ExtM1.named;
  Expect.equals("ExtM1.named(1)", fm1("1").id);
  var fm2 = ExtM1<int>.named;
  Expect.equals("ExtM1.named(2)", fm2("2").id);
  var fm3 = ExtM2.named;
  Expect.equals("ExtM2.named(3)", fm3("3").id);
  var fm4 = ExtM1.new;
  Expect.equals("ExtM1(4)", fm4("4").id);
  var fm5 = ExtM1<int>.new;
  Expect.equals("ExtM1(5)", fm5("5").id);
  var fm6 = ExtM2.new;
  Expect.equals("ExtM2(6)", fm6("6").id);

  var fmc1 = ExtMC1.named;
  Expect.equals("ExtMC1.named(1)", fmc1("1").id);
  var fmc2 = ExtMC1<int>.named;
  Expect.equals("ExtMC1.named(2)", fmc2("2").id);
  var fmc3 = ExtMC2.named;
  Expect.equals("ExtMC2.named(3)", fmc3("3").id);
  var fmc4 = ExtMC1.new;
  Expect.equals("ExtMC1(4)", fmc4("4").id);
  var fmc5 = ExtMC1<int>.new;
  Expect.equals("ExtMC1(5)", fmc5("5").id);
  var fmc6 = ExtMC2.new;
  Expect.equals("ExtMC2(6)", fmc6("6").id);

  var fe1 = ExtE1.named;
  Expect.equals(E.e0, fe1());
  var fe2 = ExtE1<int>.named;
  Expect.equals(E.e0, fe2());
  var fe3 = ExtE2.named;
  Expect.equals(E.e2, fe3());
  var fe4 = ExtE1.new;
  Expect.equals(E.e1, fe4());
  var fe5 = ExtE1<int>.new;
  Expect.equals(E.e1, fe5());
  var fe6 = ExtE2.new;
  Expect.equals(E.e3, fe6());

  var fet1 = ExtET1.named;
  Expect.equals("ExtET1.named(1)", fet1("1").id);
  var fet2 = ExtET1<int>.named;
  Expect.equals("ExtET1.named(2)", fet2("2").id);
  var fet3 = ExtET2.named;
  Expect.equals("ExtET2.named(3)", fet3("3").id);
  var fet4 = ExtET1.new;
  Expect.equals("ExtET1(4)", fet4("4").id);
  var fet5 = ExtET1<int>.new;
  Expect.equals("ExtET1(5)", fet5("5").id);
  var fet6 = ExtET2.new;
  Expect.equals("ExtET2(6)", fet6("6").id);
}
