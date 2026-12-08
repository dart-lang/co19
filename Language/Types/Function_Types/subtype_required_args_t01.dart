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
/// @description Checks that this statement is true for function types with a
/// single formal parameter (class, generic, function, Dynamic).
/// @author iefremov
/// @issue 42648

import "../../../Utils/expect.dart";

class A {}
class B extends A {}
class C extends B {}
class D extends C {}

typedef T1 = dynamic Function(B b);
typedef T2 = dynamic Function(C c);
typedef T3 = dynamic Function(int i);
typedef T4 = dynamic Function(dynamic v);
typedef T5 = dynamic Function(Map m);
typedef T6 = dynamic Function(Map<int, num> m);
typedef T7 = dynamic Function(T1 f);
typedef T8 = dynamic Function(Object f);

typedef OkWithF1_1 = dynamic Function(A a);
typedef OkWithF1_2 = dynamic Function(B a);
typedef OkWithF1_3 = dynamic Function(C a);
typedef OkWithF1_4 = dynamic Function(D a);

f1(A a) {}
f2(B a) {}
f3(C a) {}
f4(D a) {}
f5(Object a) {}
f6(a) {}

f10(A a) {}
f11(B a) {}
f12(C a) {}
f13(D a) {}
f14(Object a) {}
f15(a) {}

f20(num n) {}
f21(int i) {}
f22(Object a) {}
f23(a) {}

f30(A a) {}
f31(B a) {}
f32(C a) {}
f33(D a) {}
f34(Object a) {}
f35(a) {}
f36(num n) {}
f37(int i) {}
f38(Map a) {}
f39(Map<List<Map<List, List<int>>>, List> a) {}
f40(List a) {}
f41(T8 a) {}
f42(T7 a) {}

f50(Map m) {}
f51(Map<List, T8> m) {}
f52(Object m) {}
f53(m) {}
f54(Map<List, List> m) {}
f55(Map<int, T8> m) {}

f61(Map<num, num> m) {}
f62(Map<int, int> m) {}
f63(Map m) {}
f64(Object m) {}
f65(m) {}

f71(OkWithF1_1 g) {}
f72(OkWithF1_2 g) {}
f73(OkWithF1_3 g) {}
f74(OkWithF1_4 g) {}

f81(A a) {}
f82(B a) {}
f83(C a) {}
f84(D a) {}
f85(Object a) {}
f86(a) {}
f87(num n) {}
f88(int i) {}
f89(Map a) {}
f90(Map<List<Map<List, List<int>>>, List> a) {}
f91(List a) {}

main() {
  Expect.isTrue(f1 is T1);
  Expect.isTrue(f2 is T1);
  Expect.isFalse(f3 is T1);
  Expect.isFalse(f4 is T1);
  Expect.isTrue(f5 is T1);
  Expect.isTrue(f6 is T1);
  Expect.runtimeIsType<T1>(f1);
  Expect.runtimeIsType<T1>(f2);
  Expect.runtimeIsNotType<T1>(f3);
  Expect.runtimeIsNotType<T1>(f4);
  Expect.runtimeIsType<T1>(f5);
  Expect.runtimeIsType<T1>(f6);

  Expect.isTrue(f10 is T2);
  Expect.isTrue(f11 is T2);
  Expect.isTrue(f12 is T2);
  Expect.isFalse(f13 is T2);
  Expect.isTrue(f14 is T2);
  Expect.isTrue(f15 is T2);
  Expect.runtimeIsType<T2>(f10);
  Expect.runtimeIsType<T2>(f11);
  Expect.runtimeIsType<T2>(f12);
  Expect.runtimeIsNotType<T2>(f13);
  Expect.runtimeIsType<T2>(f14);
  Expect.runtimeIsType<T2>(f15);

  Expect.isTrue(f20 is T3);
  Expect.isTrue(f21 is T3);
  Expect.isTrue(f22 is T3);
  Expect.isTrue(f23 is T3);
  Expect.runtimeIsType<T3>(f20);
  Expect.runtimeIsType<T3>(f21);
  Expect.runtimeIsType<T3>(f22);
  Expect.runtimeIsType<T3>(f23);

  Expect.isFalse(f30 is T4);
  Expect.isFalse(f31 is T4);
  Expect.isFalse(f32 is T4);
  Expect.isFalse(f33 is T4);
  Expect.isFalse(f34 is T4);
  Expect.isTrue(f35 is T4);
  Expect.isFalse(f36 is T4);
  Expect.isFalse(f37 is T4);
  Expect.isFalse(f38 is T4);
  Expect.isFalse(f39 is T4);
  Expect.isFalse(f40 is T4);
  Expect.isFalse(f41 is T4);
  Expect.isFalse(f42 is T4);
  Expect.runtimeIsNotType<T4>(f30);
  Expect.runtimeIsNotType<T4>(f31);
  Expect.runtimeIsNotType<T4>(f32);
  Expect.runtimeIsNotType<T4>(f33);
  Expect.runtimeIsNotType<T4>(f34);
  Expect.runtimeIsType<T4>(f35);
  Expect.runtimeIsNotType<T4>(f36);
  Expect.runtimeIsNotType<T4>(f37);
  Expect.runtimeIsNotType<T4>(f38);
  Expect.runtimeIsNotType<T4>(f39);
  Expect.runtimeIsNotType<T4>(f40);
  Expect.runtimeIsNotType<T4>(f41);
  Expect.runtimeIsNotType<T4>(f42);

  Expect.isTrue(f50 is T5);
  Expect.isFalse(f51 is T5);
  Expect.isTrue(f52 is T5);
  Expect.isTrue(f53 is T5);
  Expect.isFalse(f54 is T5);
  Expect.isFalse(f55 is T5);
  Expect.runtimeIsType<T5>(f50);
  Expect.runtimeIsNotType<T5>(f51);
  Expect.runtimeIsType<T5>(f52);
  Expect.runtimeIsType<T5>(f53);
  Expect.runtimeIsNotType<T5>(f54);
  Expect.runtimeIsNotType<T5>(f55);

  Expect.isTrue(f61 is T6);
  Expect.isFalse(f62 is T6);
  Expect.isTrue(f63 is T6);
  Expect.isTrue(f64 is T6);
  Expect.isTrue(f65 is T6);
  Expect.runtimeIsType<T6>(f61);
  Expect.runtimeIsNotType<T6>(f62);
  Expect.runtimeIsType<T6>(f63);
  Expect.runtimeIsType<T6>(f64);
  Expect.runtimeIsType<T6>(f65);

  Expect.isFalse(f71 is T7);
  Expect.isTrue(f72 is T7);
  Expect.isTrue(f73 is T7);
  Expect.isTrue(f74 is T7);
  Expect.runtimeIsNotType<T7>(f71);
  Expect.runtimeIsType<T7>(f72);
  Expect.runtimeIsType<T7>(f73);
  Expect.runtimeIsType<T7>(f74);

  Expect.isFalse(f81 is T8);
  Expect.isFalse(f82 is T8);
  Expect.isFalse(f83 is T8);
  Expect.isFalse(f84 is T8);
  Expect.isTrue(f85 is T8);
  Expect.isTrue(f86 is T8);
  Expect.isFalse(f87 is T8);
  Expect.isFalse(f88 is T8);
  Expect.isFalse(f89 is T8);
  Expect.isFalse(f90 is T8);
  Expect.isFalse(f91 is T8);
  Expect.runtimeIsNotType<T8>(f81);
  Expect.runtimeIsNotType<T8>(f82);
  Expect.runtimeIsNotType<T8>(f83);
  Expect.runtimeIsNotType<T8>(f84);
  Expect.runtimeIsType<T8>(f85);
  Expect.runtimeIsType<T8>(f86);
  Expect.runtimeIsNotType<T8>(f87);
  Expect.runtimeIsNotType<T8>(f88);
  Expect.runtimeIsNotType<T8>(f89);
  Expect.runtimeIsNotType<T8>(f90);
  Expect.runtimeIsNotType<T8>(f91);
}
