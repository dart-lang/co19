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
///
/// If this coercion inference process results in type arguments being inferred
/// for the extension, then the static type of the reference is the
/// un-instantiated function type of the constructor reference with
/// `TypeArguments` substituted throughout for `TypeParameters`.
///
/// @description Checks that if `E` is generic, then the context type of the
/// tearoff `E.name` induces implicitly provided type arguments of `E`. Test the
/// case when `E` declares type parameters that do not occur in the on-type of
/// `E`.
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
  // The tearoff is treated as having the type `C<T> Function<T, Y>(Y)`. The
  // context return type gives `T <: num`, the context parameter type gives
  // `int <: Y`, so `T` is `num` and `Y` is `int`.
  C<num> Function(int) cf1 = ExtC.foo;
  Expect.equals((num, int), cf1(1).t);
  Expect.isTrue(cf1 is C<num> Function(int));
  // The same as above, but for the unnamed constructor.
  C<num> Function(int) cf2 = ExtC.new;
  Expect.equals((num, int), cf2(1).t);
  Expect.isTrue(cf2 is C<num> Function(int));
  // The tearoff is treated as having the type
  // `C<T> Function<T, Y extends T>(Y)`.
  C<num> Function(int) cf3 = ExtC2.bar;
  Expect.equals((num, int), cf3(1).t);
  Expect.isTrue(cf3 is C<num> Function(int));

  M<num> Function(int) mf1 = ExtM.foo;
  Expect.equals((num, int), mf1(1).t);
  Expect.isTrue(mf1 is M<num> Function(int));
  M<num> Function(int) mf2 = ExtM.new;
  Expect.equals((num, int), mf2(1).t);
  Expect.isTrue(mf2 is M<num> Function(int));
  M<num> Function(int) mf3 = ExtM2.bar;
  Expect.equals((num, int), mf3(1).t);
  Expect.isTrue(mf3 is M<num> Function(int));

  MC<num> Function(int) mcf1 = ExtMC.foo;
  Expect.equals((num, int), mcf1(1).t);
  Expect.isTrue(mcf1 is MC<num> Function(int));
  MC<num> Function(int) mcf2 = ExtMC.new;
  Expect.equals((num, int), mcf2(1).t);
  Expect.isTrue(mcf2 is MC<num> Function(int));
  MC<num> Function(int) mcf3 = ExtMC2.bar;
  Expect.equals((num, int), mcf3(1).t);
  Expect.isTrue(mcf3 is MC<num> Function(int));

  ET<num> Function(int) etf1 = ExtET.foo;
  Expect.equals((num, int), etf1(1).t);
  Expect.isTrue(etf1 is ET<num> Function(int));
  ET<num> Function(int) etf2 = ExtET.new;
  Expect.equals((num, int), etf2(1).t);
  Expect.isTrue(etf2 is ET<num> Function(int));
  ET<num> Function(int) etf3 = ExtET2.bar;
  Expect.equals((num, int), etf3(1).t);
  Expect.isTrue(etf3 is ET<num> Function(int));
}
