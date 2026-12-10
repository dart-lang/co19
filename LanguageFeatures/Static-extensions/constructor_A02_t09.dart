// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion It is a compile-time error if an extension declares a constructor
/// which is generative. These constructors are only supported inside the type
/// introducing membered declaration of whose type they are creating instances.
///
/// @description Checks that it is a compile-time error if an enum value
/// declaration invokes a constructor declared in an extension whose
/// on-declaration is the enum, because such a constructor is not a generative
/// constructor of the enum.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

enum E1 {
  e0,
  e1.foo();
//^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  E1();
}

extension ExtE1 on E1 {
  factory foo() => E1.e0;
}

enum E2 {
  e0.named(),
  e1(),
//^^
// [analyzer] unspecified
// [cfe] unspecified
  e2.new(),
//^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  e3;
//^^
// [analyzer] unspecified
// [cfe] unspecified

  E2.named();
}

extension ExtE2 on E2 {
  factory() => E2.e0;
}

enum E3<X> {
  e0<int>(),
  e1<String>.foo(),
//^^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  e2.foo();
//^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  E3();
}

extension ExtE3<T> on E3<T> {
  factory foo() => E3.e0 as E3<T>;
}

main() {
  print(E1);
  print(E2);
  print(E3);
}
