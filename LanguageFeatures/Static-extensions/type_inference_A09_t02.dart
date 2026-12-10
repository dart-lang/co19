// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Consider a constructor tearoff of the form
/// `C<TypeArguments>.name` or `C<TypeArguments>.new`, where `E.name` is the
/// fully resolved target for the constructor. Let `M` be the un-instantiated
/// on-type of `E` and let `Signature` be the parameter signature of `E.name`.
/// ...
/// Otherwise, let `TypeParameters1` be the type parameters declared by `E`.
/// Type inference for the tearoff is performed by subtyping matching
/// `M <# C<TypeArguments>` solving for `TypeParameters1`.
/// ...
/// Let `TypeArguments1` be the solution for `TypeParameters1` derived above,
/// let `M1` be `M` with `TypeArguments1` substituted for `TypeParameters1` and
/// let `Signature1` be `Signature` with `TypeArguments1` substituted for
/// `TypeParameters1`.
///
/// The static type of the constructor tearoff is
/// `C<TypeArguments> Function(Signature1)`.
///
/// @description Checks that if `E` declares type parameters that do not occur
/// in the on-type of `E`, then these type parameters are not constrained by the
/// subtype matching `M <# C<TypeArguments>` and are instantiated to their
/// bounds. Test that the context type of the tearoff is not used.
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
  // `C<T> <# C<num>` gives `T <: num`, so `T` is `num`. `Y` does not occur in
  // `M`, it is not constrained, so it is instantiated to its bound.
  var cf1 = C<num>.foo;
  cf1.expectStaticType<Exactly<C<num> Function(dynamic)>>();
  Expect.equals((num, dynamic), cf1(1).t);
  // The same as above, but for the unnamed constructor.
  var cf2 = C<num>.new;
  cf2.expectStaticType<Exactly<C<num> Function(dynamic)>>();
  Expect.equals((num, dynamic), cf2(1).t);
  // The bound of `Y` is `T`, and `T` is `num`.
  var cf3 = C<num>.bar;
  cf3.expectStaticType<Exactly<C<num> Function(num)>>();
  Expect.equals((num, num), cf3(1).t);
  // The downwards context is ignored, so `Y` is not inferred as `int`.
  C<num> Function(int) cf4 = C<num>.foo;
  Expect.equals((num, dynamic), cf4(1).t);
  C<num> Function(int) cf5 = C<num>.bar;
  Expect.equals((num, num), cf5(1).t);

  var mf1 = M<num>.foo;
  mf1.expectStaticType<Exactly<M<num> Function(dynamic)>>();
  Expect.equals((num, dynamic), mf1(1).t);
  var mf2 = M<num>.new;
  mf2.expectStaticType<Exactly<M<num> Function(dynamic)>>();
  Expect.equals((num, dynamic), mf2(1).t);
  var mf3 = M<num>.bar;
  mf3.expectStaticType<Exactly<M<num> Function(num)>>();
  Expect.equals((num, num), mf3(1).t);
  M<num> Function(int) mf4 = M<num>.foo;
  Expect.equals((num, dynamic), mf4(1).t);
  M<num> Function(int) mf5 = M<num>.bar;
  Expect.equals((num, num), mf5(1).t);

  var mcf1 = MC<num>.foo;
  mcf1.expectStaticType<Exactly<MC<num> Function(dynamic)>>();
  Expect.equals((num, dynamic), mcf1(1).t);
  var mcf2 = MC<num>.new;
  mcf2.expectStaticType<Exactly<MC<num> Function(dynamic)>>();
  Expect.equals((num, dynamic), mcf2(1).t);
  var mcf3 = MC<num>.bar;
  mcf3.expectStaticType<Exactly<MC<num> Function(num)>>();
  Expect.equals((num, num), mcf3(1).t);
  MC<num> Function(int) mcf4 = MC<num>.foo;
  Expect.equals((num, dynamic), mcf4(1).t);
  MC<num> Function(int) mcf5 = MC<num>.bar;
  Expect.equals((num, num), mcf5(1).t);

  var etf1 = ET<num>.foo;
  etf1.expectStaticType<Exactly<ET<num> Function(dynamic)>>();
  Expect.equals((num, dynamic), etf1(1).t);
  var etf2 = ET<num>.new;
  etf2.expectStaticType<Exactly<ET<num> Function(dynamic)>>();
  Expect.equals((num, dynamic), etf2(1).t);
  var etf3 = ET<num>.bar;
  etf3.expectStaticType<Exactly<ET<num> Function(num)>>();
  Expect.equals((num, num), etf3(1).t);
  ET<num> Function(int) etf4 = ET<num>.foo;
  Expect.equals((num, dynamic), etf4(1).t);
  ET<num> Function(int) etf5 = ET<num>.bar;
  Expect.equals((num, num), etf5(1).t);
}
