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
/// variable is augmented by another variable whose type is a mutual subtype of
/// the original one, or has the same normal form, but is not the same type.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

import 'dart:async';

void Function() topLevelVariable1 = () {};
augment abstract FutureOr<void> Function() topLevelVariable1;
//                                         ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

Null Function() topLevelVariable2 = () => null;
augment abstract Never? Function() topLevelVariable2;
//                                 ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

dynamic Function() topLevelVariable3 = () => 0;
augment abstract Object? Function() topLevelVariable3;
//                                  ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

class C {
  static void Function() staticVariable = () {};
  Null Function() instanceVariable1 = () => null;
  dynamic Function() instanceVariable2 = () => 0;
}

augment class C {
  augment static FutureOr<void> Function() get staticVariable;
//               ^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment static set staticVariable(FutureOr<void> Function() _);
//                                  ^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment abstract Never? Function() instanceVariable1;
//                                   ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment abstract Object? Function() instanceVariable2;
//                                    ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(topLevelVariable1);
  print(topLevelVariable2);
  print(topLevelVariable3);
  print(C);
}
