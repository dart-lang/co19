// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An external function is a function whose body is provided
/// separately from its declaration. An external function may be a top-level
/// function, a method, a getter, a setter, or a non-redirecting constructor.
///
/// @description Checks that it is a compile-time error to declare an `external`
/// method, getter or operator of a class with an `async`, `async*` or `sync*`
/// modifier
/// @author sgrekhov22@gmail.com

class C {
  external Future<int> im1() async;
//                                ^
// [analyzer] unspecified
// [cfe] unspecified

  external Future<int> get ig1 async;
//                                  ^
// [analyzer] unspecified
// [cfe] unspecified

  external Stream<int> im2() async*;
//                                 ^
// [analyzer] unspecified
// [cfe] unspecified

  external Stream<int> get ig2 async*;
//                                   ^
// [analyzer] unspecified
// [cfe] unspecified

  external Iterable<int> im3() sync*;
//                                  ^
// [analyzer] unspecified
// [cfe] unspecified

  external Iterable<int> get ig3 sync*;
//                                    ^
// [analyzer] unspecified
// [cfe] unspecified

  external static Future<int> sm1() async;
//                                       ^
// [analyzer] unspecified
// [cfe] unspecified

  external static Future<int> get sg1 async;
//                                         ^
// [analyzer] unspecified
// [cfe] unspecified

  external static Stream<int> sm2() async*;
//                                        ^
// [analyzer] unspecified
// [cfe] unspecified

  external static Stream<int> get sg2 async*;
//                                          ^
// [analyzer] unspecified
// [cfe] unspecified

  external static Iterable<int> sm3() sync*;
//                                         ^
// [analyzer] unspecified
// [cfe] unspecified

  external static Iterable<int> get sg3 sync*;
//                                           ^
// [analyzer] unspecified
// [cfe] unspecified

  external Future<int> operator +(int other) async;
//                                                ^
// [analyzer] unspecified
// [cfe] unspecified

  external Stream<int> operator -(int other) async*;
//                                                 ^
// [analyzer] unspecified
// [cfe] unspecified

  external Iterable<int> operator *(int other) sync*;
//                                                  ^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(C);
}
