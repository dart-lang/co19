// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An augmenting declaration can have metadata attached to it.
///
/// @description Check that metadata of an augmenting declaration is evaluated.
/// Test that it is a compile-time error if an annotation of an augmenting
/// declaration is a constant expression whose evaluation throws. Test getters.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations,enhanced-parts

library metadata_A01_t03;

part 'metadata_A01_t03_lib.dart';

class Meta {
  const Meta(bool ok) : assert(ok);
}

String get topLevelGetter => "Top-level getter";

class C {
  static String get staticGetter => "Static getter";
  String get instanceGetter => "Instance getter";
}

mixin M {
  static String get staticGetter => "Static getter";
  String get instanceGetter => "Instance getter";
}

enum E {
  e0;

  static String get staticGetter => "Static getter";
  String get instanceGetter => "Instance getter";
}

class A {}

extension Ext on A {
  static String get staticGetter => "Static getter";
  String get instanceGetter => "Instance getter";
}

extension type ET(int id) {
  static String get staticGetter => "Static getter";
  String get instanceGetter => "Instance getter";
}

main() {
  print(C);
  print(M);
  print(E);
  print(A);
  print(ET);
}
