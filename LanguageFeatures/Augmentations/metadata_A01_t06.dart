// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An augmenting declaration can have metadata attached to it.
///
/// @description Check that augmenting metadata does not replace the metadata of
/// the introductory declaration. Test that it is a compile-time error if an
/// annotation of the introductory declaration is a constant expression whose
/// evaluation throws, even if the augmenting declaration has metadata too. Test
/// setters.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations,enhanced-parts
library metadata_A01_t06;

part 'metadata_A01_t06_lib.dart';

class Meta {
  const Meta(bool ok) : assert(ok);
}

  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
void set topLevelSetter(String _) {}

class C {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static void set staticSetter(String _) {}
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  void set instanceSetter(String _);
}

mixin M {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static void set staticSetter(String _) {}
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  void set instanceSetter(String _);
}

enum E {
  e0;

  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static void set staticSetter(String _) {}
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  void set instanceSetter(String _);
}

class A {}

extension Ext on A {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static void set staticSetter(String _) {}
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  void set instanceSetter(String _);
}

extension type ET(int id) {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  static void set staticSetter(String _) {}
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  void set instanceSetter(String _);
}

main() {
  print(C);
  print(M);
  print(E);
  print(A);
  print(ET);
}
