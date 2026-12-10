// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion If an extension declares type parameters and no type arguments
/// are provided to a fully resolved invocation, then inference is performed as
/// follows. Let `K` be the downwards context of the invocation, and let `R` be
/// the on-type of the extension. Inference is then performed in exactly the
/// same manner as an invocation of a static generic method in context `K`, the
/// type parameters of which are the type parameters of the extension; the
/// return type of which is `R`; and the parameter types of which are the
/// declared parameter types of the constructor.
/// ...
/// The static type of the constructor invocation in this case is the fully
/// instantiated on-type of `E` - that is, the on-type of `E` with the type
/// arguments (inferred or provided) of the fully resolved invocation
/// substituted for the type parameters of `E`.
///
/// @description Checks that type arguments of `E.name(arguments)`, where `E` is
/// generic, are inferred as for an invocation of a static generic method with
/// the type parameters of `E`, return type that is the on-type of `E` and
/// parameter types of the constructor. Test the case when `E` declares type
/// parameters that do not occur in the on-type of `E`.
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
  C<num> c1 = ExtC.foo(1);
  Expect.equals((num, int), c1.t);
  // The same as above, but for the unnamed constructor.
  C<num> c2 = ExtC.new(1);
  Expect.equals((num, int), c2.t);
  // There is no context type, `T` is not constrained and it is instantiated to
  // its bound. `Y` is inferred from the argument.
  var c3 = ExtC.foo("s");
  c3.expectStaticType<Exactly<C<dynamic>>>();
  Expect.equals((dynamic, String), c3.t);
  var c4 = ExtC.new("s");
  c4.expectStaticType<Exactly<C<dynamic>>>();
  Expect.equals((dynamic, String), c4.t);
  // `T` is `num` from the context type, `Y` is `int` from the argument, and it
  // satisfies its bound `T`.
  C<num> c5 = ExtC2.bar(1);
  Expect.equals((num, int), c5.t);
  // Explicitly provided type arguments are not subject to inference.
  var c6 = ExtC<num, Object>.foo(1);
  c6.expectStaticType<Exactly<C<num>>>();
  Expect.equals((num, Object), c6.t);

  M<num> m1 = ExtM.foo(1);
  Expect.equals((num, int), m1.t);
  M<num> m2 = ExtM.new(1);
  Expect.equals((num, int), m2.t);
  var m3 = ExtM.foo("s");
  m3.expectStaticType<Exactly<M<dynamic>>>();
  Expect.equals((dynamic, String), m3.t);
  var m4 = ExtM.new("s");
  m4.expectStaticType<Exactly<M<dynamic>>>();
  Expect.equals((dynamic, String), m4.t);
  M<num> m5 = ExtM2.bar(1);
  Expect.equals((num, int), m5.t);
  var m6 = ExtM<num, Object>.foo(1);
  m6.expectStaticType<Exactly<M<num>>>();
  Expect.equals((num, Object), m6.t);

  MC<num> mc1 = ExtMC.foo(1);
  Expect.equals((num, int), mc1.t);
  MC<num> mc2 = ExtMC.new(1);
  Expect.equals((num, int), mc2.t);
  var mc3 = ExtMC.foo("s");
  mc3.expectStaticType<Exactly<MC<dynamic>>>();
  Expect.equals((dynamic, String), mc3.t);
  var mc4 = ExtMC.new("s");
  mc4.expectStaticType<Exactly<MC<dynamic>>>();
  Expect.equals((dynamic, String), mc4.t);
  MC<num> mc5 = ExtMC2.bar(1);
  Expect.equals((num, int), mc5.t);
  var mc6 = ExtMC<num, Object>.foo(1);
  mc6.expectStaticType<Exactly<MC<num>>>();
  Expect.equals((num, Object), mc6.t);

  ET<num> et1 = ExtET.foo(1);
  Expect.equals((num, int), et1.t);
  ET<num> et2 = ExtET.new(1);
  Expect.equals((num, int), et2.t);
  var et3 = ExtET.foo("s");
  et3.expectStaticType<Exactly<ET<dynamic>>>();
  Expect.equals((dynamic, String), et3.t);
  var et4 = ExtET.new("s");
  et4.expectStaticType<Exactly<ET<dynamic>>>();
  Expect.equals((dynamic, String), et4.t);
  ET<num> et5 = ExtET2.bar(1);
  Expect.equals((num, int), et5.t);
  var et6 = ExtET<num, Object>.foo(1);
  et6.expectStaticType<Exactly<ET<num>>>();
  Expect.equals((num, Object), et6.t);
}
