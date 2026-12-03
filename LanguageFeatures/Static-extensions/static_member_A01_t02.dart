// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion For the purpose of identifying the on-declaration of a given
/// extension, the types `FutureOr`, `void`, `dynamic`, and `Never` are not
/// considered to be classes, mixins, enums, or extension types, and neither are
/// record types or function types, with the exception of the types `Record` and
/// `Function`, which are considered to be classes.
///
/// Also note that none of the following types are classes:
/// - A type of the form T? for any type T.
/// - A type variable.
/// - An intersection type.
/// ...
/// In the case where `D` does not declare any static members whose basename is
/// the basename of `m`, and `D` does not declare any constructors named `C.m2`
/// where `m2` is the basename of `m`, let `M` be the set containing each
/// accessible extension whose on-declaration is `D`, and whose static members
/// include one with the name `m`, or which declares a constructor named `C.m`.
/// ...
/// An error occurs if `M` is empty, or `M` contains more than one member.
///
/// @description Checks that an extension which has no on-declaration is not
/// included in `M`. Test that it is a compile-time error to access its static
/// members via a declaration that occurs in its on-type.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import 'dart:async';

class C {}

typedef NullableC = C?;

extension Ext1 on C? {
  static String v = "Ext1.v";
}

extension Ext2 on FutureOr<C> {
  static String get g => "Ext2.g";
}

extension Ext3<T extends C> on T {
  static String m() => "Ext3.m()";
}

extension Ext4 on NullableC {
  static set s(String _) {}
}

extension Ext5 on (C,) {
  static String m2() => "Ext5.m2()";
}

extension Ext6 on C Function() {
  static String m3() => "Ext6.m3()";
}

extension Ext7 on (int, {String s}) {
  static String m4() => "Ext7.m4()";
}

extension Ext8 on void Function(int) {
  static String m5() => "Ext8.m5()";
}

main() {
  C.v;
//  ^
// [analyzer] unspecified
// [cfe] unspecified

  C.g;
//  ^
// [analyzer] unspecified
// [cfe] unspecified

  C.m();
//  ^
// [analyzer] unspecified
// [cfe] unspecified

  C.s = "";
//  ^
// [analyzer] unspecified
// [cfe] unspecified

  C.m2();
//  ^^
// [analyzer] unspecified
// [cfe] unspecified

  C.m3();
//  ^^
// [analyzer] unspecified
// [cfe] unspecified

  Record.m4();
//       ^^
// [analyzer] unspecified
// [cfe] unspecified

  Function.m5();
//         ^^
// [analyzer] unspecified
// [cfe] unspecified
}
