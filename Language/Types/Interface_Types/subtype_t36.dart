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
/// @description Checks that two generic types are not assignable even if just
/// one type argument is not assignable. Using complex function types as type
/// arguments.
/// @author iefremov

class I {}
class J extends I {}
class K extends J {}
class C implements K {}

typedef ComplexFunction_t1 = Map<List, List<Map<num, List>>> Function();
typedef T1_1 = dynamic Function();
typedef T1_2 = Map<List<int>, List> Function();
typedef T1_3 = Map<List<int>, List<Map>> Function();
typedef T1_4 =
    Map<
      List<ComplexFunction_t1>,
      List<Map<int, List<Map<ComplexFunction_t1, ComplexFunction_t2>>>>
    >
    Function();

// Not assignable to ComplexFunction_t1.
typedef BadFunction = dynamic Function(int x);

typedef ComplexFunction_t2 =
    ComplexFunction_t1 Function(ComplexFunction_t1 f1, ComplexFunction_t1 f2);
// Not assignable to ComplexFunction_t2 because of BadFunction.
typedef T2_1 = T1_1 Function(T1_2 f1, BadFunction f2);

typedef TypeParameter1 =
    K Function(J j, ComplexFunction_t1 f1, [num i, ComplexFunction_t2 f2]);
//  <=>        <=>  <=>                     <=>    <=/=>
typedef TypeParameter2 =
    C Function(K j, T1_4 f1,               [int i, T2_1 f2]);


class Generic<G> {}

Generic<TypeParameter2> f() => new Generic<TypeParameter2>();

main() {
  Generic<TypeParameter1> g = f();
//                            ^
// [analyzer] unspecified
// [cfe] unspecified
}
