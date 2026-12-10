// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Consider an instance creation expression of the form
/// `C.name(arguments)` or `C(arguments)`, where `E.name` is the fully resolved
/// target of the constructor invocation.
/// ...
/// Type inference for such an invocation is done by performing inference on the
/// invocation `E.name(arguments)` as defined in the subsequent section, using
/// the same downwards context as the original expression.
/// ...
/// The static type of the constructor invocation in this case is the fully
/// instantiated on-type of `E` - that is, the on-type of `E` with the inferred
/// type arguments of the fully resolved invocation substituted for the type
/// parameters of `E`.
///
/// @description Checks that type inference for `C.name(arguments)` and
/// `C(arguments)` is performed on `E.name(arguments)` using the same downwards
/// context as the original expression. Test the case when `E` declares type
/// parameters that do not occur in the on-type of `E`, and check that they are
/// inferred from the actual arguments.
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
  C<num> c1 = C.foo(1);
  Expect.equals((num, int), c1.t);
  // The same as above, but for the unnamed constructor.
  C<num> c2 = C(1);
  Expect.equals((num, int), c2.t);
  // There is no context type, `T` is not constrained and it is instantiated to
  // its bound. `Y` is inferred from the argument.
  var c3 = C.foo("s");
  c3.expectStaticType<Exactly<C<dynamic>>>();
  Expect.equals((dynamic, String), c3.t);
  var c4 = C("s");
  c4.expectStaticType<Exactly<C<dynamic>>>();
  Expect.equals((dynamic, String), c4.t);
  // `T` is `num` from the context type, `Y` is `int` from the argument, and it
  // satisfies its bound `T`.
  C<num> c5 = C.bar(1);
  Expect.equals((num, int), c5.t);

  M<num> m1 = M.foo(1);
  Expect.equals((num, int), m1.t);
  M<num> m2 = M(1);
  Expect.equals((num, int), m2.t);
  var m3 = M.foo("s");
  m3.expectStaticType<Exactly<M<dynamic>>>();
  Expect.equals((dynamic, String), m3.t);
  var m4 = M("s");
  m4.expectStaticType<Exactly<M<dynamic>>>();
  Expect.equals((dynamic, String), m4.t);
  M<num> m5 = M.bar(1);
  Expect.equals((num, int), m5.t);

  MC<num> mc1 = MC.foo(1);
  Expect.equals((num, int), mc1.t);
  MC<num> mc2 = MC(1);
  Expect.equals((num, int), mc2.t);
  var mc3 = MC.foo("s");
  mc3.expectStaticType<Exactly<MC<dynamic>>>();
  Expect.equals((dynamic, String), mc3.t);
  var mc4 = MC("s");
  mc4.expectStaticType<Exactly<MC<dynamic>>>();
  Expect.equals((dynamic, String), mc4.t);
  MC<num> mc5 = MC.bar(1);
  Expect.equals((num, int), mc5.t);

  ET<num> et1 = ET.foo(1);
  Expect.equals((num, int), et1.t);
  ET<num> et2 = ET(1);
  Expect.equals((num, int), et2.t);
  var et3 = ET.foo("s");
  et3.expectStaticType<Exactly<ET<dynamic>>>();
  Expect.equals((dynamic, String), et3.t);
  var et4 = ET("s");
  et4.expectStaticType<Exactly<ET<dynamic>>>();
  Expect.equals((dynamic, String), et4.t);
  ET<num> et5 = ET.bar(1);
  Expect.equals((num, int), et5.t);
}
