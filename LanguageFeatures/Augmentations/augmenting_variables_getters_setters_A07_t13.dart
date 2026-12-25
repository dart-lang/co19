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
/// augmented by another variable with the same type. Test function type with
/// omitted return type.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

import '../../Utils/static_type_helper.dart';

dynamic foo() => 42;

dynamic Function() topLevelVariable = foo;

augment abstract Function() topLevelVariable;

class C {
  static dynamic Function() staticVariable = foo;
  dynamic Function() instanceVariable = foo;
}

augment class C {
  augment static Function() get staticVariable;
  augment static set staticVariable(Function() _);
  augment abstract Function() instanceVariable;
}

mixin M {
  static dynamic Function() staticVariable = foo;
  dynamic Function() instanceVariable = foo;
}

augment mixin M {
  augment static Function() get staticVariable;
  augment static set staticVariable(Function() _);
  augment abstract Function() instanceVariable;
}

enum E {
  e0;
  static dynamic Function() staticVariable = foo;
  final dynamic Function() instanceVariable = foo;
}

augment enum E {
  ;
  augment static Function() get staticVariable;
  augment static set staticVariable(Function() _);
  augment abstract final Function() instanceVariable;
}

class A {}

extension Ext on A {
  static dynamic Function() staticVariable = foo;
}

augment extension Ext {
  augment static Function() get staticVariable;
  augment static set staticVariable(Function() _);
}

extension type ET(dynamic Function() instanceVariable) {
  static dynamic Function() staticVariable = foo;
}

augment extension type ET {
  augment static Function() get staticVariable;
  augment static set staticVariable(Function() _);
  augment abstract final Function() instanceVariable;
}

class MA = Object with M;

main() {
  topLevelVariable.expectStaticType<Exactly<dynamic Function()>>();
  C.staticVariable.expectStaticType<Exactly<dynamic Function()>>();
  C().instanceVariable.expectStaticType<Exactly<dynamic Function()>>();
  M.staticVariable.expectStaticType<Exactly<dynamic Function()>>();
  MA().instanceVariable.expectStaticType<Exactly<dynamic Function()>>();
  E.staticVariable.expectStaticType<Exactly<dynamic Function()>>();
  E.e0.instanceVariable.expectStaticType<Exactly<dynamic Function()>>();
  Ext.staticVariable.expectStaticType<Exactly<dynamic Function()>>();
  ET.staticVariable.expectStaticType<Exactly<dynamic Function()>>();
  ET((){}).instanceVariable.expectStaticType<Exactly<dynamic Function()>>();
}
