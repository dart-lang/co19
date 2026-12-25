// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion If a type annotation or type parameter bound is omitted in the
/// augmenting declaration, it is inferred to be the same as the corresponding
/// type annotation or type parameter bound in the declaration being augmented.
/// ...
/// It's a compile-time error if:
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
/// augmented by another variable with no type specified.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

import '../../Utils/static_type_helper.dart';

abstract Null Function(Null _) topLevelVariable;

augment var topLevelVariable = (v) {
  v.expectStaticType<Exactly<Object?>>();
};

class C {
  static abstract Null Function(Null _) staticVariable;
  abstract Null Function(Null _) instanceVariable;
}

augment class C {
  augment static var staticVariable = (v) {
    v.expectStaticType<Exactly<Object?>>();
  };
  augment var instanceVariable = (v) {
    v.expectStaticType<Exactly<Object?>>();
  };
}

mixin M {
  static abstract Null Function(Null _) staticVariable;
  abstract Null Function(Null _) instanceVariable;
}

augment mixin M {
  augment static var staticVariable = (v) {
    v.expectStaticType<Exactly<Object?>>();
  };
  augment var instanceVariable = (v) {
    v.expectStaticType<Exactly<Object?>>();
  };
}

enum E {
  e0;

  static abstract Null Function(Null _) staticVariable;
}

augment enum E {
  ;
  augment static var staticVariable = (v) {
    v.expectStaticType<Exactly<Object?>>();
  };
}

class A {}

extension Ext on A {
  static abstract Null Function(Null _) staticVariable;
}

augment extension Ext {
  augment static var staticVariable = (v) {
    v.expectStaticType<Exactly<Object?>>();
  };
}

extension type ET(int _) {
  static abstract Null Function(Null _) staticVariable;
}

augment extension type ET {
  augment static var staticVariable = (v) {
    v.expectStaticType<Exactly<Object?>>();
  };
}

class MA = Object with M;

main() {
  topLevelVariable.expectStaticType<Exactly<Null Function(Null)>>();
  C().instanceVariable.expectStaticType<Exactly<Null Function(Null)>>();
  MA().instanceVariable.expectStaticType<Exactly<Null Function(Null)>>();
  C.staticVariable.expectStaticType<Exactly<Null Function(Null)>>();
  M.staticVariable.expectStaticType<Exactly<Null Function(Null)>>();
  E.staticVariable.expectStaticType<Exactly<Null Function(Null)>>();
  Ext.staticVariable.expectStaticType<Exactly<Null Function(Null)>>();
  ET.staticVariable.expectStaticType<Exactly<Null Function(Null)>>();
}
