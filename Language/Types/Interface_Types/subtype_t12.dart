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
/// @description Checks that a function type t1 is assignable (no static
/// warnings) to a function type t2 only if t1 <: t2 where t1 and t2 are
/// quite complex: non-dynamic return type plus a bunch of formal and optional
/// parameters. Subtypes of a function type described according to
/// (Types/Function Types).
/// @author iefremov

class A {}

class A1 {}

class A2 {}

class B implements A, A1, A2 {}

class C implements B {}

class D implements C {}

typedef Func = B Function(Object o);
typedef F1 = A Function(
  int i,
  D d,
  Map<int, num> m,
  dynamic x, [
  dynamic ox,
  D od,
  List<num> ol,
  bool obool,
]);

//fewer optional parameters
typedef F1_1 = B Function(
  int i,
  B b,
  Map<int, num> m,
  dynamic x, [
  dynamic ox,
  B ob,
  List<num> ol,
]);
typedef F1_2 = B Function(
  int i,
  B b,
  Map<int, num> m,
  dynamic x, [
  dynamic ox,
  B ob,
]);
typedef F1_3 = B Function(int i, B b, Map<int, num> m, dynamic x, [dynamic ox]);
typedef F1_4 = B Function(int i, B b, Map<int, num> m, dynamic x);

B f01(
  int i,
  B b,
  Map<int, num> m,
  x, [
  ox,
  B? ob,
  List<num>? ol,
  bool? obool,
]) => B();

D f02(
  int i,
  D b,
  Map<num, num> m,
  x, [
  ox,
  D? ob,
  List<Object>? ol,
  bool? obool,
]) => D();

C f03(
  num i,
  A b,
  Map<Object, Object> m,
  x, [
  ox,
  A2? ob,
  List? ol,
  Object? obool,
]) => C();

A f04(
  num i,
  A b,
  Map<Object, Object> m,
  x, [
  ox,
  A2? ob,
  List? ol,
  Object? obool,
]) => A();

A f05(
  num i,
  A b,
  Map<Object, Object> m,
  x, [
  ox,
  A2? ob,
  List? ol,
  Object? obool,
  more1,
]) => A();

A f06(
  num i,
  A b,
  Map<Object, Object> m,
  x, [
  ox,
  A2? ob,
  List? ol,
  Object? obool,
  more1,
  int? more2,
]) => A();

B f21(
  int i,
  B b,
  Map<int, num> m,
  x, [
  ox,
  B? ob,
  List<num>? ol,
  bool? obool,
]) => B();

B f22(
  int i,
  B b,
  Map<int, num> m,
  x, [
  ox,
  B? ob,
  List<num>? ol,
  bool? obool,
]) => B();

B f23(
  int i,
  B b,
  Map<int, num> m,
  x, [
  ox,
  B? ob,
  List<num>? ol,
  bool? obool,
]) => B();

B f24(
  int i,
  B b,
  Map<int, num> m,
  x, [
  ox,
  B? ob,
  List<num>? ol,
  bool? obool,
]) => B();

main() {
  //functions on the right are subtypes of F1
  F1 fvar = f01;
  fvar = f02;
  fvar = f03;
  fvar = f04;
  fvar = f05;
  fvar = f06;

  //function on the right is a subtype of f1_*
  F1_1 fvar_1 = f21;
  F1_2 fvar_2 = f22;
  F1_3 fvar_3 = f23;
  F1_4 fvar_4 = f24;
}
