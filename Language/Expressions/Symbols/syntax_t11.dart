// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A symbol literal denotes a name that would be either a valid
/// declaration name, a valid library name, or `void`.
///
/// <symbolLiteral> ::=
///   '#' (<identifier> ('.' <identifier>)* | <operator> | 'void')
/// ...
/// It is a compile-time error if either of the identifiers `await` or `yield`
/// is parsed as an <identifier> or a <typeIdentifier> in a function body
/// marked with either `async`, `async*`, or `sync*`.
///
/// @description Checks that it is a compile-time error if `await` or `yield`
/// is used as an identifier in a symbol literal in a function body marked with
/// `async`, `async*` or `sync*`.
/// @author sgrekhov22@gmail.com
/// @issue 65260

Future<void> testAsync() async {
  #await;
// ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  #yield;
// ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  #foo.await;
//     ^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

Future<Symbol> testAsyncArrow() async => #await;
//                                        ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

Stream<Symbol> testAsyncStar() async* {
  yield #await;
//       ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  yield #yield;
//       ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  yield #yield.foo;
//       ^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

Iterable<Symbol> testSyncStar() sync* {
  yield #await;
//       ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  yield #yield;
//       ^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  yield #foo.bar.yield;
//               ^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(testAsync);
  print(testAsyncArrow);
  print(testAsyncStar);
  print(testSyncStar);
}
