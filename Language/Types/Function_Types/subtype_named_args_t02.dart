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
///
/// @description Checks that this statement is true for functions with several
/// named optional parameters (class, generic, function, Dynamic).
/// @author rodionov

import "../../../Utils/expect.dart";

class A {}

class A1 {}

class A2 {}

class B implements A, A1, A2 {}

class C implements B {}

class D implements C {}

class G<T, S, U, W> {}

typedef ClassesFunc = dynamic Function({A? a, B? b, C? c, D? d});
typedef GenericsFunc = dynamic Function({
  Map<num, int>? m,
  List<List<B>>? l,
  G<A, B, C, D>? g,
});
typedef DynamicFunc = dynamic Function({
  dynamic x,
  dynamic y,
  dynamic z,
  dynamic v,
});
typedef FuncFunc = dynamic Function({
  ClassesFunc? f1,
  GenericsFunc? f2,
  DynamicFunc? f3,
});
typedef MixFunc = dynamic Function({
  dynamic x,
  B? b,
  G<A, B, C, D>? g,
  FuncFunc? f,
});

typedef OkWithClassesFunc_1 = dynamic Function({A? a, A1? b, A1? c, A1? d});
typedef OkWithClassesFunc_2 = dynamic Function({D? a, D? b, D? c, D? d});

typedef OkWithGenericsFunc_1 = dynamic Function({
  Map<num, num>? m,
  List<List<A1>>? l,
  G<A, A1, A1, A1>? g,
});
typedef OkWithGenericsFunc_2 = dynamic Function({
  Map<int, int>? m,
  List<List<D>>? l,
  G<D, D, D, D>? g,
});

typedef OkWithDynamicFunc_1 = dynamic Function({
  A? x,
  G? y,
  MixFunc z,
  dynamic v,
});
typedef OkWithDynamicFunc_2 = dynamic Function({
  int? x,
  bool y,
  List<Map>? z,
  ClassesFunc? v,
});

main() {
  Expect.isFalse(({D? a, B? b, C? c, A? d}) {} is ClassesFunc);
  Expect.isTrue(({A? a, A? b, A? c, A? d}) {} is ClassesFunc);
  Expect.isFalse(({D? a, A1? b, A1? c, A1? d}) {} is ClassesFunc);
  Expect.isFalse(({D? a, A2? b, A2? c, A2? d}) {} is ClassesFunc);
  Expect.isFalse(({D? a, D? b, D? c, D? d}) {} is ClassesFunc);
  Expect.isTrue(({a, b, c, d}) {} is ClassesFunc);
  Expect.isTrue(
      ({Object? a, Object? b, Object? c, Object? d}) {} is ClassesFunc);
  Expect.runtimeIsNotType<ClassesFunc>(({D? a, B? b, C? c, A? d}) {});
  Expect.runtimeIsType<ClassesFunc>(({A? a, A? b, A? c, A? d}) {});
  Expect.runtimeIsNotType<ClassesFunc>(({D? a, A1? b, A1? c, A1? d}) {});
  Expect.runtimeIsNotType<ClassesFunc>(({D? a, A2? b, A2? c, A2? d}) {});
  Expect.runtimeIsNotType<ClassesFunc>(({D? a, D? b, D? c, D? d}) {});
  Expect.runtimeIsType<ClassesFunc>(({a, b, c, d}) {});
  Expect.runtimeIsType<ClassesFunc>(
      ({Object? a, Object? b, Object? c, Object? d}) {});

  Expect.isTrue(({Map<num, num>? m, List<List<A1>>? l, G<A, A1, A1, A1>? g}) {}
      is GenericsFunc);
  Expect.isFalse(({Map<int, int>? m, List<List<D>>? l, G<D, D, D, D>? g}) {}
      is GenericsFunc);
  Expect.isTrue(({m, l, g}) {} is GenericsFunc);
  Expect.isTrue(({Object? m, Object? l, Object? g}) {} is GenericsFunc);
  Expect.runtimeIsType<GenericsFunc>(
      ({Map<num, num>? m, List<List<A1>>? l, G<A, A1, A1, A1>? g}) {});
  Expect.runtimeIsNotType<GenericsFunc>(
      ({Map<int, int>? m, List<List<D>>? l, G<D, D, D, D>? g}) {});
  Expect.runtimeIsType<GenericsFunc>(({m, l, g}) {});
  Expect.runtimeIsType<GenericsFunc>(({Object? m, Object? l, Object? g}) {});

  Expect.isFalse(({A? x, G? y, MixFunc? z, v}) {} is DynamicFunc);
  Expect.isFalse(
      ({int? x, bool? y, List<Map>? z, ClassesFunc? v}) {} is DynamicFunc);
  Expect.runtimeIsNotType<DynamicFunc>(({A? x, G? y, MixFunc? z, v}) {});
  Expect.runtimeIsNotType<DynamicFunc>(
      ({int? x, bool? y, List<Map>? z, ClassesFunc? v}) {});

  Expect.isFalse((
      {OkWithClassesFunc_1? f1,
      OkWithGenericsFunc_1? f2,
      OkWithDynamicFunc_1? f3}) {} is FuncFunc);
  Expect.isTrue((
      {OkWithClassesFunc_2? f1,
      OkWithGenericsFunc_2? f2,
      OkWithDynamicFunc_2? f3}) {} is FuncFunc);
  Expect.runtimeIsNotType<FuncFunc>((
      {OkWithClassesFunc_1? f1,
      OkWithGenericsFunc_1? f2,
      OkWithDynamicFunc_1? f3}) {});
  Expect.runtimeIsType<FuncFunc>((
      {OkWithClassesFunc_2? f1,
      OkWithGenericsFunc_2? f2,
      OkWithDynamicFunc_2? f3}) {});
}
