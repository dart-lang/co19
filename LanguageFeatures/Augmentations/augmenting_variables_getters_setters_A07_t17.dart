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
/// @description Check that it is a compile-time error if a variable whose type
/// is a generic function type is augmented by another variable whose type has a
/// different number of type parameters. Test also augmentation of a non-generic
/// function type by a generic one and vice versa.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

void foo<T>() {}

void bar() {}

void Function<T>() topLevelVariable1 = foo;

augment abstract void Function<T, S>() topLevelVariable1;
//                                     ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

void Function<T>() topLevelVariable2 = foo;

augment abstract void Function() topLevelVariable2;
//                               ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

void Function() topLevelVariable3 = bar;

augment abstract void Function<T>() topLevelVariable3;
//                                  ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

class C {
  static void Function<T>() staticVariable = foo;
  void Function<T>() instanceVariable = foo;
}

augment class C {
  augment static void Function<T, S>() get staticVariable;
//               ^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(void Function<T, S>() _);
//                                  ^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment abstract void Function() instanceVariable;
//                                 ^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

mixin M {
  static void Function<T>() staticVariable = foo;
  void Function<T>() instanceVariable = foo;
}

augment mixin M {
  augment static void Function<T, S>() get staticVariable;
//               ^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(void Function<T, S>() _);
//                                  ^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment abstract void Function() instanceVariable;
//                                 ^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

enum E {
  e0;

  static void Function<T>() staticVariable = foo;
  final void Function<T>() instanceVariable = foo;
}

augment enum E {
  ;
  augment static void Function<T, S>() get staticVariable;
//               ^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(void Function<T, S>() _);
//                                  ^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment abstract final void Function() instanceVariable;
//                                       ^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

class A {}

extension Ext on A {
  static void Function<T>() staticVariable = foo;
}

augment extension Ext {
  augment static void Function<T, S>() get staticVariable;
//               ^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(void Function<T, S>() _);
//                                  ^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension type ET(int _) {
  static void Function<T>() staticVariable = foo;
}

augment extension type ET {
  augment static void Function<T, S>() get staticVariable;
//               ^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(void Function<T, S>() _);
//                                  ^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(topLevelVariable1);
  print(topLevelVariable2);
  print(topLevelVariable3);
  print(C);
  print(M);
  print(E);
  print(A);
  print(ET);
}
