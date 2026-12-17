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
/// declare constructors with the same name, so that `C.name(arguments)` is a
/// compile-time error, then the constructors can still be invoked using the
/// fully resolved forms `E.name(arguments)` and
/// `E<TypeArguments>.name(arguments)`.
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
  Expect.equals("ExtC1.named(1)", ExtC1.named("1").id);
  Expect.equals("ExtC1.named(2)", ExtC1<int>.named("2").id);
  Expect.equals("ExtC2.named(3)", ExtC2.named("3").id);
  Expect.equals("ExtC1(4)", ExtC1.new("4").id);
  Expect.equals("ExtC1(5)", ExtC1<int>.new("5").id);
  Expect.equals("ExtC2(6)", ExtC2.new("6").id);

  Expect.equals("ExtM1.named(1)", ExtM1.named("1").id);
  Expect.equals("ExtM1.named(2)", ExtM1<int>.named("2").id);
  Expect.equals("ExtM2.named(3)", ExtM2.named("3").id);
  Expect.equals("ExtM1(4)", ExtM1.new("4").id);
  Expect.equals("ExtM1(5)", ExtM1<int>.new("5").id);
  Expect.equals("ExtM2(6)", ExtM2.new("6").id);

  Expect.equals("ExtMC1.named(1)", ExtMC1.named("1").id);
  Expect.equals("ExtMC1.named(2)", ExtMC1<int>.named("2").id);
  Expect.equals("ExtMC2.named(3)", ExtMC2.named("3").id);
  Expect.equals("ExtMC1(4)", ExtMC1.new("4").id);
  Expect.equals("ExtMC1(5)", ExtMC1<int>.new("5").id);
  Expect.equals("ExtMC2(6)", ExtMC2.new("6").id);

  Expect.equals(E.e0, ExtE1.named());
  Expect.equals(E.e0, ExtE1<int>.named());
  Expect.equals(E.e2, ExtE2.named());
  Expect.equals(E.e1, ExtE1.new());
  Expect.equals(E.e1, ExtE1<int>.new());
  Expect.equals(E.e3, ExtE2.new());

  Expect.equals("ExtET1.named(1)", ExtET1.named("1").id);
  Expect.equals("ExtET1.named(2)", ExtET1<int>.named("2").id);
  Expect.equals("ExtET2.named(3)", ExtET2.named("3").id);
  Expect.equals("ExtET1(4)", ExtET1.new("4").id);
  Expect.equals("ExtET1(5)", ExtET1<int>.new("5").id);
  Expect.equals("ExtET2(6)", ExtET2.new("6").id);
}
