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
/// @description Checks that this statement is true even if the subtype function
/// type has more named optional parameters than the supertype as long it's a
/// superset of the supertype's named optional parameters.
/// This test is like A03/t03, but the order of named parameters is not altered.
/// @author kaigorodov

import "../../../Utils/expect.dart";

class A {}

class A1 {}

class A2 {}

class B implements A, A1, A2 {}

class C implements B {}

class D implements C {}

class G<T, S, U, W> {}

typedef ClassesFunc = dynamic Function(A aa, {A? a, B? b, C? c, D? d});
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

typedef OkWithClassesFunc = dynamic Function(A aa, {D? a, D? b, D? c, D? d});
typedef OkWithGenericsFunc = dynamic Function({
  Map<int, int>? m,
  List<List<D>>? l,
  G<D, D, D, D>? g,
});
typedef OkWithDynamicFunc = dynamic Function({
  int? x,
  bool? y,
  List<Map>? z,
  ClassesFunc? v,
});

main() {
  Expect.isTrue((dynamic vv, {A? a, B? b, C? c, D? d, Map? xxx, Object? xxxx}) {}
      is ClassesFunc);
  Expect.runtimeIsType<ClassesFunc>(
      (dynamic vv, {A? a, B? b, C? c, D? d, Map? xxx, Object? xxxx}) {});

  Expect.isTrue(({Map<num, int>? m, List<List<B>>? l, G<A, B, C, D>? g}) {}
      is GenericsFunc);
  Expect.runtimeIsType<GenericsFunc>(
      ({Map<num, int>? m, List<List<B>>? l, G<A, B, C, D>? g}) {});

  Expect.isFalse((
      {A? x,
      G? y,
      MixFunc? z,
      dynamic v,
      Object? xx,
      List<Map<int, MixFunc>>? xxx,
      MixFunc? xxxx}) {} is DynamicFunc);
  Expect.runtimeIsNotType<DynamicFunc>((
      {A? x,
        G? y,
        MixFunc? z,
        dynamic v,
        Object? xx,
        List<Map<int, MixFunc>>? xxx,
        MixFunc? xxxx}) {});

  Expect.isTrue((
      {OkWithClassesFunc? f1,
      OkWithGenericsFunc? f2,
      OkWithDynamicFunc? f3,
      MixFunc? xx}) {} is FuncFunc);
  Expect.runtimeIsType<FuncFunc>((
      {OkWithClassesFunc? f1,
        OkWithGenericsFunc? f2,
        OkWithDynamicFunc? f3,
        MixFunc? xx}) {});
}
