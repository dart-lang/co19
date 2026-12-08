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
/// @description Checks that function type t1 is not a subtype of function type
/// t2 even if just one of its required parameters has a type that is not
/// mutually assignable with the type of the corresponding formal parameter of t2.
/// @author iefremov

import "../../../Utils/expect.dart";

class B {}

typedef Func = B Function(Object o);

typedef T1 = B Function(
  int i,
  B b,
  Map<int, num> m,
  dynamic x, [
  dynamic ox,
  B? ob,
  List<num>? ol,
  bool? obool,
]);

B f1(
  double i, // Not int
  B b,
  Map<int, num> m,
  x, [
  ox,
  B? ob,
  List<num>? ol,
  bool? obool,
]) => B();

B f2(
  int i,
  Func b, // Not B
  Map<int, num> m,
  x, [
  ox,
  B? ob,
  List<num>? ol,
  bool? obool,
]) => B();

B f3(
  int i,
  B b,
  Map<int, Func> m, // Not Map<int, num>
  x, [
  ox,
  B? ob,
  List<num>? ol,
  bool? obool,
]) => B();

main() {
  Expect.isFalse(f1 is T1);
  Expect.isFalse(f2 is T1);
  Expect.isFalse(f3 is T1);
}
