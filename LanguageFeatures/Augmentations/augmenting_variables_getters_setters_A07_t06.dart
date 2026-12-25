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
/// @description Check that it is a compile-time error if a function-typed
/// variable is augmented by another function-typed variable, but the function
/// types do not match. Test different types of formal parameters.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

Null foo(num _) => null;

var topLevelVariable1 = (num _) {}; // The type is `Null Function(num)`

augment abstract Null Function(int) topLevelVariable1;
//                                  ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

var topLevelVariable2 = (num _) {};

augment abstract Null Function(Object) topLevelVariable2;
//                                     ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

class C {
  static var staticVariable = (num _) {};
  var instanceVariable = (num _) {};
}

augment class C {
  augment static Null Function(int) get staticVariable;
//               ^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(Null Function(int) _);
//                                  ^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment abstract Null Function(Object) instanceVariable;
//                                       ^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

mixin M {
  static var staticVariable = (num _) {};
  var instanceVariable = (num _) {};
}

augment mixin M {
  augment static Null Function(int) get staticVariable;
//               ^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(Null Function(int) _);
//                                  ^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment abstract Null Function(Object) instanceVariable;
//                                       ^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

enum E {
  e0;
  static var staticVariable = (num _) {};
  final instanceVariable = foo; // Must be a constant expression
}

augment enum E {
  ;
  augment static Null Function(int) get staticVariable;
//               ^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(Null Function(int) _);
//                                  ^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment abstract final Null Function(Object) instanceVariable;
//                                             ^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

class A {}

extension Ext on A {
  static var staticVariable1 = (num _) {};
  static var staticVariable2 = (num _) {};
}

augment extension Ext {
  augment static Null Function(int) get staticVariable1;
//               ^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable1(Null Function(int) _);
//                                   ^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static Null Function(Object) get staticVariable2;
//               ^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable2(Null Function(Object) _);
//                                   ^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension type ET(Null Function(num) instanceVariable) {
  static var staticVariable = (num _) {};
}

augment extension type ET {
  augment static Null Function(int) get staticVariable;
//               ^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(Null Function(int) _);
//                                  ^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment abstract final Null Function(Object) instanceVariable;
//                                             ^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(topLevelVariable1);
  print(topLevelVariable2);
  print(C);
  print(M);
  print(E);
  print(A);
  print(ET);
}
