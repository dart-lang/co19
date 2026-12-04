// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Functions include function declarations, methods, getters,
/// setters, constructors and function literals.
/// All functions have a signature and a body.
/// functionSignature:
///   metadata returnType? identifier formalParameterList
/// ;
/// returnType: void | type
/// ;
/// functionBody:
///   async? '=>' expression ';' | (async | async* | sync*)? block
/// ;
/// block:
///   '{' statements '}'
/// ;
///
/// @description Checks that a typedef can't be defined in a body
/// of a function of the form [functionSignature '=>' expression ';']. Test a
/// typedef declared using the old function type syntax.
/// @author sgrekhov22@gmail.com

// @dart=3.15

f() => typedef void f();
//     ^
// [analyzer] unspecified
// [cfe] unspecified

main() {
  f();
}
