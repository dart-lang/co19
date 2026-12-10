// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A factory declared in an extension may be redirecting, and may
/// itself be the target of redirection subject to the usual constraints.
///
/// @description Checks that a redirecting factory constructor declared in an
/// extension may redirect to a constructor declared in the same or in another
/// extension. Test redirection targets of the form `C<T>.name`, `C.name`,
/// `C<T>.new`, `E<T>.name`, `E.name` and `E<T>.new`. Test redirection chains.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';

class C<X> {
  final Object? v;
  C._(this.v);
  Type get t => X;
}

extension ExtC1<T> on C<T> {
  factory ext(T v) => C<T>._(v);
  factory(T v) => C<T>._(v);
}

extension ExtC2<T> on C<T> {
  factory r1(T v) = C<T>.ext;
  factory r2(T v) = C.ext;
  factory r3(T v) = C<T>.new;
  factory r4(T v) = ExtC1<T>.ext;
  factory r5(T v) = ExtC1.ext;
  factory r6(T v) = ExtC1<T>.new;
  factory r7(T v) = C<T>.r1;
  factory r8(T v) = ExtC2<T>.r7;
}

extension ExtC3<T> on C<List<T>> {
  factory r9(List<T> v) = C<List<T>>.ext;
}

mixin M<X> {
  Object? get v;
  Type get t => X;
}

class MO<X> with M<X> {
  final Object? v;
  MO(this.v);
}

extension ExtM1<T> on M<T> {
  factory ext(T v) => MO<T>(v);
  factory(T v) => MO<T>(v);
}

extension ExtM2<T> on M<T> {
  factory r1(T v) = M<T>.ext;
  factory r2(T v) = M.ext;
  factory r3(T v) = M<T>.new;
  factory r4(T v) = ExtM1<T>.ext;
  factory r5(T v) = ExtM1.ext;
  factory r6(T v) = ExtM1<T>.new;
  factory r7(T v) = M<T>.r1;
  factory r8(T v) = ExtM2<T>.r7;
}

extension ExtM3<T> on M<List<T>> {
  factory r9(List<T> v) = M<List<T>>.ext;
}

mixin class MC<X> {
  Object? v;
  MC._();
  Type get t => X;
}

extension ExtMC1<T> on MC<T> {
  factory ext(T v) => MC<T>._()..v = v;
  factory(T v) => MC<T>._()..v = v;
}

extension ExtMC2<T> on MC<T> {
  factory r1(T v) = MC<T>.ext;
  factory r2(T v) = MC.ext;
  factory r3(T v) = MC<T>.new;
  factory r4(T v) = ExtMC1<T>.ext;
  factory r5(T v) = ExtMC1.ext;
  factory r6(T v) = ExtMC1<T>.new;
  factory r7(T v) = MC<T>.r1;
  factory r8(T v) = ExtMC2<T>.r7;
}

extension ExtMC3<T> on MC<List<T>> {
  factory r9(List<T> v) = MC<List<T>>.ext;
}

enum E<X> {
  e0<int>(0),
  e1<String>("1");

  final X v;
  const E(this.v);
  Type get t => X;
}

extension ExtE1<T> on E<T> {
  factory ext(T v) => E.values.firstWhere((e) => e.v == v) as E<T>;
}

extension ExtE2<T> on E<T> {
  factory r1(T v) = E<T>.ext;
  factory r2(T v) = E.ext;
  factory r4(T v) = ExtE1<T>.ext;
  factory r5(T v) = ExtE1.ext;
  factory r7(T v) = E<T>.r1;
  factory r8(T v) = ExtE2<T>.r7;
}

extension type ET<X>._(X v) {}

extension ExtET1<T> on ET<T> {
  factory ext(T v) => ET<T>._(v);
  factory(T v) => ET<T>._(v);
}

extension ExtET2<T> on ET<T> {
  factory r1(T v) = ET<T>.ext;
  factory r2(T v) = ET.ext;
  factory r3(T v) = ET<T>.new;
  factory r4(T v) = ExtET1<T>.ext;
  factory r5(T v) = ExtET1.ext;
  factory r6(T v) = ExtET1<T>.new;
  factory r7(T v) = ET<T>.r1;
  factory r8(T v) = ExtET2<T>.r7;
}

extension ExtET3<T> on ET<List<T>> {
  factory r9(List<T> v) = ET<List<T>>.ext;
}

main() {
  var cs = [
    C<num>.r1(1),
    C<num>.r2(1),
    C<num>.r3(1),
    C<num>.r4(1),
    C<num>.r5(1),
    C<num>.r6(1),
    C<num>.r7(1),
    C<num>.r8(1),
    ExtC2<num>.r1(1),
  ];
  for (var c in cs) {
    Expect.equals(1, c.v);
    Expect.equals(num, c.t);
  }
  var c1 = C.r8("s");
  Expect.equals("s", c1.v);
  Expect.equals(String, c1.t);
  var c2 = C<List<int>>.r9([1]);
  Expect.listEquals([1], c2.v as List);
  Expect.equals(List<int>, c2.t);

  var ms = [
    M<num>.r1(1),
    M<num>.r2(1),
    M<num>.r3(1),
    M<num>.r4(1),
    M<num>.r5(1),
    M<num>.r6(1),
    M<num>.r7(1),
    M<num>.r8(1),
    ExtM2<num>.r1(1),
  ];
  for (var m in ms) {
    Expect.equals(1, m.v);
    Expect.equals(num, m.t);
  }
  var m1 = M.r8("s");
  Expect.equals("s", m1.v);
  Expect.equals(String, m1.t);
  var m2 = M<List<int>>.r9([1]);
  Expect.listEquals([1], m2.v as List);
  Expect.equals(List<int>, m2.t);

  var mcs = [
    MC<num>.r1(1),
    MC<num>.r2(1),
    MC<num>.r3(1),
    MC<num>.r4(1),
    MC<num>.r5(1),
    MC<num>.r6(1),
    MC<num>.r7(1),
    MC<num>.r8(1),
    ExtMC2<num>.r1(1),
  ];
  for (var mc in mcs) {
    Expect.equals(1, mc.v);
    Expect.equals(num, mc.t);
  }
  var mc1 = MC.r8("s");
  Expect.equals("s", mc1.v);
  Expect.equals(String, mc1.t);
  var mc2 = MC<List<int>>.r9([1]);
  Expect.listEquals([1], mc2.v as List);
  Expect.equals(List<int>, mc2.t);

  Expect.identical(E.e0, E<int>.r1(0));
  Expect.identical(E.e0, E<int>.r2(0));
  Expect.identical(E.e0, E<int>.r4(0));
  Expect.identical(E.e0, E<int>.r5(0));
  Expect.identical(E.e0, E<int>.r7(0));
  Expect.identical(E.e0, E<int>.r8(0));
  Expect.identical(E.e1, E.r8("1"));

  var ets = [
    ET<num>.r1(1),
    ET<num>.r2(1),
    ET<num>.r3(1),
    ET<num>.r4(1),
    ET<num>.r5(1),
    ET<num>.r6(1),
    ET<num>.r7(1),
    ET<num>.r8(1),
    ExtET2<num>.r1(1),
  ];
  for (var et in ets) {
    Expect.equals(1, et.v);
  }
  Expect.equals("s", ET.r8("s").v);
  Expect.listEquals([1], ET<List<int>>.r9([1]).v);
}
