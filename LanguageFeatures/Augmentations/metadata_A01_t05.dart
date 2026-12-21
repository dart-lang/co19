// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An augmenting declaration can have metadata attached to it.
///
/// @description Check that metadata of an augmenting declaration is evaluated.
/// Test that it is a compile-time error if an annotation of an augmenting
/// declaration is a constant expression whose evaluation throws. Test setters.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations,enhanced-parts

library metadata_A01_t05;

part 'metadata_A01_t05_lib.dart';

class Meta {
  const Meta(bool ok) : assert(ok);
}

void set topLevelSetter(String _) {}

class C {
  static void set staticSetter(String _) {}
  void set instanceSetter(String _);
}

mixin M {
  static void set staticSetter(String _) {}
  void set instanceSetter(String _);
}

enum E {
  e0;

  static void set staticSetter(String _) {}
  void set instanceSetter(String _);
}

class A {}

extension Ext on A {
  static void set staticSetter(String _) {}
  void set instanceSetter(String _);
}

extension type ET(int id) {
  static void set staticSetter(String _) {}
  void set instanceSetter(String _);
}

main() {
  print(C);
  print(M);
  print(E);
  print(A);
  print(ET);
}
