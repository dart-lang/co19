// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An augmenting declaration can have metadata attached to it.
///
/// @description Check that augmenting metadata does not replace the metadata of
/// the introductory declaration. Test that it is a compile-time error if an
/// annotation of the introductory declaration is a constant expression whose
/// evaluation throws, even if the augmenting declaration has metadata too. Test
/// variables.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations,enhanced-parts

library metadata_A01_t02;

part 'metadata_A01_t02_lib.dart';

class Meta {
  const Meta(bool ok) : assert(ok);
}

/**/@Meta(false)
//   ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
String topLevelVariable = "Top-level variable";

class C {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static String staticVariable = "Static variable";
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  String instanceVariable = "Instance variable";
}

mixin M {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static String staticVariable = "Static variable";
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  String instanceVariable = "Instance variable";
}

enum E {
  e0;

  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static String staticVariable = "Static variable";
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  final String instanceVariable = "Instance variable";
}

class A {}

extension Ext on A {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static String staticVariable = "Static variable";
}

extension type ET(String instanceVariable) {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static String staticVariable = "Static variable";
}

main() {
  print(C);
  print(M);
  print(E);
  print(A);
  print(ET);
}
