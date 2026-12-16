// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An augmenting declaration can have metadata attached to it.
///
/// @description Check that metadata of an augmenting declaration is evaluated.
/// Test that it is a compile-time error if an annotation of an augmenting
/// declaration is a constant expression whose evaluation throws. Test
/// constructors.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

// ignore_for_file: unused_element

library metadata_A01_t12;

class Meta {
  const Meta(bool ok) : assert(ok);
}

class C {
  C() {}
  C._private() {}
  C.redirect() : this();
  factory C.factory1() => C();
  factory C.factory2() = C;
}

augment class C {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment C();
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment C._private();
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment C.redirect();
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment factory C.factory1();
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment factory C.factory2();
}

enum E {
  e0;

  const E();
  const E._private();
  const E.redirect() : this();
  factory E.factory1() => E.e0;
}

augment enum E {
  ;
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment const E();
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment const E._private();
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment const E.redirect();
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment factory E.factory1();
}

extension type ET._(int id) {
  ET(this.id) {}
  ET._private(this.id) {}
  ET.redirect() : this(0);
  factory ET.factory1() => ET(0);
  factory ET.factory2(int id) = ET;
}

augment extension type ET {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment ET(int id);
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment ET._private(int id);
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment ET.redirect();
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment factory ET.factory1();
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  augment factory ET.factory2(int id);
}

main() {
  print(C);
  print(E);
  print(ET);
}
