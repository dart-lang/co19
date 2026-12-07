// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A reserved word may not be used as an identifier; it is a
/// compile-time error if a reserved word is used where an identifier is
/// expected.
///
/// @description Checks that it is a compile-time error when a reserved word is
/// used as the name of a type alias declared using the old function type
/// syntax.
/// @author sgrekhov22@gmail.com

// @dart=3.15

typedef void assert();
//           ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void break();
//           ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void case();
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void catch();
//           ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void class();
//           ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void const();
//           ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void continue();
//           ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void default();
//           ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void do();
//           ^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void else();
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void enum();
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void extends();
//           ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void false();
//           ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void final();
//           ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void finally();
//           ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void for();
//           ^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void if();
//           ^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void in();
//           ^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void is();
//           ^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void new();
//           ^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void null();
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void rethrow();
//           ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void return();
//           ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void super();
//           ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void switch();
//           ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void this();
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void throw();
//           ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void true();
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void try();
//           ^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void var();
//           ^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void void();
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void while();
//           ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef void with();
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

main() {
}
