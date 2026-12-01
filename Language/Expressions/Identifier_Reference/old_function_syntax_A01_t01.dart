// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion It is a syntax error if a built-in identifier is used as the
/// declared name of a prefix, class, mixin, enum, type parameter, type alias,
/// or extension.
///
/// @description Checks that it is a compile-time error if a built-in identifier
/// is used as the declared name of a type alias declared using the old function
/// type syntax.
/// @author sgrekhov22@gmail.com

// @dart=3.15

typedef int abstract();
//          ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int as();
//          ^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int covariant();
//          ^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int deferred();
//          ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int dynamic();
//          ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int export();
//          ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int external();
//          ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int extension();
//          ^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int factory();
//          ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int Function();
//          ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int get();
//          ^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int implements();
//          ^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int import();
//          ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int interface();
//          ^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int late();
//          ^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int library();
//          ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int mixin();
//          ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int operator();
//          ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int part();
//          ^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int required();
//          ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int set();
//          ^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int static();
//          ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef int typedef();
//          ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

main() {
}
