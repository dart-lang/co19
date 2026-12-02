// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion It is a syntax error if a built-in identifier is used as the
/// declared name of a prefix, class, mixin, enum, type parameter, type alias,
/// or extension.
///
/// @description Checks that it is a compile-time error if a built-in identifier
/// is used as the declared name of a type parameter of a type alias declared
/// using the old function type syntax.
/// @author sgrekhov22@gmail.com

// @dart=3.15

typedef int F1<abstract>();
//             ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F2<as>();
//             ^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F3<covariant>();
//             ^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F4<deferred>();
//             ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F5<dynamic>();
//             ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F6<export>();
//             ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F7<external>();
//             ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F8<extension>();
//             ^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F9<factory>();
//             ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F10<Function>();
//              ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F11<get>();
//              ^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F12<implements>();
//              ^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F13<import>();
//              ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F14<interface>();
//              ^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F15<late>();
//              ^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F16<library>();
//              ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F17<mixin>();
//              ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F18<operator>();
//              ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F19<part>();
//              ^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F20<required>();
//              ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F21<set>();
//              ^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F22<static>();
//              ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int F23<typedef>();
//              ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

main() {
  print(F1);
  print(F2);
  print(F3);
  print(F4);
  print(F5);
  print(F6);
  print(F7);
  print(F8);
  print(F9);
  print(F10);
  print(F11);
  print(F12);
  print(F13);
  print(F14);
  print(F15);
  print(F16);
  print(F17);
  print(F18);
  print(F19);
  print(F20);
  print(F21);
  print(F22);
  print(F23);
}
