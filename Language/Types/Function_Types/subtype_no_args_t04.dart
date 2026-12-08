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
/// @description Checks that this statement is true for function types with no
/// arguments: S is some generic, T is some other type assignable to S.
/// @author iefremov

import "../../../Utils/expect.dart";

typedef T1 = dynamic Function();
typedef T2 = void Function();
typedef T3 = int? Function();
typedef T4 = String? Function();
typedef T5 = double? Function();
typedef T6 = Object? Function();
typedef T7 = T1? Function();
typedef T8 = List? Function();
typedef T9 = List<int>? Function();
typedef T10 = Map<int, List<List<List>>>? Function();
typedef T11 = T10? Function();
typedef T12 = T11? Function();
typedef T13 = num? Function();
typedef T14 = List<B>? Function();
typedef T15 = Map? Function();
typedef T16 = Map<num, Object>? Function();

class A {}
class B extends A {}
class C extends B {}
class D extends C {}

  //() -> T is () -> List
List? f1() {}
List<int>? f2() {}
List<double>? f3() {}
List<Object>? f4() {}
List<String>? f5() {}
List<Map<int, Map>>? f6() {}
List<Map<int, T8>>? f7() {}
List<Map<T8, T8>>? f8() {}
List<T8>? f9() {}
  //() -> T is () -> List<int>
List? f10() {}
List<int>? f11() {}
List<Object>? f12() {}
  //() -> T is () -> List<B>
List? f13() {}
List<Object>? f14() {}
List<A>? f15() {}
List<B>? f16() {}
List<C>? f17() {}
List<D>? f18() {}
  //() -> T is () -> Map
Map? f19() {}
Map<Object, Object>? f20() {}
Map<Object, int>? f21() {}
Map<int, Object>? f22() {}
Map<int, int>? f23() {}
Map<int, List<int>>? f24() {}
Map<List<int>, List<int>>? f25() {}
Map<List<int>, T15>? f26() {}
Map<T15, T15>? f27() {}
Map<T15, T14>? f28() {}
  //() -> T is () -> Map<num, Object>
Map<num, Object>? f29() {}
Map<int, Object>? f30() {}
Map<double, Object>? f31() {}
Map<double, int>? f32() {}
Map<double, num>? f33() {}
Map<int, A>? f34() {}
Map<num, B>? f35() {}
Map<num, List>? f36() {}
Map<num, Map>? f37() {}
Map<num, Map<int, int>>? f38() {}
Map<num, Map<List, List<int>>>? f39() {}

main() {
  //() -> T is () -> List
  Expect.isTrue(f1 is T8);
  Expect.isTrue(f2 is T8);
  Expect.isTrue(f3 is T8);
  Expect.isTrue(f4 is T8);
  Expect.isTrue(f5 is T8);
  Expect.isTrue(f6 is T8);
  Expect.isTrue(f7 is T8);
  Expect.isTrue(f8 is T8);
  Expect.isTrue(f9 is T8);
  Expect.runtimeIsType<T8>(f1);
  Expect.runtimeIsType<T8>(f2);
  Expect.runtimeIsType<T8>(f3);
  Expect.runtimeIsType<T8>(f4);
  Expect.runtimeIsType<T8>(f5);
  Expect.runtimeIsType<T8>(f6);
  Expect.runtimeIsType<T8>(f7);
  Expect.runtimeIsType<T8>(f8);
  Expect.runtimeIsType<T8>(f9);

  //() -> T is () -> List<int>
  Expect.isFalse(f10 is T9);
  Expect.isTrue(f11 is T9);
  Expect.isFalse(f12 is T9);
  Expect.runtimeIsNotType<T9>(f10);
  Expect.runtimeIsType<T9>(f11);
  Expect.runtimeIsNotType<T9>(f12);

  //() -> T is () -> List<B>
  Expect.isFalse(f13 is T14);
  Expect.isFalse(f14 is T14);
  Expect.isFalse(f15 is T14);
  Expect.isTrue(f16 is T14);
  Expect.isTrue(f17 is T14);
  Expect.isTrue(f18 is T14);
  Expect.runtimeIsNotType<T14>(f13);
  Expect.runtimeIsNotType<T14>(f14);
  Expect.runtimeIsNotType<T14>(f15);
  Expect.runtimeIsType<T14>(f16);
  Expect.runtimeIsType<T14>(f17);
  Expect.runtimeIsType<T14>(f18);

  //() -> T is () -> Map
  Expect.isTrue(f19 is T15);
  Expect.isTrue(f20 is T15);
  Expect.isTrue(f21 is T15);
  Expect.isTrue(f22 is T15);
  Expect.isTrue(f23 is T15);
  Expect.isTrue(f24 is T15);
  Expect.isTrue(f25 is T15);
  Expect.isTrue(f26 is T15);
  Expect.isTrue(f27 is T15);
  Expect.isTrue(f28 is T15);
  Expect.runtimeIsType<T15>(f19);
  Expect.runtimeIsType<T15>(f20);
  Expect.runtimeIsType<T15>(f21);
  Expect.runtimeIsType<T15>(f22);
  Expect.runtimeIsType<T15>(f23);
  Expect.runtimeIsType<T15>(f24);
  Expect.runtimeIsType<T15>(f25);
  Expect.runtimeIsType<T15>(f26);
  Expect.runtimeIsType<T15>(f27);
  Expect.runtimeIsType<T15>(f28);

  //() -> T is () -> Map<num, Object>
  Expect.isTrue(f29 is T16);
  Expect.isTrue(f30 is T16);
  Expect.isTrue(f31 is T16);
  Expect.isTrue(f32 is T16);
  Expect.isTrue(f33 is T16);
  Expect.isTrue(f34 is T16);
  Expect.isTrue(f35 is T16);
  Expect.isTrue(f36 is T16);
  Expect.isTrue(f37 is T16);
  Expect.isTrue(f38 is T16);
  Expect.isTrue(f39 is T16);
  Expect.runtimeIsType<T16>(f29);
  Expect.runtimeIsType<T16>(f30);
  Expect.runtimeIsType<T16>(f31);
  Expect.runtimeIsType<T16>(f32);
  Expect.runtimeIsType<T16>(f33);
  Expect.runtimeIsType<T16>(f34);
  Expect.runtimeIsType<T16>(f35);
  Expect.runtimeIsType<T16>(f36);
  Expect.runtimeIsType<T16>(f37);
  Expect.runtimeIsType<T16>(f38);
  Expect.runtimeIsType<T16>(f39);
}
