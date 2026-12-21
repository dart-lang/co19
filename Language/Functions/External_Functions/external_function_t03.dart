// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An external function is a function whose body is provided
/// separately from its declaration. An external function may be a top-level
/// function, a method, a getter, a setter, or a non-redirecting constructor.
///
/// @description Checks that it is a compile-time error to declare an `external`
/// top-level function or getter with an `async`, `async*` or `sync*` modifier
/// @author sgrekhov22@gmail.com

external void f1() async;
//                      ^
// [analyzer] unspecified
// [cfe] unspecified

external Future<int> f2() async;
//                             ^
// [analyzer] unspecified
// [cfe] unspecified

external Stream<int> f3() async*;
//                              ^
// [analyzer] unspecified
// [cfe] unspecified

external Iterable<int> f4() sync*;
//                               ^
// [analyzer] unspecified
// [cfe] unspecified

external Future<int> get g1 async;
//                               ^
// [analyzer] unspecified
// [cfe] unspecified

external Stream<int> get g2 async*;
//                                ^
// [analyzer] unspecified
// [cfe] unspecified

external Iterable<int> get g3 sync*;
//                                 ^
// [analyzer] unspecified
// [cfe] unspecified

main() {
  print(f1);
  print(f2);
  print(f3);
  print(f4);
  print(g1);
  print(g2);
  print(g3);
}
