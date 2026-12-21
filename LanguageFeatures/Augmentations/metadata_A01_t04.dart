// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An augmenting declaration can have metadata attached to it.
///
/// @description Check that augmenting metadata does not replace the metadata of
/// the introductory declaration. Test that it is a compile-time error if an
/// annotation of the introductory declaration is a constant expression whose
/// evaluation throws, even if the augmenting declaration has metadata too. Test
/// getters.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations,enhanced-parts

library metadata_A01_t04;

part 'metadata_A01_t04_lib.dart';

class Meta {
  const Meta(bool ok) : assert(ok);
}

/**/@Meta(false)
//   ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
String get topLevelGetter => "Top-level getter";

class C {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static String get staticGetter => "Static getter";
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  String get instanceGetter => "Instance getter";
}

mixin M {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static String get staticGetter => "Static getter";
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  String get instanceGetter => "Instance getter";
}

enum E {
  e0;

  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static String get staticGetter => "Static getter";
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  String get instanceGetter => "Instance getter";
}

class A {}

extension Ext on A {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static String get staticGetter => "Static getter";
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  String get instanceGetter => "Instance getter";
}

extension type ET(int id) {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static String get staticGetter => "Static getter";
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  String get instanceGetter => "Instance getter";
}

main() {
  print(C);
  print(M);
  print(E);
  print(A);
  print(ET);
}
