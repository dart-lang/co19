// Copyright (c) 2011, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion The function type (T1, ... Tn, {Tx1 x1, ..., Txk xk}) -> T is a
/// subtype of the function type (S1, ..., Sn, {Sy1 y1, ..., Sym ym }) -> S, if
/// all of the following conditions are met:
/// 1. Either
///    • S is void, Or
///    • T ⇐⇒ S.
/// 2. ∀i ∈ 1..n, Ti ⇐⇒ Si .
/// 3. k ≥ m and yi ∈ {x1, ..., xk }, i ∈ 1..m.
/// 4. For all yi ∈ {y1, ..., ym }, yi = xj ⇒ Tj ⇐⇒ Si.
/// @description Checks that this statement is true for functions with a single
/// named optional parameter (class, generic, function, dynamic).
/// @author rodionov

import "../../../Utils/expect.dart";

class A {}
class B implements A {}
class C implements B {}
class D implements C {}

typedef T1 = dynamic Function({B? a});
typedef T2 = dynamic Function({C? c});
typedef T3 = dynamic Function({int? i});
typedef T4 = dynamic Function({dynamic v});
typedef T5 = dynamic Function({Map? m});
typedef T6 = dynamic Function({Map<int, num>? m});
typedef T7 = dynamic Function({T1? f});
typedef T8 = dynamic Function({Object? a});

typedef OkWithT1_1 = dynamic Function({A? a});
typedef OkWithT1_2 = dynamic Function({B? a});
typedef OkWithT1_3 = dynamic Function({C? a});
typedef OkWithT1_4 = dynamic Function({D? a});

main() {
  Expect.isTrue(({A? a}) {} is T1);
  Expect.isTrue(({B? a}) {} is T1);
  Expect.isFalse(({C? a}) {} is T1);
  Expect.isFalse(({D? a}) {} is T1);
  Expect.isTrue(({Object? a}) {} is T1);
  Expect.isTrue(({a}) {} is T1);
  Expect.runtimeIsType<T1>(({A? a}) {});
  Expect.runtimeIsType<T1>(({B? a}) {});
  Expect.runtimeIsNotType<T1>(({C? a}) {});
  Expect.runtimeIsNotType<T1>(({D? a}) {});
  Expect.runtimeIsType<T1>(({Object? a}) {});
  Expect.runtimeIsType<T1>(({a}) {});

  Expect.isTrue(({A? c}) {} is T2);
  Expect.isTrue(({B? c}) {} is T2);
  Expect.isTrue(({C? c}) {} is T2);
  Expect.isFalse(({D? c}) {} is T2);
  Expect.isTrue(({Object? c}) {} is T2);
  Expect.isTrue(({c}) {} is T2);
  Expect.runtimeIsType<T2>(({A? c}) {});
  Expect.runtimeIsType<T2>(({B? c}) {});
  Expect.runtimeIsType<T2>(({C? c}) {});
  Expect.runtimeIsNotType<T2>(({D? c}) {});
  Expect.runtimeIsType<T2>(({Object? c}) {});
  Expect.runtimeIsType<T2>(({c}) {});

  Expect.isTrue(({num? i}) {} is T3);
  Expect.isTrue(({int? i}) {} is T3);
  Expect.isTrue(({Object? i}) {} is T3);
  Expect.isTrue(({i}) {} is T3);
  Expect.runtimeIsType<T3>(({num? i}) {});
  Expect.runtimeIsType<T3>(({int? i}) {});
  Expect.runtimeIsType<T3>(({Object? i}) {});
  Expect.runtimeIsType<T3>(({i}) {});

  Expect.isFalse(({A? v}) {} is T4);
  Expect.runtimeIsNotType<T4>(({A? v}) {});
  Expect.isFalse(({B? v}) {} is T4);
  Expect.runtimeIsNotType<T4>(({B? v}) {});
  Expect.isFalse(({C? v}) {} is T4);
  Expect.runtimeIsNotType<T4>(({C? v}) {});
  Expect.isFalse(({D? v}) {} is T4);
  Expect.runtimeIsNotType<T4>(({D? v}) {});
  Expect.isTrue(({Object? v}) {} is T4);
  Expect.runtimeIsType<T4>(({Object? v}) {});
  Expect.isTrue(({v}) {} is T4);
  Expect.runtimeIsType<T4>(({v}) {});
  Expect.isFalse(({num? v}) {} is T4);
  Expect.runtimeIsNotType<T4>(({num? v}) {});
  Expect.isFalse(({int? v}) {} is T4);
  Expect.runtimeIsNotType<T4>(({int? v}) {});
  Expect.isFalse(({Map? v}) {} is T4);
  Expect.runtimeIsNotType<T4>(({Map? v}) {});
  Expect.isFalse(({Map<List<Map<List, List<int>>>, List>? v}) {} is T4);
  Expect.runtimeIsNotType<T4>(({Map<List<Map<List, List<int>>>, List>? v}) {});
  Expect.isFalse(({List? v}) {} is T4);
  Expect.runtimeIsNotType<T4>(({List? v}) {});
  Expect.isFalse(({T8? v}) {} is T4);
  Expect.runtimeIsNotType<T4>(({T8? v}) {});
  Expect.isFalse(({T7? v}) {} is T4);
  Expect.runtimeIsNotType<T4>(({T7? v}) {});

  Expect.isTrue(({Map? m}) {} is T5);
  Expect.runtimeIsType<T5>(({Map? m}) {});
  Expect.isFalse(({Map<List, T8>? m}) {} is T5);
  Expect.runtimeIsNotType<T5>(({Map<List, T8>? m}) {});
  Expect.isTrue(({Object? m}) {} is T5);
  Expect.runtimeIsType<T5>(({Object? m}) {});
  Expect.isTrue(({m}) {} is T5);
  Expect.runtimeIsType<T5>(({m}) {});
  Expect.isFalse(({Map<List, List>? m}) {} is T5);
  Expect.runtimeIsNotType<T5>(({Map<List, List>? m}) {});
  Expect.isFalse(({Map<int, T8>? m}) {} is T5);
  Expect.runtimeIsNotType<T5>(({Map<int, T8>? m}) {});

  Expect.isTrue(({Map<num, num>? m}) {} is T6);
  Expect.runtimeIsType<T6>(({Map<num, num>? m}) {});
  Expect.isFalse(({Map<int, int>? m}) {} is T6);
  Expect.runtimeIsNotType<T6>(({Map<int, int>? m}) {});
  Expect.isTrue(({Map? m}) {} is T6);
  Expect.runtimeIsType<T6>(({Map? m}) {});
  Expect.isTrue(({Object? m}) {} is T6);
  Expect.runtimeIsType<T6>(({Object? m}) {});
  Expect.isTrue(({m}) {} is T6);
  Expect.runtimeIsType<T6>(({m}) {});

  Expect.isFalse(({OkWithT1_1? f}) {} is T7);
  Expect.isTrue(({OkWithT1_2? f}) {} is T7);
  Expect.isTrue(({OkWithT1_3? f}) {} is T7);
  Expect.isTrue(({OkWithT1_4? f}) {} is T7);
  Expect.runtimeIsNotType<T7>(({OkWithT1_1? f}) {});
  Expect.runtimeIsType<T7>(({OkWithT1_2? f}) {});
  Expect.runtimeIsType<T7>(({OkWithT1_3? f}) {});
  Expect.runtimeIsType<T7>(({OkWithT1_4? f}) {});

  Expect.isFalse(({A? a}) {} is T8);
  Expect.runtimeIsNotType<T8>(({A? a}) {});
  Expect.isFalse(({B? a}) {} is T8);
  Expect.runtimeIsNotType<T8>(({B? a}) {});
  Expect.isFalse(({C? a}) {} is T8);
  Expect.runtimeIsNotType<T8>(({C? a}) {});
  Expect.isFalse(({D? a}) {} is T8);
  Expect.runtimeIsNotType<T8>(({D? a}) {});
  Expect.isTrue(({Object? a}) {} is T8);
  Expect.runtimeIsType<T8>(({Object? a}) {});
  Expect.isTrue(({a}) {} is T8);
  Expect.runtimeIsType<T8>(({a}) {});
  Expect.isFalse(({num? a}) {} is T8);
  Expect.runtimeIsNotType<T8>(({num? a}) {});
  Expect.isFalse(({int? a}) {} is T8);
  Expect.runtimeIsNotType<T8>(({int? a}) {});
  Expect.isFalse(({Map? a}) {} is T8);
  Expect.runtimeIsNotType<T8>(({Map? a}) {});
  Expect.isFalse(({Map<List<Map<List, List<int>>>, List>? a}) {} is T8);
  Expect.runtimeIsNotType<T8>(({Map<List<Map<List, List<int>>>, List>? a}) {});
  Expect.isFalse(({List? a}) {} is T8);
  Expect.runtimeIsNotType<T8>(({List? a}) {});
}
