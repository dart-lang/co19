// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion It is a compile-time error to declare a constructor in an
/// extension whose on-type is not regular-bounded, assuming that the type
/// arguments substituted for the type parameters declared by the extension
/// satisfy the bounds on the parameters.
///
/// @description Checks that it is a compile-time error to declare a factory
/// constructor in an extension whose on-type is not regular-bounded. Test an
/// extension type. Note that an extension type cannot be super-bounded, so the
/// on-types below are compile-time errors on their own.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

extension type ET<X extends ET<X>>._(int _) {}

extension Ext1 on ET<dynamic> {
//                   ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  factory foo() => throw 0;
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension Ext2 on ET<void> {
//                   ^^^^
// [analyzer] unspecified
// [cfe] unspecified
  factory() => throw 0;
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension Ext3 on ET<Object?> {
//                   ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  factory foo(int v) = ET<Never>._;
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(ET);
//      ^^
// [analyzer] unspecified
// [cfe] unspecified
}
