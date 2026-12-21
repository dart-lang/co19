// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An augmenting declaration can have metadata attached to it.
///
/// @description Check that augmenting metadata does not replace the metadata of
/// the introductory declaration. Test that it is a compile-time error if an
/// annotation of the introductory declaration is a constant expression whose
/// evaluation throws, even if the augmenting declaration has metadata too. Test
/// constructors.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

// ignore_for_file: unused_element

library metadata_A01_t13;

class Meta {
  const Meta(bool ok) : assert(ok);
}

class C {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  C() {}
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  C._private() {}
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  C.redirect() : this();
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  factory C.factory1() => C();
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  factory C.factory2() = C;
}

augment class C {
  @Meta(true)
  augment C();
  @Meta(true)
  augment C._private();
  @Meta(true)
  augment C.redirect();
  @Meta(true)
  augment factory C.factory1();
  @Meta(true)
  augment factory C.factory2();
}

enum E {
  e0;

  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  const E();
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  const E._private();
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  const E.redirect() : this();
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  factory E.factory1() => E.e0;
}

augment enum E {
  ;
  @Meta(true)
  augment const E();
  @Meta(true)
  augment const E._private();
  @Meta(true)
  augment const E.redirect();
  @Meta(true)
  augment factory E.factory1();
}

extension type ET._(int id) {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  ET(this.id) {}
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  ET._private(this.id) {}
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  ET.redirect() : this(0);
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  factory ET.factory1() => ET(0);
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  factory ET.factory2(int id) = ET;
}

augment extension type ET {
  @Meta(true)
  augment ET(int id);
  @Meta(true)
  augment ET._private(int id);
  @Meta(true)
  augment ET.redirect();
  @Meta(true)
  augment factory ET.factory1();
  @Meta(true)
  augment factory ET.factory2(int id);
}

main() {
  print(C);
  print(E);
  print(ET);
}
