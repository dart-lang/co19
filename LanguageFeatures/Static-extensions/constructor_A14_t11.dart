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
/// @description Checks that if `C` is a type alias whose expansion is a type
/// of the form `D<U1, ..., Um>`, then instance creation expressions of the form
/// `C.name(arguments)`, `C<TypeArguments>.name(arguments)`, `C(arguments)`,
/// `C<TypeArguments>(arguments)`, `C.new(arguments)`,
/// `C<TypeArguments>.new(arguments)` and constructor tearoffs of the form
/// `C.name`, `C<TypeArguments>.name`, `C.new` and `C<TypeArguments>.new` refer
/// to the constructor declared by the extension with on-declaration `D`, as if
/// the type alias was expanded.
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

  E._();
}

extension type ET<X>._(String id) {
  Type get t => X;
}

typedef CInt = C<int>;
typedef CAlias<T> = C<T>;
typedef MInt = M<int>;
typedef MAlias<T> = M<T>;
typedef MCInt = MC<int>;
typedef MCAlias<T> = MC<T>;
typedef EInt = E<int>;
typedef EString = E<String>;
typedef EAlias<T> = E<T>;
typedef ETInt = ET<int>;
typedef ETAlias<T> = ET<T>;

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
  var c1 = CInt.named("1");
  c1.expectStaticType<Exactly<C<int>>>();
  Expect.equals("ExtC.named(1)", c1.id);
  Expect.equals(int, c1.t);
  var c2 = CInt("2");
  c2.expectStaticType<Exactly<C<int>>>();
  Expect.equals("ExtC(2)", c2.id);
  Expect.equals(int, c2.t);
  var c3 = CAlias<String>.named("3");
  c3.expectStaticType<Exactly<C<String>>>();
  Expect.equals("ExtC.named(3)", c3.id);
  Expect.equals(String, c3.t);
  CAlias<String> c4 = CAlias.new("4");
  Expect.equals("ExtC(4)", c4.id);
  Expect.equals(String, c4.t);
  var c5 = CInt.named;
  c5.expectStaticType<Exactly<C<int> Function(String)>>();
  Expect.equals("ExtC.named(5)", c5("5").id);
  Expect.equals(ExtC<int>.named, c5);
  var c6 = CAlias<String>.new;
  c6.expectStaticType<Exactly<C<String> Function(String)>>();
  Expect.equals("ExtC(6)", c6("6").id);
  Expect.equals(ExtC<String>.new, c6);

  var m1 = MInt.named("1");
  m1.expectStaticType<Exactly<M<int>>>();
  Expect.equals("ExtM.named(1)", m1.id);
  Expect.equals(int, m1.t);
  var m2 = MInt("2");
  m2.expectStaticType<Exactly<M<int>>>();
  Expect.equals("ExtM(2)", m2.id);
  Expect.equals(int, m2.t);
  var m3 = MAlias<String>.named("3");
  m3.expectStaticType<Exactly<M<String>>>();
  Expect.equals("ExtM.named(3)", m3.id);
  Expect.equals(String, m3.t);
  MAlias<String> m4 = MAlias.new("4");
  Expect.equals("ExtM(4)", m4.id);
  Expect.equals(String, m4.t);
  var m5 = MInt.named;
  m5.expectStaticType<Exactly<M<int> Function(String)>>();
  Expect.equals("ExtM.named(5)", m5("5").id);
  Expect.equals(ExtM<int>.named, m5);
  var m6 = MAlias<String>.new;
  m6.expectStaticType<Exactly<M<String> Function(String)>>();
  Expect.equals("ExtM(6)", m6("6").id);
  Expect.equals(ExtM<String>.new, m6);

  var mc1 = MCInt.named("1");
  mc1.expectStaticType<Exactly<MC<int>>>();
  Expect.equals("ExtMC.named(1)", mc1.id);
  Expect.equals(int, mc1.t);
  var mc2 = MCInt("2");
  mc2.expectStaticType<Exactly<MC<int>>>();
  Expect.equals("ExtMC(2)", mc2.id);
  Expect.equals(int, mc2.t);
  var mc3 = MCAlias<String>.named("3");
  mc3.expectStaticType<Exactly<MC<String>>>();
  Expect.equals("ExtMC.named(3)", mc3.id);
  Expect.equals(String, mc3.t);
  MCAlias<String> mc4 = MCAlias.new("4");
  Expect.equals("ExtMC(4)", mc4.id);
  Expect.equals(String, mc4.t);
  var mc5 = MCInt.named;
  mc5.expectStaticType<Exactly<MC<int> Function(String)>>();
  Expect.equals("ExtMC.named(5)", mc5("5").id);
  Expect.equals(ExtMC<int>.named, mc5);
  var mc6 = MCAlias<String>.new;
  mc6.expectStaticType<Exactly<MC<String> Function(String)>>();
  Expect.equals("ExtMC(6)", mc6("6").id);
  Expect.equals(ExtMC<String>.new, mc6);

  var e1 = EInt.named();
  e1.expectStaticType<Exactly<E<int>>>();
  Expect.equals(E.e0, e1);
  var e2 = EString();
  e2.expectStaticType<Exactly<E<String>>>();
  Expect.equals(E.e1, e2);
  var e3 = EAlias<int>.named();
  e3.expectStaticType<Exactly<E<int>>>();
  Expect.equals(E.e0, e3);
  EAlias<String> e4 = EAlias.new();
  Expect.equals(E.e1, e4);
  var e5 = EInt.named;
  e5.expectStaticType<Exactly<E<int> Function()>>();
  Expect.equals(E.e0, e5());
  Expect.equals(ExtE<int>.named, e5);
  var e6 = EAlias<String>.new;
  e6.expectStaticType<Exactly<E<String> Function()>>();
  Expect.equals(E.e1, e6());
  Expect.equals(ExtE<String>.new, e6);

  var et1 = ETInt.named("1");
  et1.expectStaticType<Exactly<ET<int>>>();
  Expect.equals("ExtET.named(1)", et1.id);
  Expect.equals(int, et1.t);
  var et2 = ETInt("2");
  et2.expectStaticType<Exactly<ET<int>>>();
  Expect.equals("ExtET(2)", et2.id);
  Expect.equals(int, et2.t);
  var et3 = ETAlias<String>.named("3");
  et3.expectStaticType<Exactly<ET<String>>>();
  Expect.equals("ExtET.named(3)", et3.id);
  Expect.equals(String, et3.t);
  ETAlias<String> et4 = ETAlias.new("4");
  Expect.equals("ExtET(4)", et4.id);
  Expect.equals(String, et4.t);
  var et5 = ETInt.named;
  et5.expectStaticType<Exactly<ET<int> Function(String)>>();
  Expect.equals("ExtET.named(5)", et5("5").id);
  Expect.equals(ExtET<int>.named, et5);
  var et6 = ETAlias<String>.new;
  et6.expectStaticType<Exactly<ET<String> Function(String)>>();
  Expect.equals("ExtET(6)", et6("6").id);
  Expect.equals(ExtET<String>.new, et6);
}
