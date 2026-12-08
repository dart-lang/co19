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
/// @description Checks that function type t1 is not a subtype of function type
/// t2 if the declared type of a positional optional parameter of t1 is not
/// assignable to a corresponding parameter of t2 (both t1 and t2 have a single
/// positional optional parameter).
/// @author iefremov

import "../../../Utils/expect.dart";

class A {}
class B {}

typedef T1 = dynamic Function([int p]);
typedef T3 = dynamic Function([A? p]);
typedef T4 = dynamic Function([List<A> p]);
typedef T5 = dynamic Function([T1? p]);

main() {
  Expect.isFalse(([double p = 3.14]) {} is T1);
  Expect.isFalse(([bool p = false]) {} is T1);
  Expect.isFalse(([A? p]) {} is T1);
  Expect.isFalse(([List<int> p = const [3, 1, 4]]) {} is T1);
  Expect.isFalse(([T3? p]) {} is T1);

  Expect.isFalse(([double p = 0]) {} is T3);
  Expect.isFalse(([bool p = true]) {} is T3);
  Expect.isFalse(([List<int> p = const []]) {} is T3);
  Expect.isFalse(([T3? p]) {} is T3);
  Expect.isFalse(([B? p]) {} is T3);

  Expect.isFalse(([double p = 0]) {} is T4);
  Expect.isFalse(([bool p = false]) {} is T4);
  Expect.isFalse(([A? p]) {} is T4);
  Expect.isFalse(([List<int> p = const [3, 1, 4]]) {} is T4);
  Expect.isFalse(([List<B>? p]) {} is T4);
  Expect.isFalse(([T3? p]) {} is T4);

  Expect.isFalse(([double p = 3.14]) {} is T5);
  Expect.isFalse(([bool p = false]) {} is T5);
  Expect.isFalse(([A? p]) {} is T5);
  Expect.isFalse(([List<int> p = const [1, 2, 3]]) {} is T5);
  Expect.isFalse(([T3? p]) {} is T5);
  Expect.isFalse(([T4? p]) {} is T5);
  Expect.isFalse(([T5? p]) {} is T5);
}
