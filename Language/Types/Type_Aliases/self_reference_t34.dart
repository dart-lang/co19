// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Any self reference in a typedef, either directly, or recursively
/// via another typedef, is a compile time error.
///
/// @description Checks that it is compile error to reference type alias in a
/// bound of its own type parameter. Test a type alias declared using the old
/// function type syntax.
/// @author sgrekhov22@gmail.com

// @dart=3.15

  typedef F<T extends List<F>>();
//^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

main() {
  F<int>? x;
}
