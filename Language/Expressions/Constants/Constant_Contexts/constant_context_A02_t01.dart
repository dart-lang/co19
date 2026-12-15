// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Let e be an expression; e occurs in a constant context iff one of
/// the following applies:
/// ...
/// • e occurs as @e in a construct derived from ⟨metadata⟩.
///
/// @description Checks that an expression `e` is a constant expression if `e`
/// occurs as `@e` in a construct derived from ⟨metadata⟩. Test that
/// collection literals and constructor invocations without `const` in metadata
/// are constant.
/// @author sgrekhov22@gmail.com

class C {
  final Object? val;
  final Object? expected;
  const C(this.val, this.expected) : assert(identical(val, expected));
}

class D {
  const D();
}

@C([1], const [1])
@C({1}, const {1})
@C({1: 2}, const {1: 2})
@C(D(), const D())
@C([D()], const [D()])
class A {}

main() {
  A();
}
