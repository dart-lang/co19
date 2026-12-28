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
/// @description Check that it is not an error if a variable whose type is a
/// generic function type is augmented by another variable whose type has the
/// same number of type parameters with the same bounds. Test that names of the
/// type parameters may be different.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

import '../../Utils/static_type_helper.dart';

X foo<X extends num, Y>(X x, Y y) => x;

X Function<X extends num, Y>(X, Y) topLevelVariable = foo;

augment abstract T Function<T extends num, S>(T, S) topLevelVariable;

class C {
  static X Function<X extends num, Y>(X, Y) staticVariable = foo;
  X Function<X extends num, Y>(X, Y) instanceVariable = foo;
}

augment class C {
  augment static T Function<T extends num, S>(T, S) get staticVariable;
  augment static set staticVariable(T Function<T extends num, S>(T, S) _);
  augment abstract T Function<T extends num, S>(T, S) instanceVariable;
}

mixin M {
  static X Function<X extends num, Y>(X, Y) staticVariable = foo;
  X Function<X extends num, Y>(X, Y) instanceVariable = foo;
}

augment mixin M {
  augment static T Function<T extends num, S>(T, S) get staticVariable;
  augment static set staticVariable(T Function<T extends num, S>(T, S) _);
  augment abstract T Function<T extends num, S>(T, S) instanceVariable;
}

enum E {
  e0;

  static X Function<X extends num, Y>(X, Y) staticVariable = foo;
  final X Function<X extends num, Y>(X, Y) instanceVariable = foo;
}

augment enum E {
  ;
  augment static T Function<T extends num, S>(T, S) get staticVariable;
  augment static set staticVariable(T Function<T extends num, S>(T, S) _);
  augment abstract final T Function<T extends num, S>(T, S) instanceVariable;
}

class A {}

extension Ext on A {
  static X Function<X extends num, Y>(X, Y) staticVariable = foo;
}

augment extension Ext {
  augment static T Function<T extends num, S>(T, S) get staticVariable;
  augment static set staticVariable(T Function<T extends num, S>(T, S) _);
}

extension type ET(int _) {
  static X Function<X extends num, Y>(X, Y) staticVariable = foo;
}

augment extension type ET {
  augment static T Function<T extends num, S>(T, S) get staticVariable;
  augment static set staticVariable(T Function<T extends num, S>(T, S) _);
}

class MA = Object with M;

main() {
  topLevelVariable
      .expectStaticType<Exactly<X Function<X extends num, Y>(X, Y)>>();
  C.staticVariable
      .expectStaticType<Exactly<X Function<X extends num, Y>(X, Y)>>();
  C().instanceVariable
      .expectStaticType<Exactly<X Function<X extends num, Y>(X, Y)>>();
  M.staticVariable
      .expectStaticType<Exactly<X Function<X extends num, Y>(X, Y)>>();
  MA().instanceVariable
      .expectStaticType<Exactly<X Function<X extends num, Y>(X, Y)>>();
  E.staticVariable
      .expectStaticType<Exactly<X Function<X extends num, Y>(X, Y)>>();
  E.e0.instanceVariable
      .expectStaticType<Exactly<X Function<X extends num, Y>(X, Y)>>();
  Ext.staticVariable
      .expectStaticType<Exactly<X Function<X extends num, Y>(X, Y)>>();
  ET.staticVariable
      .expectStaticType<Exactly<X Function<X extends num, Y>(X, Y)>>();
}
