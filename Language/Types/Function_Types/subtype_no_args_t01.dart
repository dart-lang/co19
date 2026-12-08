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
/// arguments: S is void, T is any type.
/// @author iefremov

import "../../../Utils/expect.dart";

typedef Check_t = void Function();

typedef T1 = dynamic Function();
typedef T2 = void Function();
typedef T3 = int Function();
typedef T4 = String Function();
typedef T5 = double Function();
typedef T6 = Object Function();
typedef T7 = T1 Function();
typedef T8 = List Function();
typedef T9 = List<int> Function();
typedef T10 = Map<int, List<List<List>>>? Function();
typedef T11 = T10? Function();


class Checker<T extends Check_t> {
  Checker(T f) {
    Expect.isTrue(f is Check_t);
    Expect.runtimeIsType<Check_t>(f);
    //check assignability () -> S = () -> T
    Check_t check1 = f;
  }
}

f1() {}
void f2() {}
int f3() => 42;
String f4() => "Lily was here";
double f5() => 3.14;
Object f6() => new Object();
T1 f7() => f1;
List f8() => [];
List<int> f9() => [3, 1, 4];
Map<int, List<List<List>>>? f10() {}
T10? f11() {}

main() {
  new Checker<T1>  (f1);
  new Checker<T2>  (f2);
  new Checker<T3>  (f3);
  new Checker<T4>  (f4);
  new Checker<T5>  (f5);
  new Checker<T6>  (f6);
  new Checker<T7>  (f7);
  new Checker<T8>  (f8);
  new Checker<T9>  (f9);
  new Checker<T10> (f10);
  new Checker<T11> (f11);
}
