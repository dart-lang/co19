// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Let e be an expression; e occurs in a constant context iff one of
/// the following applies:
/// ...
/// • e occurs as @e in a construct derived from ⟨metadata⟩.
///
/// @description Checks that an expression `@e` in a construct derived from
/// ⟨metadata⟩ is evaluated as a constant expression. Test that it is a
/// compile-time error if an assertion in a constant constructor invoked in
/// metadata fails.
/// @author sgrekhov22@gmail.com

class C {
  final Object? val;
  final Object? expected;
  const C(this.val, this.expected) : assert(identical(val, expected));
}

/**/@C([1], const [2])
//   ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
/**/@C({1}, const {2})
//   ^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
/**/@C({1: 2}, const {1: 3})
//   ^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
class A {}

main() {
  print(A);
}
