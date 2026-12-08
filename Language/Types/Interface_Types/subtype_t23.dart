// Copyright (c) 2011, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A type T is more specific than a type S, written T << S, if one
/// of the following conditions is met:
///  • T is S.
///  • T is ⊥
///  • S is dynamic.
///  • S is a direct supertype of T.
///  • T is a type parameter and S is the upper bound of T.
///  • T is a type parameter and S is Object.
///  • T is of the form I<T1, ..., Tn > and S is of the form I <S1, ..., Sn>
///    and Ti << Si 1 <= i <= n.
///  • T and S are both function types, and T << S under the rules of section
///    (Types/Function Types).
///  • T is a function type and S is Function.
///  • T << U and U << S.
/// << is a partial order on types. T is a subtype of S, written T <: S, iff
/// [⊥/Dynamic]T << S.
/// . . .
/// An interface type T may be assigned to a type S, written T <=> S, if either
/// T <: S or S <: T.
/// @description Checks that GenericType<T> is a subtype of GenericType<S> where
/// T and S are simple functions.
/// @author iefremov

import "../../../Utils/expect.dart";

class I0 {}
class I1 extends I0 {}
class I2 extends I1 {}
class I3 extends I2 {}
class I4 extends I2 {}

class G<T> {}

typedef T1 = dynamic Function();
typedef T1_1 = void Function(); // `void` <: `dynamic`
typedef T1_2 = G<List<T1>> Function();

typedef T2 = I2 Function(I2 i, [I2 j]);
typedef T2_1 = I0 Function(I0 i, [I0 j]);
typedef T2_2 = I4 Function(I4 i, [I4 j]);
typedef T2_3 = I4 Function(I0 i, [I4 j]);
typedef T2_4 = I0 Function(I4 i, [I0 j]);

typedef T3 = T1 Function(T1 f1, [T1 f2]);
typedef T3_1 = T1_1 Function(T1_1 f1, [T1_1 f2]);
typedef T3_2 = T1_2 Function(T1_2 f1, [T1_2 f2]);

main() {
  Expect.isTrue(new List<T1>.empty() is List<T1>);
  Expect.runtimeIsType<List<T1>>(new List<T1>.empty());
  Expect.isTrue(new List<T1_1>.empty() is List<T1>);
  Expect.runtimeIsType<List<T1>>(new List<T1_1>.empty());
  Expect.isTrue(new List<T1_2>.empty() is List<T1>);
  Expect.runtimeIsType<List<T1>>(new List<T1_2>.empty());

  Expect.isTrue(new List<T2>.empty() is List<T2>);
  Expect.isFalse(new List<T2_1>.empty() is List<T2>);
  Expect.isFalse(new List<T2_2>.empty() is List<T2>);
  Expect.isFalse(new List<T2_3>.empty() is List<T2>);
  Expect.isFalse(new List<T2_4>.empty() is List<T2>);
  Expect.runtimeIsType<List<T2>>(new List<T2>.empty());
  Expect.runtimeIsNotType<List<T2>>(new List<T2_1>.empty());
  Expect.runtimeIsNotType<List<T2>>(new List<T2_2>.empty());
  Expect.runtimeIsNotType<List<T2>>(new List<T2_3>.empty());
  Expect.runtimeIsNotType<List<T2>>(new List<T2_4>.empty());

  Expect.isTrue(new List<T3>.empty() is List<T3>);
  Expect.isTrue(new List<T3_1>.empty() is List<T3>);
  Expect.isFalse(new List<T3_2>.empty() is List<T3>);
  Expect.runtimeIsType<List<T3>>(new List<T3>.empty());
  Expect.runtimeIsType<List<T3>>(new List<T3_1>.empty());
  Expect.runtimeIsNotType<List<T3>>(new List<T3_2>.empty());
}
