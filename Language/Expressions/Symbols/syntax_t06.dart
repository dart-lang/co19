// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A symbol literal denotes a name that would be either a valid
/// declaration name, a valid library name, or `void`.
///
/// <symbolLiteral> ::=
///   '#' (<identifier> ('.' <identifier>)* | <operator> | 'void')
///
/// @description Checks that it is a compile-time error if a reserved word other
/// than `void` is used in a symbol literal. Test also reserved words, including
/// `void`, as a part of a symbol literal of the form `#id1.id2...idn`.
/// @author sgrekhov22@gmail.com

main() {
  var v1 = #assert;
//          ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v2 = #break;
//          ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v3 = #case;
//          ^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v4 = #catch;
//          ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v5 = #class;
//          ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v6 = #const;
//          ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v7 = #continue;
//          ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v8 = #default;
//          ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v9 = #do;
//          ^^
// [analyzer] unspecified
// [cfe] unspecified

  var v10 = #else;
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v11 = #enum;
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v12 = #extends;
//           ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v13 = #false;
//           ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v14 = #final;
//           ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v15 = #finally;
//           ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v16 = #for;
//           ^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v17 = #if;
//           ^^
// [analyzer] unspecified
// [cfe] unspecified

  var v18 = #in;
//           ^^
// [analyzer] unspecified
// [cfe] unspecified

  var v19 = #is;
//           ^^
// [analyzer] unspecified
// [cfe] unspecified

  var v20 = #new;
//           ^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v21 = #null;
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v22 = #rethrow;
//           ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v23 = #return;
//           ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v24 = #super;
//           ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v25 = #switch;
//           ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v26 = #this;
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v27 = #throw;
//           ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v28 = #true;
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v29 = #try;
//           ^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v30 = #var;
//           ^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v31 = #while;
//           ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v32 = #with;
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v33 = #foo.class;
//               ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  var v34 = #foo.void;
//               ^^^^
// [analyzer] unspecified
// [cfe] unspecified
}
