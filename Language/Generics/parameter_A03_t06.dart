// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion
///    typeParameter ::= metadata identifier (extends typeNotVoid)?
///    typeParameters ::= ‘<’ typeParameter (‘,’ typeParameter)* ‘>’
/// ...
/// It is a compile-time error if a type parameter is a supertype of its upper
/// bound when that upper bound is itself a type variable.
/// This prevents circular declarations like [X extends X] and [X extends Y, Y
/// extends X].
///
/// @description Checks that it is a compile error if typedef type variable is a
/// supertype of its upper bound. Test type aliases declared using the old
/// function type syntax.
/// @author sgrekhov22@gmail.com

// @dart=3.15

typedef void Alias1<X extends X>(X);
//                  ^
// [analyzer] unspecified
// [cfe] unspecified
typedef void Alias2<X extends Y, Y extends X>(X, Y);
//                  ^
// [analyzer] unspecified
// [cfe] unspecified
typedef void Alias3<X extends Y, Y extends Z, Z extends X>(X, Y, Z);
//                  ^
// [analyzer] unspecified
// [cfe] unspecified

main() {}
