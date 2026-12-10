// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Consider an instance creation expression of the form
/// `C<TypeArguments>.name(arguments)` or `C<TypeArguments>(arguments)`, where
/// `E.name` is the fully resolved target of the constructor.
///
/// Type inference for such an invocation is done by performing inference on the
/// invocation `E.name(arguments)` as defined in the subsequent section, using
/// `C<TypeArguments>` as the downwards context.
/// ...
/// The static type of the original instance creation expression in this case is
/// `C<TypeArguments>`.
///
/// @description Checks that type inference for
/// `C<TypeArguments>.name(arguments)` and `C<TypeArguments>(arguments)` is
/// performed on `E.name(arguments)` using `C<TypeArguments>` as the downwards
/// context. Test the case when `E` declares type parameters that do not occur
/// in the on-type of `E`, and check that they are inferred from the actual
/// arguments.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';
import '../../Utils/static_type_helper.dart';

class C<X> {
  final (Type, Type) t;
  C._(this.t);
}

mixin M<X> {
  (Type, Type) get t;
}

class MO<X> with M<X> {
  final (Type, Type) t;
  MO._(this.t);
}

mixin class MC<X> {
  (Type, Type) t = (Null, Null);
  MC._();
}

extension type ET<X>._((Type, Type) t) {}

extension ExtC<T, Y> on C<T> {
  factory foo(Y _) => C<T>._((T, Y));
  factory(Y _) => C<T>._((T, Y));
}

extension ExtC2<T, Y extends T> on C<T> {
  factory bar(Y _) => C<T>._((T, Y));
}

extension ExtM<T, Y> on M<T> {
  factory foo(Y _) => MO<T>._((T, Y));
  factory(Y _) => MO<T>._((T, Y));
}

extension ExtM2<T, Y extends T> on M<T> {
  factory bar(Y _) => MO<T>._((T, Y));
}

extension ExtMC<T, Y> on MC<T> {
  factory foo(Y _) => MC<T>._()..t = (T, Y);
  factory(Y _) => MC<T>._()..t = (T, Y);
}

extension ExtMC2<T, Y extends T> on MC<T> {
  factory bar(Y _) => MC<T>._()..t = (T, Y);
}

extension ExtET<T, Y> on ET<T> {
  factory foo(Y _) => ET<T>._((T, Y));
  factory(Y _) => ET<T>._((T, Y));
}

extension ExtET2<T, Y extends T> on ET<T> {
  factory bar(Y _) => ET<T>._((T, Y));
}


main() {
  // `C<T> <: C<num>` gives `T <: num`, so `T` is `num`. `Y` does not occur in
  // the on-type, it is inferred from the argument as `int`.
  var c1 = C<num>.foo(1);
  c1.expectStaticType<Exactly<C<num>>>();
  Expect.equals((num, int), c1.t);
  // The same as above, but for the unnamed constructor.
  var c2 = C<num>(1);
  c2.expectStaticType<Exactly<C<num>>>();
  Expect.equals((num, int), c2.t);
  // The context type of the original expression is not used.
  C<Object?> c3 = C<num>.foo("s");
  Expect.equals((num, String), c3.t);
  C<Object?> c4 = C<num>.new("s");
  Expect.equals((num, String), c4.t);
  // `T` is `num` from `C<num>`, `Y` is `int` from the argument, and it
  // satisfies its bound `T`.
  var c5 = C<num>.bar(1);
  c5.expectStaticType<Exactly<C<num>>>();
  Expect.equals((num, int), c5.t);
  var c6 = C<int>.bar(1);
  c6.expectStaticType<Exactly<C<int>>>();
  Expect.equals((int, int), c6.t);

  var m1 = M<num>.foo(1);
  m1.expectStaticType<Exactly<M<num>>>();
  Expect.equals((num, int), m1.t);
  var m2 = M<num>(1);
  m2.expectStaticType<Exactly<M<num>>>();
  Expect.equals((num, int), m2.t);
  M<Object?> m3 = M<num>.foo("s");
  Expect.equals((num, String), m3.t);
  M<Object?> m4 = M<num>.new("s");
  Expect.equals((num, String), m4.t);
  var m5 = M<num>.bar(1);
  m5.expectStaticType<Exactly<M<num>>>();
  Expect.equals((num, int), m5.t);
  var m6 = M<int>.bar(1);
  m6.expectStaticType<Exactly<M<int>>>();
  Expect.equals((int, int), m6.t);

  var mc1 = MC<num>.foo(1);
  mc1.expectStaticType<Exactly<MC<num>>>();
  Expect.equals((num, int), mc1.t);
  var mc2 = MC<num>(1);
  mc2.expectStaticType<Exactly<MC<num>>>();
  Expect.equals((num, int), mc2.t);
  MC<Object?> mc3 = MC<num>.foo("s");
  Expect.equals((num, String), mc3.t);
  MC<Object?> mc4 = MC<num>.new("s");
  Expect.equals((num, String), mc4.t);
  var mc5 = MC<num>.bar(1);
  mc5.expectStaticType<Exactly<MC<num>>>();
  Expect.equals((num, int), mc5.t);
  var mc6 = MC<int>.bar(1);
  mc6.expectStaticType<Exactly<MC<int>>>();
  Expect.equals((int, int), mc6.t);

  var et1 = ET<num>.foo(1);
  et1.expectStaticType<Exactly<ET<num>>>();
  Expect.equals((num, int), et1.t);
  var et2 = ET<num>(1);
  et2.expectStaticType<Exactly<ET<num>>>();
  Expect.equals((num, int), et2.t);
  ET<Object?> et3 = ET<num>.foo("s");
  Expect.equals((num, String), et3.t);
  ET<Object?> et4 = ET<num>.new("s");
  Expect.equals((num, String), et4.t);
  var et5 = ET<num>.bar(1);
  et5.expectStaticType<Exactly<ET<num>>>();
  Expect.equals((num, int), et5.t);
  var et6 = ET<int>.bar(1);
  et6.expectStaticType<Exactly<ET<int>>>();
  Expect.equals((int, int), et6.t);
}
