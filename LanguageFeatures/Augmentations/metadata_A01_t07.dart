// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An augmenting declaration can have metadata attached to it.
///
/// @description Check that metadata of an augmenting declaration is evaluated.
/// Test that it is a compile-time error if an annotation of an augmenting
/// declaration is a constant expression whose evaluation throws. Test
/// functions.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations,enhanced-parts

library metadata_A01_t07;

part 'metadata_A01_t07_lib.dart';

class Meta {
  const Meta(bool ok) : assert(ok);
}

void topLevelFunction() {}

class C {
  static void staticMethod() {}
  void instanceMethod();
}

mixin M {
  static void staticMethod() {}
  void instanceMethod();
}

enum E {
  e0;

  static void staticMethod() {}
  void instanceMethod();
}

class A {}

extension Ext on A {
  static void staticMethod() {}
  void instanceMethod();
}

extension type ET(int id) {
  static void staticMethod() {}
  void instanceMethod();
}

main() {
  print(C);
  print(M);
  print(E);
  print(A);
  print(ET);
}
