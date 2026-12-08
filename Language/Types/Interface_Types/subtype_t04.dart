// Copyright (c) 2011, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A type T is more specific than a type S, written T << S, if one
/// of the following conditions is met:
///  • T is S.
///  • T is ⊥
///  • S is dynamic.
///  • S is a direct supertype of T.
///  • T is a type parameter and S is the upper bound of T.
///  • T is a type parameter and S is Object.
///  • T is of the form I<T1, ..., Tn > and S is of the form I <S1, ..., Sn>
///    and Ti << Si 1 <= i <= n.
///  • T and S are both function types, and T << S under the rules of section
///    (Types/Function Types).
///  • T is a function type and S is Function.
///  • T << U and U << S.
/// << is a partial order on types. T is a subtype of S, written T <: S, iff
/// [⊥/Dynamic]T << S.
/// . . .
/// An interface type T may be assigned to a type S, written T <=> S, if either
/// T <: S or S <: T.
///
/// @description Checks that function type T is a subtype of itself and
/// T is assignable to itself.
/// @author iefremov

import "../../../Utils/expect.dart";

typedef T1 = void Function();
typedef T2 = num Function();
typedef T3 = dynamic Function();
typedef T4 = dynamic Function(dynamic x);
typedef T5 = int Function(dynamic x);
typedef T6 = String Function(dynamic x, int y);
typedef T7 = T1? Function(T2 x, T3 y);
typedef T8 = T7? Function(T7 x, [T7? y]);
typedef T9 = void Function([dynamic x]);
typedef T10 = int Function([int? x]);
typedef T11 = List Function(int x, int y, List z, Map<String, Object> m);
typedef T12 = List Function(int x, [int? y, List? z, Map<String, Object>? m]);
typedef T13 = List<Map<int, List<List<int>>>> Function(
  int x,
  dynamic v, [
  int? y,
  List? z,
  Map<String, List<int>>? m,
]);
typedef T14 = T13? Function(T13 a, [T13? b]);

void f1() {}
num f2() => 42;
f3() {}
f4(x) {}
int f5(x) => 42;
String f6(x, int y) => "Lily was here";
T1? f7(T2 x, T3 y) {}
T7? f8(T7 x, [T7? y]) {}
void f9([x]) {}
int f10([int? x]) => 0;
List f11(int x, int y, List z, Map<String, Object> m) => [];
List f12(int x, [int? y, List? z, Map<String, Object>? m]) => [];
List<Map<int, List<List<int>>>> f13(int x, v, [int? y, List? z, Map<String, List<int>>? m]) => [];
T13? f14(T13 a, [T13? b]) {}

class Checker<T> {
  Checker() {}

  check(T x) {
    Expect.isTrue(x is T);
    Expect.runtimeIsType<T>(x);
    T t = x;
    check2(x);
  }

  check2(dynamic x) {
    T t = x;
  }
}

main() {
  new Checker<T1>().check(f1);
  new Checker<T2>().check(f2);
  new Checker<T3>().check(f3);
  new Checker<T4>().check(f4);
  new Checker<T5>().check(f5);
  new Checker<T6>().check(f6);
  new Checker<T7>().check(f7);
  new Checker<T8>().check(f8);
  new Checker<T9>().check(f9);
  new Checker<T10>().check(f10);
  new Checker<T11>().check(f11);
  new Checker<T12>().check(f12);
  new Checker<T13>().check(f13);
  new Checker<T14>().check(f14);
}
