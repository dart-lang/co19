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
/// arguments: S is some type, T is Dynamic (assignable to S).
/// @author iefremov
/// @issue 42648

import "../../../Utils/expect.dart";

typedef T1 = dynamic Function();
typedef T2 = void Function();
typedef T3 = int Function();
typedef T4 = String Function();
typedef T5 = double Function();
typedef T6 = Object Function();
typedef T7 = T1 Function();
typedef T8 = List Function();
typedef T9 = List<int> Function();
typedef T10 = Map<int, List<List<List>>> Function();
typedef T11 = T10 Function();
typedef T12 = T11 Function();


main() {
  Expect.isTrue(() {} is T1);
  Expect.isTrue(() {} is T2);
  Expect.isFalse(() {} is T3);
  Expect.isFalse(() {} is T4);
  Expect.isFalse(() {} is T5);
  Expect.isFalse(() {} is T6);
  Expect.isFalse(() {} is T7);
  Expect.isFalse(() {} is T8);
  Expect.isFalse(() {} is T9);
  Expect.isFalse(() {} is T10);
  Expect.isFalse(() {} is T11);
  Expect.isFalse(() {} is T12);
}
