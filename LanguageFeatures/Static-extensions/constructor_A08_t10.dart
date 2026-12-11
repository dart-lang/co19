// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion It is a compile-time error if a redirecting factory constructor
/// declared in an extension has a redirection target which is not a subtype of
/// the un-instantiated on-type of the extension (after inference has been
/// performed).
///
/// In addition, all of the usual compile-time errors associated with
/// declarations of redirecting factory constructors continue to apply.
///
/// @description Checks that it is a compile-time error if a constant
/// redirecting factory constructor declared in an extension redirects to a
/// constant generative constructor of an abstract class, of an abstract mixin
/// class or of an enum.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

abstract class A1 {
  const A1();
  const A1.named();
}

abstract class A2<T> {
  const A2();
  const A2.named();
}

abstract mixin class AMC1 {
  const AMC1();
  const AMC1.named();
}

abstract mixin class AMC2<T> {
  const AMC2();
  const AMC2.named();
}

enum E1 {
  e0,
  e1.named();

  const E1();
  const E1.named();
}

enum E2<T> {
  e0,
  e1.named();

  const E2();
  const E2.named();
}

extension ExtA1 on A1 {
  const factory foo() = A1.new;
//                      ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const factory bar() = A1.named;
//                      ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension ExtA2<T> on A2<T> {
  const factory foo() = A2<T>.new;
//                      ^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const factory bar() = A2<T>.named;
//                      ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const factory baz() = A2.named;
//                      ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension ExtAMC1 on AMC1 {
  const factory foo() = AMC1.new;
//                      ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const factory bar() = AMC1.named;
//                      ^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension ExtAMC2<T> on AMC2<T> {
  const factory foo() = AMC2<T>.new;
//                      ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const factory bar() = AMC2<T>.named;
//                      ^^^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const factory baz() = AMC2.named;
//                      ^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension ExtE1 on E1 {
  const factory foo() = E1.new;
//                      ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const factory bar() = E1.named;
//                      ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension ExtE2<T> on E2<T> {
  const factory foo() = E2<T>.new;
//                      ^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const factory bar() = E2<T>.named;
//                      ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const factory baz() = E2.named;
//                      ^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(A1);
  print(A2);
  print(AMC1);
  print(AMC2);
  print(E1);
  print(E2);
}
