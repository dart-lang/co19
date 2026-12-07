// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion
///    typeParameter ::= metadata identifier (extends typeNotVoid)?
///    typeParameters ::= ‘<’ typeParameter (‘,’ typeParameter)* ‘>’
/// ...
/// If no extends clause is present, the upper bound is Object?.
///
/// @description Checks that the upper bound is [Object?] if `extends` clause is
/// absent. Test type aliases declared using the old function type syntax.
/// @author sgrekhov22@gmail.com

// @dart=3.15

import '../../Utils/static_type_helper.dart';

typedef Alias<T>(T t);

Alias testme = (a) {
  // For historical reasons the upper bound of T is `dynamic`
  a.testDynamic;
};

main() {
  testme.expectStaticType<Exactly<Alias<Object?>>>();
}
