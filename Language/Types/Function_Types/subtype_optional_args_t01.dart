// Copyright (c) 2011, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A function type (T1,...Tk,[Tk+1,...,Tn+m]) -> T is a subtype of
/// the function type (S1,...,Sk+j,[Sk+j+1,...,Sn]) -> S, if all of the following
/// conditions are met:
/// 1. Either
///    • S is void, or
///    • T <=> S.
/// 2. ∀i ∈ 1..n, Ti ⇐⇒ Si.
///
/// @description Checks that this statement is true for functions with a single
/// positional optional parameter (class, generic, function, Dynamic).
/// @author iefremov

import "../../../Utils/expect.dart";

class A {}
class B implements A {}
class C implements B {}
class D implements C {}

typedef T1 = dynamic Function([B? a]);
typedef T2 = dynamic Function([C? c]);
typedef T3 = dynamic Function([int? i]);
typedef T4 = dynamic Function([dynamic v]);
typedef T5 = dynamic Function([Map? m]);
typedef T6 = dynamic Function([Map<int, num>? m]);
typedef T7 = dynamic Function([T1? f]);
typedef T8 = dynamic Function([Object? a]);

typedef OkWithT1_1 = dynamic Function([A? a]);
typedef OkWithT1_2 = dynamic Function([B? a]);
typedef OkWithT1_3 = dynamic Function([C? a]);
typedef OkWithT1_4 = dynamic Function([D? a]);

main() {
  Expect.isTrue(([A? a]) {} is T1);
  Expect.isTrue(([B? a]) {} is T1);
  Expect.isFalse(([C? a]) {} is T1);
  Expect.isFalse(([D? a]) {} is T1);
  Expect.isTrue(([Object? a]) {} is T1);
  Expect.isTrue(([a]) {} is T1);
  Expect.runtimeIsType<T1>(([A? a]) {});
  Expect.runtimeIsType<T1>(([B? a]) {});
  Expect.runtimeIsNotType<T1>(([C? a]) {});
  Expect.runtimeIsNotType<T1>(([D? a]) {});
  Expect.runtimeIsType<T1>(([Object? a]) {});
  Expect.runtimeIsType<T1>(([a]) {});

  Expect.isTrue(([A? c]) {} is T2);
  Expect.isTrue(([B? c]) {} is T2);
  Expect.isTrue(([C? c]) {} is T2);
  Expect.isFalse(([D? c]) {} is T2);
  Expect.isTrue(([Object? c]) {} is T2);
  Expect.isTrue(([c]) {} is T2);
  Expect.runtimeIsType<T2>(([A? a]) {});
  Expect.runtimeIsType<T2>(([B? a]) {});
  Expect.runtimeIsType<T2>(([C? a]) {});
  Expect.runtimeIsNotType<T2>(([D? a]) {});
  Expect.runtimeIsType<T2>(([Object? a]) {});
  Expect.runtimeIsType<T2>(([a]) {});

  Expect.isTrue(([num? i]) {} is T3);
  Expect.isTrue(([int? i]) {} is T3);
  Expect.isTrue(([Object? i]) {} is T3);
  Expect.isTrue(([i]) {} is T3);
  Expect.runtimeIsType<T3>(([num? a]) {});
  Expect.runtimeIsType<T3>(([int? a]) {});
  Expect.runtimeIsType<T3>(([Object? a]) {});
  Expect.runtimeIsType<T3>(([a]) {});

  Expect.isFalse(([A? v]) {} is T4);
  Expect.isFalse(([B? v]) {} is T4);
  Expect.isFalse(([C? v]) {} is T4);
  Expect.isFalse(([D? v]) {} is T4);
  Expect.isTrue(([Object? v]) {} is T4);
  Expect.isTrue(([v]) {} is T4);
  Expect.isFalse(([num? v]) {} is T4);
  Expect.isFalse(([int? v]) {} is T4);
  Expect.isFalse(([Map? v]) {} is T4);
  Expect.isFalse(([Map<List<Map<List, List<int>>>, List>? v]) {} is T4);
  Expect.isFalse(([List? v]) {} is T4);
  Expect.isFalse(([T8? v]) {} is T4);
  Expect.isFalse(([T7? v]) {} is T4);
  Expect.runtimeIsNotType<T4>(([A? a]) {});
  Expect.runtimeIsNotType<T4>(([B? a]) {});
  Expect.runtimeIsNotType<T4>(([C? a]) {});
  Expect.runtimeIsNotType<T4>(([D? a]) {});
  Expect.runtimeIsType<T4>(([Object? a]) {});
  Expect.runtimeIsType<T4>(([a]) {});
  Expect.runtimeIsNotType<T4>(([num? a]) {});
  Expect.runtimeIsNotType<T4>(([int? a]) {});
  Expect.runtimeIsNotType<T4>(([Map? a]) {});
  Expect.runtimeIsNotType<T4>(([Map<List<Map<List, List<int>>>, List>? v]) {});
  Expect.runtimeIsNotType<T4>(([List? a]) {});
  Expect.runtimeIsNotType<T4>(([T8? a]) {});
  Expect.runtimeIsNotType<T4>(([T7? a]) {});

  Expect.isTrue(([Map? m]) {} is T5);
  Expect.isFalse(([Map<List, T8>? m]) {} is T5);
  Expect.isTrue(([Object? m]) {} is T5);
  Expect.isTrue(([m]) {} is T5);
  Expect.isFalse(([Map<List, List>? m]) {} is T5);
  Expect.isFalse(([Map<int, T8>? m]) {} is T5);
  Expect.runtimeIsType<T5>(([Map? a]) {});
  Expect.runtimeIsNotType<T5>(([Map<List, T8>? a]) {});
  Expect.runtimeIsType<T5>(([Object? a]) {});
  Expect.runtimeIsType<T5>(([a]) {});
  Expect.runtimeIsNotType<T5>(([Map<List, List>? a]) {});
  Expect.runtimeIsNotType<T5>(([Map<int, T8>? a]) {});

  Expect.isTrue(([Map<num, num>? m]) {} is T6);
  Expect.isFalse(([Map<int, int>? m]) {} is T6);
  Expect.isTrue(([Map? m]) {} is T6);
  Expect.isTrue(([Object? m]) {} is T6);
  Expect.isTrue(([m]) {} is T6);

  Expect.isFalse(([OkWithT1_1? f]) {} is T7);
  Expect.isTrue(([OkWithT1_2? f]) {} is T7);
  Expect.isTrue(([OkWithT1_3? f]) {} is T7);
  Expect.isTrue(([OkWithT1_4? f]) {} is T7);

  Expect.isFalse(([A? a]) {} is T8);
  Expect.isFalse(([B? a]) {} is T8);
  Expect.isFalse(([C? a]) {} is T8);
  Expect.isFalse(([D? a]) {} is T8);
  Expect.isTrue(([Object? a]) {} is T8);
  Expect.isTrue(([a]) {} is T8);
  Expect.isFalse(([num? a]) {} is T8);
  Expect.isFalse(([int? a]) {} is T8);
  Expect.isFalse(([Map? a]) {} is T8);
  Expect.isFalse(([Map<List<Map<List, List<int>>>, List>? a]) {} is T8);
  Expect.isFalse(([List? a]) {} is T8);
  Expect.runtimeIsNotType<T8>(([A? a]) {});
  Expect.runtimeIsNotType<T8>(([B? a]) {});
  Expect.runtimeIsNotType<T8>(([C? a]) {});
  Expect.runtimeIsNotType<T8>(([D? a]) {});
  Expect.runtimeIsType<T8>(([Object? a]) {});
  Expect.runtimeIsType<T8>(([a]) {});
  Expect.runtimeIsNotType<T8>(([num? a]) {});
  Expect.runtimeIsNotType<T8>(([int? a]) {});
  Expect.runtimeIsNotType<T8>(([Map? a]) {});
  Expect.runtimeIsNotType<T8>(([Map<List<Map<List, List<int>>>, List>? v]) {});
  Expect.runtimeIsNotType<T8>(([List? a]) {});
}
