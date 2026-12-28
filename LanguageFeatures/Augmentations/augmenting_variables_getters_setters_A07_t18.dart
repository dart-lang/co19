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
/// is a generic function type is augmented by another variable whose type has
/// the same number of type parameters but with different bounds. Test also the
/// case when the bound is omitted in one of the types.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

void foo<T extends num>() {}

void bar<T>() {}

void Function<T extends num>() topLevelVariable1 = foo;

augment abstract void Function<T extends int>() topLevelVariable1;
//                                              ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

void Function<T extends num>() topLevelVariable2 = foo;

augment abstract void Function<T extends Object>() topLevelVariable2;
//                                                 ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

void Function<T extends num>() topLevelVariable3 = foo;

augment abstract void Function<T>() topLevelVariable3;
//                                  ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

void Function<T>() topLevelVariable4 = bar;

augment abstract void Function<T extends num>() topLevelVariable4;
//                                              ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

class C {
  static void Function<T extends num>() staticVariable = foo;
  void Function<T extends num>() instanceVariable = foo;
}

augment class C {
  augment static void Function<T extends int>() get staticVariable;
//               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(void Function<T extends int>() _);
//                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment abstract void Function<T extends Object>() instanceVariable;
//                                                   ^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

mixin M {
  static void Function<T extends num>() staticVariable = foo;
  void Function<T extends num>() instanceVariable = foo;
}

augment mixin M {
  augment static void Function<T extends int>() get staticVariable;
//               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(void Function<T extends int>() _);
//                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment abstract void Function<T extends Object>() instanceVariable;
//                                                   ^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

enum E {
  e0;

  static void Function<T extends num>() staticVariable = foo;
  final void Function<T extends num>() instanceVariable = foo;
}

augment enum E {
  ;
  augment static void Function<T extends int>() get staticVariable;
//               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(void Function<T extends int>() _);
//                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment abstract final void Function<T extends Object>() instanceVariable;
//                                                         ^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

class A {}

extension Ext on A {
  static void Function<T extends num>() staticVariable = foo;
}

augment extension Ext {
  augment static void Function<T extends int>() get staticVariable;
//               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(void Function<T extends int>() _);
//                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension type ET(int _) {
  static void Function<T extends num>() staticVariable = foo;
}

augment extension type ET {
  augment static void Function<T extends int>() get staticVariable;
//               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(void Function<T extends int>() _);
//                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(topLevelVariable1);
  print(topLevelVariable2);
  print(topLevelVariable3);
  print(topLevelVariable4);
  print(C);
  print(M);
  print(E);
  print(A);
  print(ET);
}
