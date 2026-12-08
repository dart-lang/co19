// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion It is a compile-time error if any default values are specified in
/// the signature of function type alias.
///
/// @description Checks that a compile error is produced when a default value is
/// specified for one of the required arguments in a function type alias. Test a
/// type alias declared using the old function type syntax.
/// @author sgrekhov22@gmail.com

// @dart=3.15

typedef F(a, b, c, z = null);
//                   ^
// [analyzer] unspecified
// [cfe] unspecified

main() {
}
