// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion It's a compile-time error if:
/// - The signature of the augmenting getter or setter does not match the
///   signature of the corresponding introductory getter or setter.
/// ...
/// We say that an augmenting function or constructor's signature matches an
/// introductory signature if:
/// - The two declarations have the same type parameters.
/// - The return type is the same as the introductory declaration's return type.
/// ...
/// - For each corresponding pair of parameters:
///   ...
///   - They have the same type.
/// ...
/// The definition of "same type" used for this purpose is the "Same Type"
/// section in the language specification. Roughly, it is alpha-equivalence of
/// type terms after typedefs have been expanded. It is not mutual subtyping or
/// NORM()-equivalence.
///
/// @description Check that it is not an error if a function-typed variable is
/// augmented by another variable whose type is written differently but is the
/// same type. Test type aliases, renamed type parameters, a different order of
/// named parameters and redundant `?`.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

// ignore_for_file: unnecessary_question_mark

import '../../Utils/static_type_helper.dart';

typedef IntToNum = num Function(int);
typedef Nullable<T> = T?;

num Function(int) alias = (int _) => 0;
augment abstract IntToNum alias;

X Function<X>(X) generic = <T>(T t) => t;
augment abstract Y Function<Y>(Y) generic;

void Function({int x, int y}) named = ({int x = 0, int y = 0}) {};
augment abstract void Function({int y, int x}) named;

int? Function(Null, dynamic) nullable = (_, _) => 0;
augment abstract Nullable<Nullable<int>> Function(Null?, dynamic?) nullable;

class C {
  static num Function(int) alias = (int _) => 0;
  X Function<X>(X) generic = <T>(T t) => t;
  void Function({int x, int y}) named = ({int x = 0, int y = 0}) {};
  int? Function(Null, dynamic) nullable = (_, _) => 0;
}

augment class C {
  augment static IntToNum get alias;
  augment static set alias(IntToNum _);
  augment abstract Y Function<Y>(Y) generic;
  augment abstract void Function({int y, int x}) named;
  augment abstract Nullable<Nullable<int>> Function(Null?, dynamic?) nullable;
}

main() {
  alias.expectStaticType<Exactly<num Function(int)>>();
  generic.expectStaticType<Exactly<X Function<X>(X)>>();
  named.expectStaticType<Exactly<void Function({int x, int y})>>();
  nullable.expectStaticType<Exactly<int? Function(Null, dynamic)>>();
  C.alias.expectStaticType<Exactly<num Function(int)>>();
  C().generic.expectStaticType<Exactly<X Function<X>(X)>>();
  C().named.expectStaticType<Exactly<void Function({int x, int y})>>();
  C().nullable.expectStaticType<Exactly<int? Function(Null, dynamic)>>();
}
