// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Any use of a type `T` which is not well-bounded is a
/// compile-time error.
///
/// @description Checks that it is not an error when a function alias with a
/// type parameter whose bound is a well-bounded type is declared.
/// Test type aliases declared using the old function type syntax.
/// @author sgrekhov22@gmail.com

// @dart=3.15

class A<T extends A<T>> {}

typedef void B<X extends A<X>>(X);

main() {
  print(B<A>);
  print(B<void>);
  print(B<Never>);

  print(B<A<dynamic>>);
  print(B<A<void>>);
  print(B<A<Never>>);
}
