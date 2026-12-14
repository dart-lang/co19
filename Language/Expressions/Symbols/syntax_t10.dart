// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A symbol literal denotes a name that would be either a valid
/// declaration name, a valid library name, or `void`.
///
/// <symbolLiteral> ::=
///   '#' (<identifier> ('.' <identifier>)* | <operator> | 'void')
/// ...
/// A symbol literal `#id1.id2...idn` where `id1, ..., idn` are identifiers
/// evaluates to an instance of `Symbol` representing that particular sequence
/// of identifiers.
///
/// @description Checks that in an expression of the form `#id1.id2(...)` the
/// `.id2` part is a part of the symbol literal, and therefore it is a
/// compile-time error, because `Symbol` is not a function type.
/// @author sgrekhov22@gmail.com

main() {
  #foo.toString();
//^^^^^^^^^^^^^
// [analyzer] unspecified
//             ^
// [cfe] unspecified

  #foo.noSuchMethod(Invocation.method(#foo, []));
//^^^^^^^^^^^^^^^^^
// [analyzer] unspecified
//                 ^
// [cfe] unspecified
}
