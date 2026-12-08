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
/// @description Checks that this statement is true even if the subtype function
/// type has more positional optional parameters than the supertype as long as the
/// supertype's positional optional parameters match the beginning of the list of
/// subtype's positional optional parameters.
/// @author iefremov

import "../../../Utils/expect.dart";

class A {}

class A1 {}

class A2 {}

class B implements A, A1, A2 {}

class C implements B {}

class D implements C {}

class G<T, S, U, W> {}

typedef ClassesFunc = dynamic Function(A aa, [A? a, B? b, C? c, D? d]);
typedef GenericsFunc = dynamic Function([
  Map<num, int>? m,
  List<List<B>>? l,
  G<A, B, C, D>? g,
]);
typedef DynamicFunc = dynamic Function([
  dynamic x,
  dynamic y,
  dynamic z,
  dynamic v,
]);
typedef FuncFunc = dynamic Function([
  ClassesFunc? f1,
  GenericsFunc? f2,
  DynamicFunc? f3,
]);
typedef MixFunc = dynamic Function([
  dynamic x,
  B? b,
  G<A, B, C, D>? g,
  FuncFunc? f,
]);

typedef OkWithClassesFunc_1 = dynamic Function(
  A aa, [
  A? a,
  A1? b,
  A1? c,
  A1? d,
]);
typedef OkWithClassesFunc_2 = dynamic Function(A aa, [D? a, D? b, D? c, D? d]);

typedef OkWithGenericsFunc_1 = dynamic Function([
  Map<num, num>? m,
  List<List<A1>>? l,
  G<A, A1, A1, A1>? g,
]);
typedef OkWithGenericsFunc_2 = dynamic Function([
  Map<int, int>? m,
  List<List<D>>? l,
  G<D, D, D, D>? g,
]);

typedef OkWithDynamicFunc_1 = dynamic Function([
  A? x,
  G? y,
  MixFunc z,
  dynamic v,
]);
typedef OkWithDynamicFunc_2 = dynamic Function([
  int? x,
  bool? y,
  List<Map>? z,
  ClassesFunc? v,
]);

main() {
  Expect.isFalse((dynamic vv,
      [D? a,
      B? b,
      C? c,
      A? d,
      dynamic xx,
      Map? xxx,
      Object? xxxx]) {} is ClassesFunc);
  Expect.runtimeIsNotType<ClassesFunc>(
      (dynamic vv, [A? a, C? c, B? b, D? d, Map? xxx, Object? xxxx]) {});

  Expect.isTrue(
      ([m, l, g, xx, xxx, xxxx]) {} is GenericsFunc);
  Expect.runtimeIsType<GenericsFunc>(
      ([m, l, g, xx, xxx, xxxx]) {});
  Expect.runtimeIsType<GenericsFunc>(
      ([m, l, g, xx, xxx, xxxx]) {});
  Expect.isFalse((
      [A? x,
      G? y,
      MixFunc? z,
      dynamic v,
      Object? xx,
      List<Map<int, MixFunc>>? xxx,
      MixFunc? xxxx]) {} is DynamicFunc);
  Expect.runtimeIsNotType<DynamicFunc>((
      [A? x,
      G? y,
      MixFunc? z,
      dynamic v,
      Object? xx,
      List<Map<int, MixFunc>>? xxx,
      MixFunc? xxxx]) {});
  Expect.isTrue((
      [OkWithClassesFunc_2? f1,
      OkWithGenericsFunc_2? f2,
      OkWithDynamicFunc_2? f3,
      MixFunc? xx,
      FuncFunc? xxx]) {} is FuncFunc);
  Expect.runtimeIsType<FuncFunc>((
      [OkWithClassesFunc_2? f1,
      OkWithGenericsFunc_2? f2,
      OkWithDynamicFunc_2? f3,
      MixFunc? xx,
      FuncFunc? xxx]) {});
}
