// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An augmenting declaration can have metadata attached to it.
///
/// @description Check that metadata of an augmenting declaration is evaluated.
/// Test that it is a compile-time error if an annotation of an augmenting
/// declaration is a constant expression whose evaluation throws. Test
/// variables.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations,enhanced-parts

library metadata_A01_t01;

part 'metadata_A01_t01_lib.dart';

class Meta {
  const Meta(bool ok) : assert(ok);
}

String topLevelVariable = "Top-level variable";

class C {
  static String staticVariable = "Static variable";
  String instanceVariable = "Instance variable";
}

mixin M {
  static String staticVariable = "Static variable";
  String instanceVariable = "Instance variable";
}

enum E {
  e0;

  static String staticVariable = "Static variable";
  final String instanceVariable = "Instance variable";
}

class A {}

extension Ext on A {
  static String staticVariable = "Static variable";
}

extension type ET(String instanceVariable) {
  static String staticVariable = "Static variable";
}

main() {
  print(C);
  print(M);
  print(E);
  print(A);
  print(ET);
}
