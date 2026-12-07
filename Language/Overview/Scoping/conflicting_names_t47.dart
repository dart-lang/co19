// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion It is a compile-time error if there is more than one entity
/// with the same name declared in the same scope.
/// Dart is lexically scoped. Scopes may nest. A name or declaration d is
/// available in scope S if d is in the namespace induced by S or if d is
/// available in the lexically enclosing scope of S. We say that a name or
/// declaration d is in scope if d is available in the current scope.
///
/// @description Checks that it is a compile-time error if a type alias
/// declared using the old function type syntax has the same name as a
/// variable, a function, a class or another type alias declared in the same
/// scope, or if such a type alias declares two type parameters or two formal
/// parameters with the same name.
/// @author sgrekhov22@gmail.com

// @dart=3.15

var name1;
typedef name1();
//      ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

void name2() {}
typedef name2();
//      ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

class Name3 {}
typedef Name3();
//      ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef Name4();
typedef Name4(p1, p2);
//      ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef F1<T, T>();
//            ^
// [analyzer] unspecified
// [cfe] unspecified

typedef F2([x, x]);
//             ^
// [analyzer] unspecified
// [cfe] unspecified

typedef F3(x, [x]);
//             ^
// [analyzer] unspecified
// [cfe] unspecified

typedef F4(x, x);
//            ^
// [analyzer] unspecified
// [cfe] unspecified

main() {
  print(name1);
  print(name2);
  print(Name3);
  print(Name4);
  print(F1);
  print(F2);
  print(F3);
  print(F4);
}
