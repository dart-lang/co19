// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion If an extension declares type parameters `TypeParameters` and no
/// type arguments are provided to a fully resolved reference, then the context
/// type, if any, may induce implicitly provided type arguments as with
/// references to normal constructors ("an implicit partial instantiation").
/// Coercion inference is performed using the downwards context `K`, exactly as
/// if the reference were to a function whose type were the generic function
/// type of the constructor reference (as defined above).
/// ...
/// If this coercion inference process results in no type arguments being
/// inferred for the extension, then the static type of the reference is the
/// fully generic function type of the constructor reference.
///
/// @description Checks that if `E` is generic and no type arguments of `E` are
/// inferred for the tearoff `E.name`, then the static type of the tearoff is
/// the fully generic function type of the constructor reference. Test the case
/// when `E` declares type parameters that do not occur in the on-type of `E`.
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
  // There is no context type, so no type arguments are inferred. The static
  // type is the fully generic function type which has all type parameters of
  // `ExtC`, including `Y` which does not occur in the on-type.
  var cf1 = ExtC.foo;
  cf1.expectStaticType<Exactly<C<T> Function<T, Y>(Y)>>();
  Expect.equals((num, int), cf1<num, int>(1).t);
  // The same as above, but for the unnamed constructor.
  var cf2 = ExtC.new;
  cf2.expectStaticType<Exactly<C<T> Function<T, Y>(Y)>>();
  Expect.equals((num, int), cf2<num, int>(1).t);
  // The bound of `Y` is preserved.
  var cf3 = ExtC2.bar;
  cf3.expectStaticType<Exactly<C<T> Function<T, Y extends T>(Y)>>();
  Expect.equals((num, int), cf3<num, int>(1).t);

  var mf1 = ExtM.foo;
  mf1.expectStaticType<Exactly<M<T> Function<T, Y>(Y)>>();
  Expect.equals((num, int), mf1<num, int>(1).t);
  var mf2 = ExtM.new;
  mf2.expectStaticType<Exactly<M<T> Function<T, Y>(Y)>>();
  Expect.equals((num, int), mf2<num, int>(1).t);
  var mf3 = ExtM2.bar;
  mf3.expectStaticType<Exactly<M<T> Function<T, Y extends T>(Y)>>();
  Expect.equals((num, int), mf3<num, int>(1).t);

  var mcf1 = ExtMC.foo;
  mcf1.expectStaticType<Exactly<MC<T> Function<T, Y>(Y)>>();
  Expect.equals((num, int), mcf1<num, int>(1).t);
  var mcf2 = ExtMC.new;
  mcf2.expectStaticType<Exactly<MC<T> Function<T, Y>(Y)>>();
  Expect.equals((num, int), mcf2<num, int>(1).t);
  var mcf3 = ExtMC2.bar;
  mcf3.expectStaticType<Exactly<MC<T> Function<T, Y extends T>(Y)>>();
  Expect.equals((num, int), mcf3<num, int>(1).t);

  var etf1 = ExtET.foo;
  etf1.expectStaticType<Exactly<ET<T> Function<T, Y>(Y)>>();
  Expect.equals((num, int), etf1<num, int>(1).t);
  var etf2 = ExtET.new;
  etf2.expectStaticType<Exactly<ET<T> Function<T, Y>(Y)>>();
  Expect.equals((num, int), etf2<num, int>(1).t);
  var etf3 = ExtET2.bar;
  etf3.expectStaticType<Exactly<ET<T> Function<T, Y extends T>(Y)>>();
  Expect.equals((num, int), etf3<num, int>(1).t);
}
