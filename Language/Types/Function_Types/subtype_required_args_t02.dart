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
/// @description Checks that this statement is true for function types with
/// several formal parameters (class, generic, function, Dynamic).
/// @author iefremov

import "../../../Utils/expect.dart";

class A {}
class A1 {}
class A2 {}
class B implements A, A1, A2 {}
class C implements B {}
class D implements C {}

class G<T, S, U, W> {}

typedef ClassesFunc = dynamic Function(A a, B b, C c, D d);
typedef GenericsFunc = dynamic Function(
  Map<num, int> m,
  List<List<B>> l,
  G<A, B, C, D> g,
);
typedef DynamicFunc = dynamic Function(
  dynamic x,
  dynamic y,
  dynamic z,
  dynamic v,
);
typedef FuncFunc = dynamic Function(
  ClassesFunc f1,
  GenericsFunc f2,
  DynamicFunc f3,
);
typedef MixFunc = dynamic Function(dynamic x, B b, G<A, B, C, D> g, FuncFunc f);

typedef OkWithClassesFunc_1 = dynamic Function(A a, A1 b, A1 c, A1 d);
typedef OkWithClassesFunc_2 = dynamic Function(D a, D b, D c, D d);

typedef OkWithGenericsFunc_1 = dynamic Function(
  Map<num, num> m,
  List<List<A1>> l,
  G<A, A1, A1, A1> g,
);
typedef OkWithGenericsFunc_2 = dynamic Function(
  Map<int, int> m,
  List<List<D>> l,
  G<D, D, D, D> g,
);

typedef OkWithDynamicFunc_1 = dynamic Function(A x, G g, MixFunc f, dynamic z);
typedef OkWithDynamicFunc_2 = dynamic Function(
  int x,
  bool g,
  List<Map> f,
  ClassesFunc z,
);

f1(D d, B b, C c, A a) {}
f2(A d, A b, A c, A a) {}
f3(D d, A1 b, A1 c, A1 a) {}
f4(D d, A2 b, A2 c, A2 a) {}
f5(D d, D b, D c, D a) {}
f6(d, b, c, a) {}
f7(Object d, Object b, Object c, Object a) {}

f11(Map<num, num> m, List<List<A1>> l, G<A, A1, A1, A1> g) {}
f12(Map<int, int> m, List<List<D>> l, G<D, D, D, D> g) {}
f13(m, l, g) {}
f14(Object m, Object l, Object g) {}

f21(A x, G g, MixFunc d, z) {}
f22(int x, bool g, List<Map> d, ClassesFunc z) {}

f31(OkWithClassesFunc_1 a, OkWithGenericsFunc_1 b, OkWithDynamicFunc_1 c) {}
f32(OkWithClassesFunc_2 a, OkWithGenericsFunc_2 b, OkWithDynamicFunc_2 c) {}

main() {
  Expect.isFalse(f1 is ClassesFunc);
  Expect.isTrue(f2 is ClassesFunc);
  Expect.isFalse(f3 is ClassesFunc);
  Expect.isFalse(f4 is ClassesFunc);
  Expect.isFalse(f5 is ClassesFunc);
  Expect.isTrue(f6 is ClassesFunc);
  Expect.isTrue(f7 is ClassesFunc);
  Expect.runtimeIsNotType<ClassesFunc>(f1);
  Expect.runtimeIsType<ClassesFunc>(f2);
  Expect.runtimeIsNotType<ClassesFunc>(f3);
  Expect.runtimeIsNotType<ClassesFunc>(f4);
  Expect.runtimeIsNotType<ClassesFunc>(f5);
  Expect.runtimeIsType<ClassesFunc>(f6);
  Expect.runtimeIsType<ClassesFunc>(f7);

  Expect.isTrue(f11 is GenericsFunc);
  Expect.isFalse(f12 is GenericsFunc);
  Expect.isTrue(f13 is GenericsFunc);
  Expect.isTrue(f14 is GenericsFunc);
  Expect.runtimeIsType<GenericsFunc>(f11);
  Expect.runtimeIsNotType<GenericsFunc>(f12);
  Expect.runtimeIsType<GenericsFunc>(f13);
  Expect.runtimeIsType<GenericsFunc>(f14);

  Expect.isFalse(f21 is DynamicFunc);
  Expect.isFalse(f22 is DynamicFunc);
  Expect.runtimeIsNotType<DynamicFunc>(f21);
  Expect.runtimeIsNotType<DynamicFunc>(f22);

  Expect.isFalse(f31 is FuncFunc);
  Expect.isTrue(f32 is FuncFunc);
  Expect.runtimeIsNotType<FuncFunc>(f31);
  Expect.runtimeIsType<FuncFunc>(f32);
}
