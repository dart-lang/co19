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
/// augmented by another variable with the same type.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

import '../../Utils/static_type_helper.dart';

Null foo(dynamic v) => null;

var topLevelVariable = (v) {};

augment abstract Null Function(dynamic v) topLevelVariable;

class C {
  static var staticVariable = (v) {};
  var instanceVariable = (v) {};
}

augment class C {
  augment static Null Function(dynamic v) get staticVariable;
  augment static void set staticVariable(Null Function(dynamic v) _);
  augment abstract Null Function(dynamic v) instanceVariable;
}

mixin M {
  static var staticVariable = (v) {};
  var instanceVariable = (v) {};
}

augment mixin M {
  augment static Null Function(dynamic v) get staticVariable;
  augment static void set staticVariable(Null Function(dynamic v) _);
  augment abstract Null Function(dynamic v) instanceVariable;
}

enum E {
  e0;
  static var staticVariable = (v) {};
  final instanceVariable = foo; // Must be a constant expression
}

augment enum E {
  ;
  augment static Null Function(dynamic v) get staticVariable;
  augment static void set staticVariable(Null Function(dynamic v) _);
  augment abstract final Null Function(dynamic v) instanceVariable;
}

class A {}

extension Ext on A {
  static var staticVariable = (v) {};
}

augment extension Ext {
  augment static Null Function(dynamic v) get staticVariable;
  augment static void set staticVariable(Null Function(dynamic v) _);
}

extension type ET(Null Function(dynamic v) instanceVariable) {
  static var staticVariable = (v) {};
}

augment extension type ET {
  augment static Null Function(dynamic v) get staticVariable;
  augment static void set staticVariable(Null Function(dynamic v) _);
  augment abstract final Null Function(dynamic v) instanceVariable;
}

class MA = Object with M;

main() {
  topLevelVariable.expectStaticType<Exactly<Null Function(dynamic)>>();
  C.staticVariable.expectStaticType<Exactly<Null Function(dynamic)>>();
  C().instanceVariable.expectStaticType<Exactly<Null Function(dynamic)>>();
  M.staticVariable.expectStaticType<Exactly<Null Function(dynamic)>>();
  MA().instanceVariable.expectStaticType<Exactly<Null Function(dynamic)>>();
  E.staticVariable.expectStaticType<Exactly<Null Function(dynamic)>>();
  E.e0.instanceVariable.expectStaticType<Exactly<Null Function(dynamic)>>();
  Ext.staticVariable.expectStaticType<Exactly<Null Function(dynamic)>>();
  ET.staticVariable.expectStaticType<Exactly<Null Function(dynamic)>>();
  ET((v) {}).instanceVariable
      .expectStaticType<Exactly<Null Function(dynamic)>>();
}
