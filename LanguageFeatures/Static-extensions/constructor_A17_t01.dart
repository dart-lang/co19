// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A factory declared in an extension may be redirecting, and may
/// itself be the target of redirection subject to the usual constraints.
///
/// @description Checks that a redirecting factory constructor declared in a
/// class, a mixin class, an enum or an extension type `C` may redirect to a
/// constructor declared in an extension whose on-declaration is `C`. Test
/// redirection targets of the form `C<T>.name`, `C.name`, `C<T>.new`,
/// `E<T>.name` and `E.name`.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';

class C<X> {
  final Object? v;
  C._(this.v);
  factory C.r1(X v) = C<X>.ext;
  factory C.r2(X v) = C.ext;
  factory C.r3(X v) = C<X>.new;
  factory C.r4(X v) = ExtC<X>.ext;
  factory C.r5(X v) = ExtC.ext;
  factory C.r6({required X v}) = C<X>.named;
  Type get t => X;
}

extension ExtC<T> on C<T> {
  factory ext(T v) => C<T>._(v);
  factory(T v) => C<T>._(v);
  factory named({required T v}) => C<T>._(v);
}

mixin class MC<X> {
  Object? v;
  MC._();
  factory MC.r1(X v) = MC<X>.ext;
  factory MC.r2(X v) = MC.ext;
  factory MC.r3(X v) = MC<X>.new;
  factory MC.r4(X v) = ExtMC<X>.ext;
  factory MC.r5(X v) = ExtMC.ext;
  factory MC.r6({required X v}) = MC<X>.named;
  Type get t => X;
}

extension ExtMC<T> on MC<T> {
  factory ext(T v) => MC<T>._()..v = v;
  factory(T v) => MC<T>._()..v = v;
  factory named({required T v}) => MC<T>._()..v = v;
}

enum E<X> {
  e0<int>(0),
  e1<String>("1");

  final X v;
  const E(this.v);
  factory E.r1(X v) = E<X>.ext;
  factory E.r2(X v) = E.ext;
  factory E.r3(X v) = ExtE<X>.ext;
  factory E.r4(X v) = ExtE.ext;
  factory E.r5({required X v}) = E<X>.named;
  Type get t => X;
}

extension ExtE<T> on E<T> {
  factory ext(T v) => E.values.firstWhere((e) => e.v == v) as E<T>;
  factory named({required T v}) => E.values.firstWhere((e) => e.v == v) as E<T>;
}

extension type ET<X>._(X v) {
  factory ET.r1(X v) = ET<X>.ext;
  factory ET.r2(X v) = ET.ext;
  factory ET.r3(X v) = ET<X>.new;
  factory ET.r4(X v) = ExtET<X>.ext;
  factory ET.r5(X v) = ExtET.ext;
  factory ET.r6({required X v}) = ET<X>.named;
}

extension ExtET<T> on ET<T> {
  factory ext(T v) => ET<T>._(v);
  factory(T v) => ET<T>._(v);
  factory named({required T v}) => ET<T>._(v);
}

main() {
  var c1 = C<num>.r1(1);
  Expect.equals(1, c1.v);
  Expect.equals(num, c1.t);
  var c2 = C<num>.r2(2);
  Expect.equals(2, c2.v);
  Expect.equals(num, c2.t);
  var c3 = C<num>.r3(3);
  Expect.equals(3, c3.v);
  Expect.equals(num, c3.t);
  var c4 = C<num>.r4(4);
  Expect.equals(4, c4.v);
  Expect.equals(num, c4.t);
  var c5 = C<num>.r5(5);
  Expect.equals(5, c5.v);
  Expect.equals(num, c5.t);
  var c6 = C<num>.r6(v: 6);
  Expect.equals(6, c6.v);
  Expect.equals(num, c6.t);
  var c7 = C.r1("7");
  Expect.equals("7", c7.v);
  Expect.equals(String, c7.t);

  var mc1 = MC<num>.r1(1);
  Expect.equals(1, mc1.v);
  Expect.equals(num, mc1.t);
  var mc2 = MC<num>.r2(2);
  Expect.equals(2, mc2.v);
  Expect.equals(num, mc2.t);
  var mc3 = MC<num>.r3(3);
  Expect.equals(3, mc3.v);
  Expect.equals(num, mc3.t);
  var mc4 = MC<num>.r4(4);
  Expect.equals(4, mc4.v);
  Expect.equals(num, mc4.t);
  var mc5 = MC<num>.r5(5);
  Expect.equals(5, mc5.v);
  Expect.equals(num, mc5.t);
  var mc6 = MC<num>.r6(v: 6);
  Expect.equals(6, mc6.v);
  Expect.equals(num, mc6.t);
  var mc7 = MC.r1("7");
  Expect.equals("7", mc7.v);
  Expect.equals(String, mc7.t);

  Expect.identical(E.e0, E<int>.r1(0));
  Expect.identical(E.e0, E<int>.r2(0));
  Expect.identical(E.e0, E<int>.r3(0));
  Expect.identical(E.e0, E<int>.r4(0));
  Expect.identical(E.e0, E<int>.r5(v: 0));
  Expect.identical(E.e1, E.r1("1"));

  Expect.equals(1, ET<num>.r1(1).v);
  Expect.equals(2, ET<num>.r2(2).v);
  Expect.equals(3, ET<num>.r3(3).v);
  Expect.equals(4, ET<num>.r4(4).v);
  Expect.equals(5, ET<num>.r5(5).v);
  Expect.equals(6, ET<num>.r6(v: 6).v);
  Expect.equals("7", ET.r1("7").v);
}
