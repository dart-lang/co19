// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Let `M` be the set of accessible extensions with on-declaration
/// `D` that declare a constructor with uniform base constructor name `name` or
/// a static member with basename `name`.
/// ...
/// Otherwise, `M` only includes extensions containing constructors with the
/// requested name. A compile-time error occurs if `M` is empty, or `M` contains
/// two or more elements. Otherwise, the invocation or reference denotes an
/// invocation of or reference to the constructor with uniform base constructor
/// name `name` which is declared by the extension declaration that `M`
/// contains.
///
/// @description Checks that if `M` contains exactly one extension, then
/// instance creation expressions with the keyword `new`, that is
/// `new C.name(arguments)`, `new C<TypeArguments>.name(arguments)`,
/// `new C(arguments)`, `new C<TypeArguments>(arguments)`,
/// `new C.new(arguments)` and `new C<TypeArguments>.new(arguments)`, invoke the
/// constructor declared by that extension.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';
import '../../Utils/static_type_helper.dart';

class C<X> {
  final String id;
  C._(this.id);
  Type get t => X;
}

mixin M<X> {
  String get id;
  Type get t => X;
}

class MO<X> with M<X> {
  final String id;
  MO._(this.id);
}

mixin class MC<X> {
  String id = "";
  MC._();
  Type get t => X;
}

enum E<X> {
  e0<int>._(),
  e1<String>._();

  const E._();
  // `Type get t => X;` is not declared here because the factory constructors
  // of `ExtE` can only return one of the existing enum values. Type arguments
  // of the enum values are determined at compile time and do not depend on the
  // type arguments of the constructor invocation. So, there's nothing to check
  // at run time.
}

extension type ET<X>._(String id) {
  Type get t => X;
}

extension ExtC<T> on C<T> {
  factory named(String id) => C<T>._("ExtC.named($id)");
  factory(String id) => C<T>._("ExtC($id)");
}

extension ExtM<T> on M<T> {
  factory named(String id) => MO<T>._("ExtM.named($id)");
  factory(String id) => MO<T>._("ExtM($id)");
}

extension ExtMC<T> on MC<T> {
  factory named(String id) => MC<T>._()..id = "ExtMC.named($id)";
  factory(String id) => MC<T>._()..id = "ExtMC($id)";
}

extension ExtE<T> on E<T> {
  factory named() => E.e0 as E<T>;
  factory() => E.e1 as E<T>;
}

extension ExtET<T> on ET<T> {
  factory named(String id) => ET<T>._("ExtET.named($id)");
  factory(String id) => ET<T>._("ExtET($id)");
}

main() {
  var c1 = new C.named("1");
  c1.expectStaticType<Exactly<C<dynamic>>>();
  Expect.equals("ExtC.named(1)", c1.id);
  Expect.equals(dynamic, c1.t);
  var c2 = new C<int>.named("2");
  c2.expectStaticType<Exactly<C<int>>>();
  Expect.equals("ExtC.named(2)", c2.id);
  Expect.equals(int, c2.t);
  C<String> c3 = new C("3");
  Expect.equals("ExtC(3)", c3.id);
  Expect.equals(String, c3.t);
  var c4 = new C<int>("4");
  c4.expectStaticType<Exactly<C<int>>>();
  Expect.equals("ExtC(4)", c4.id);
  Expect.equals(int, c4.t);
  C<String> c5 = new C.new("5");
  Expect.equals("ExtC(5)", c5.id);
  Expect.equals(String, c5.t);
  var c6 = new C<int>.new("6");
  c6.expectStaticType<Exactly<C<int>>>();
  Expect.equals("ExtC(6)", c6.id);
  Expect.equals(int, c6.t);

  var m1 = new M.named("1");
  m1.expectStaticType<Exactly<M<dynamic>>>();
  Expect.equals("ExtM.named(1)", m1.id);
  Expect.equals(dynamic, m1.t);
  var m2 = new M<int>.named("2");
  m2.expectStaticType<Exactly<M<int>>>();
  Expect.equals("ExtM.named(2)", m2.id);
  Expect.equals(int, m2.t);
  M<String> m3 = new M("3");
  Expect.equals("ExtM(3)", m3.id);
  Expect.equals(String, m3.t);
  var m4 = new M<int>("4");
  m4.expectStaticType<Exactly<M<int>>>();
  Expect.equals("ExtM(4)", m4.id);
  Expect.equals(int, m4.t);
  M<String> m5 = new M.new("5");
  Expect.equals("ExtM(5)", m5.id);
  Expect.equals(String, m5.t);
  var m6 = new M<int>.new("6");
  m6.expectStaticType<Exactly<M<int>>>();
  Expect.equals("ExtM(6)", m6.id);
  Expect.equals(int, m6.t);

  var mc1 = new MC.named("1");
  mc1.expectStaticType<Exactly<MC<dynamic>>>();
  Expect.equals("ExtMC.named(1)", mc1.id);
  Expect.equals(dynamic, mc1.t);
  var mc2 = new MC<int>.named("2");
  mc2.expectStaticType<Exactly<MC<int>>>();
  Expect.equals("ExtMC.named(2)", mc2.id);
  Expect.equals(int, mc2.t);
  MC<String> mc3 = new MC("3");
  Expect.equals("ExtMC(3)", mc3.id);
  Expect.equals(String, mc3.t);
  var mc4 = new MC<int>("4");
  mc4.expectStaticType<Exactly<MC<int>>>();
  Expect.equals("ExtMC(4)", mc4.id);
  Expect.equals(int, mc4.t);
  MC<String> mc5 = new MC.new("5");
  Expect.equals("ExtMC(5)", mc5.id);
  Expect.equals(String, mc5.t);
  var mc6 = new MC<int>.new("6");
  mc6.expectStaticType<Exactly<MC<int>>>();
  Expect.equals("ExtMC(6)", mc6.id);
  Expect.equals(int, mc6.t);

  var e1 = new E.named();
  e1.expectStaticType<Exactly<E<dynamic>>>();
  Expect.equals(E.e0, e1);
  var e2 = new E<int>.named();
  e2.expectStaticType<Exactly<E<int>>>();
  Expect.equals(E.e0, e2);
  E<String> e3 = new E();
  Expect.equals(E.e1, e3);
  var e4 = new E<String>();
  e4.expectStaticType<Exactly<E<String>>>();
  Expect.equals(E.e1, e4);
  E<String> e5 = new E.new();
  Expect.equals(E.e1, e5);
  var e6 = new E<String>.new();
  e6.expectStaticType<Exactly<E<String>>>();
  Expect.equals(E.e1, e6);

  var et1 = new ET.named("1");
  et1.expectStaticType<Exactly<ET<dynamic>>>();
  Expect.equals("ExtET.named(1)", et1.id);
  Expect.equals(dynamic, et1.t);
  var et2 = new ET<int>.named("2");
  et2.expectStaticType<Exactly<ET<int>>>();
  Expect.equals("ExtET.named(2)", et2.id);
  Expect.equals(int, et2.t);
  ET<String> et3 = new ET("3");
  Expect.equals("ExtET(3)", et3.id);
  Expect.equals(String, et3.t);
  var et4 = new ET<int>("4");
  et4.expectStaticType<Exactly<ET<int>>>();
  Expect.equals("ExtET(4)", et4.id);
  Expect.equals(int, et4.t);
  ET<String> et5 = new ET.new("5");
  Expect.equals("ExtET(5)", et5.id);
  Expect.equals(String, et5.t);
  var et6 = new ET<int>.new("6");
  et6.expectStaticType<Exactly<ET<int>>>();
  Expect.equals("ExtET(6)", et6.id);
  Expect.equals(int, et6.t);
}
