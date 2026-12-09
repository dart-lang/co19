// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A type alias declares a name for a type expression.
/// <typeAlias> ::=<metadata> typedef <typeIdentifier> <typeParameters>?‘=’<type>
/// ‘;’
/// | <metadata> typedef <functionTypeAlias>
///  <functionTypeAlias> ::= <functionPrefix> <formalParameterPart> ‘;’
///  <functionPrefix> ::= <type>? <identifier>
///
/// @description Checks that it is a compile-time error if the terminating from
/// a type alias declaration from a type alias declaration. Test a type alias
/// declared using the old function type syntax.
/// @author sgrekhov22@gmail.com

// @dart=3.15

typedef void F<T>()
//                ^
// [analyzer] unspecified
// [cfe] unspecified

main() {
}
