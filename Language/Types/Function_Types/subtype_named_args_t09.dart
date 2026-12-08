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
/// @description Checks that function type t1 is not a subtype of function type
/// t2 even if just one of its required parameters has a type that is not
/// mutually assignable with the type of the corresponding required parameter of
/// t2.
/// @author rodionov

import "../../../Utils/expect.dart";

class B {}

typedef Func = B Function(Object o);

typedef T1 = B Function(
  int i,
  B b,
  Map<int, num> m,
  dynamic x, {
  dynamic ox,
  B? ob,
  List<num>? ol,
  bool? obool,
});

B f1(
  double i, // Not int
  B b,
  Map<int, num> m,
  x, {
  ox,
  B? ob,
  List<num>? ol,
  bool? obool,
}) => B();

B f2(
  int i,
  Func b, // Not B
  Map<int, num> m,
  x, {
  ox,
  B? ob,
  List<num>? ol,
  bool? obool,
}) => B();

B f3(
  int i,
  B b,
  Map<int, Func> m, // Not Map<int, num>
  x, {
  ox,
  B? ob,
  List<num>? ol,
  bool? obool,
}) => B();

main() {
  Expect.isFalse(f1 is T1);
  Expect.isFalse(f2 is T1);
  Expect.isFalse(f3 is T1);
}
