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
/// @description Checks that function type t1 is not a subtype of function type
/// t2 if the type of a single named optional parameter of t1 is not assignable
/// to the type of t2's single named optional parameter.
/// @author rodionov

import "../../../Utils/expect.dart";

class A {}
class B {}

typedef T1 = dynamic Function({int p});
typedef T2 = dynamic Function({A? p});
typedef T3 = dynamic Function({List<A> p});
typedef T4 = dynamic Function({T1? p});

main() {
  Expect.isFalse(({double p = 3.14}) {} is T1);
  Expect.isFalse(({bool p = false}) {} is T1);
  Expect.isFalse(({A? p}) {} is T1);
  Expect.isFalse(({List<int> p = const [3, 1, 4]}) {} is T1);
  Expect.isFalse(({T2? p}) {} is T1);

  Expect.isFalse(({double p = 3.14}) {} is T2);
  Expect.isFalse(({bool p = false}) {} is T2);
  Expect.isFalse(({List<int> p = const [3, 1, 4]}) {} is T2);
  Expect.isFalse(({T2? p}) {} is T2);
  Expect.isFalse(({B? p}) {} is T2);

  Expect.isFalse(({double p = 3.14}) {} is T3);
  Expect.isFalse(({bool p = false}) {} is T3);
  Expect.isFalse(({A? p}) {} is T3);
  Expect.isFalse(({List<int> p = const <int>[]}) {} is T3);
  Expect.isFalse(({List<B>? p}) {} is T3);
  Expect.isFalse(({T2? p}) {} is T3);

  Expect.isFalse(({double p = 42}) {} is T4);
  Expect.isFalse(({bool p = true}) {} is T4);
  Expect.isFalse(({A? p}) {} is T4);
  Expect.isFalse(({List<int> p = const []}) {} is T4);
  Expect.isFalse(({T2? p}) {} is T4);
  Expect.isFalse(({T3? p}) {} is T4);
  Expect.isFalse(({T4? p}) {} is T4);
}
