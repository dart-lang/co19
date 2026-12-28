// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion More precisely, a function or constructor declaration
/// (introductory or augmenting) is incomplete if all of:
/// - It has no body. That means no `{ ... }` or `=> ...;` but only `;`.
/// - The function is not marked `external`. An `external` function is
///   considered to have a body, just not one that is visible as Dart code.
/// - There is no redirection, initializer list, initializing formals, or super
///   parameters. Obviously, this only applies to constructor declarations.
///
/// If a declaration is not incomplete then it is complete.
///
/// It's a compile-time error if an augmentation is complete and any declaration
/// before it in the augmentation chain is also complete.
///
/// @description Checks that it is a compile-time error to augment a complete
/// function by a function with an `async`, `async*` or `sync*` body, and to
/// augment a complete `async`, `async*` or `sync*` function by a function with
/// a body.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

import 'dart:async';

Future<void> topLevelFunction1() => Future.value();

/**/augment Future<void> topLevelFunction1() async {}
//  ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

Future<void> topLevelFunction2() async {}

/**/augment Future<void> topLevelFunction2() => Future.value();
//  ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

Future<void> topLevelFunction3() async {}

/**/augment Future<void> topLevelFunction3() async {}
//  ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

Stream<int> topLevelFunction4() => Stream.empty();

/**/augment Stream<int> topLevelFunction4() async* {}
//  ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

Stream<int> topLevelFunction5() async* {}

/**/augment Stream<int> topLevelFunction5() => Stream.empty();
//  ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

Stream<int> topLevelFunction6() async* {}

/**/augment Stream<int> topLevelFunction6() async* {}
//  ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

Iterable<int> topLevelFunction7() => [];

/**/augment Iterable<int> topLevelFunction7() sync* {}
//  ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

Iterable<int> topLevelFunction8() sync* {}

/**/augment Iterable<int> topLevelFunction8() => [];
//  ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

Iterable<int> topLevelFunction9() sync* {}

/**/augment Iterable<int> topLevelFunction9() sync* {}
//  ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

class C {
  static Future<void> staticMethod1() => Future.value();
  static Future<void> staticMethod2() async {}
  Future<void> instanceMethod1() => Future.value();
  Future<void> instanceMethod2() async {}
}

augment class C {
  augment static Future<void> staticMethod1() async {}
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment static Future<void> staticMethod2() => Future.value();
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment Future<void> instanceMethod1() async {}
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment Future<void> instanceMethod2() => Future.value();
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

mixin M {
  static Future<void> staticMethod1() => Future.value();
  static Future<void> staticMethod2() async {}
  Future<void> instanceMethod1() => Future.value();
  Future<void> instanceMethod2() async {}
}

augment mixin M {
  augment static Future<void> staticMethod1() async {}
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment static Future<void> staticMethod2() => Future.value();
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment Future<void> instanceMethod1() async {}
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment Future<void> instanceMethod2() => Future.value();
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

enum E {
  e0;

  static Future<void> staticMethod1() => Future.value();
  static Future<void> staticMethod2() async {}
  Future<void> instanceMethod1() => Future.value();
  Future<void> instanceMethod2() async {}
}

augment enum E {
  ;
  augment static Future<void> staticMethod1() async {}
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment static Future<void> staticMethod2() => Future.value();
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment Future<void> instanceMethod1() async {}
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment Future<void> instanceMethod2() => Future.value();
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

class A {}

extension Ext on A {
  static Future<void> staticMethod1() => Future.value();
  static Future<void> staticMethod2() async {}
  Future<void> instanceMethod1() => Future.value();
  Future<void> instanceMethod2() async {}
}

augment extension Ext {
  augment static Future<void> staticMethod1() async {}
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment static Future<void> staticMethod2() => Future.value();
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment Future<void> instanceMethod1() async {}
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment Future<void> instanceMethod2() => Future.value();
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension type ET(int _) {
  static Future<void> staticMethod1() => Future.value();
  static Future<void> staticMethod2() async {}
  Future<void> instanceMethod1() => Future.value();
  Future<void> instanceMethod2() async {}
}

augment extension type ET {
  augment static Future<void> staticMethod1() async {}
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment static Future<void> staticMethod2() => Future.value();
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment Future<void> instanceMethod1() async {}
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  augment Future<void> instanceMethod2() => Future.value();
//^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(topLevelFunction1);
  print(topLevelFunction2);
  print(topLevelFunction3);
  print(topLevelFunction4);
  print(topLevelFunction5);
  print(topLevelFunction6);
  print(topLevelFunction7);
  print(topLevelFunction8);
  print(topLevelFunction9);
  print(C);
  print(M);
  print(E);
  print(A);
  print(ET);
}
