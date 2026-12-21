// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An external function is a function whose body is provided
/// separately from its declaration. An external function may be a top-level
/// function, a method, a getter, a setter, or a non-redirecting constructor.
///
/// @description Checks that it is a compile-time error to declare an `external`
/// setter or constructor with an `async`, `async*` or `sync*` modifier
/// @author sgrekhov22@gmail.com

external void set s1(int _) async;
//                          ^
// [analyzer] unspecified
// [cfe] unspecified

external void set s2(int _) async*;
//                          ^
// [analyzer] unspecified
// [cfe] unspecified

external void set s3(int _) sync*;
//                          ^
// [analyzer] unspecified
// [cfe] unspecified

class C {
  external C() async;
//                  ^
// [analyzer] unspecified
// [cfe] unspecified

  external C.n1() async*;
//                      ^
// [analyzer] unspecified
// [cfe] unspecified

  external C.n2() sync*;
//                     ^
// [analyzer] unspecified
// [cfe] unspecified

  external factory C.f1() async;
//                        ^
// [analyzer] unspecified
// [cfe] unspecified

  external factory C.f2() async*;
//                        ^
// [analyzer] unspecified
// [cfe] unspecified

  external factory C.f3() sync*;
//                        ^
// [analyzer] unspecified
// [cfe] unspecified

  external void set s1(int _) async;
//                            ^
// [analyzer] unspecified
// [cfe] unspecified

  external void set s2(int _) async*;
//                            ^
// [analyzer] unspecified
// [cfe] unspecified

  external void set s3(int _) sync*;
//                            ^
// [analyzer] unspecified
// [cfe] unspecified

  external static void set s4(int _) async;
//                                   ^
// [analyzer] unspecified
// [cfe] unspecified

  external static void set s5(int _) async*;
//                                   ^
// [analyzer] unspecified
// [cfe] unspecified

  external static void set s6(int _) sync*;
//                                   ^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  s1 = 1;
  s2 = 2;
  s3 = 3;
  print(C);
}
