// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An augmenting declaration can have metadata attached to it.
///
/// @description Check that metadata of an augmenting declaration is evaluated.
/// Test that it is a compile-time error if an annotation of an augmenting
/// declaration is a constant expression whose evaluation throws. Test
/// class-like declarations.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

class Meta {
  const Meta(bool ok) : assert(ok);
}

class C {}

/**/@Meta(false)
//   ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
augment class C {}

mixin M {}

/**/@Meta(false)
//   ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
augment mixin M {}

enum E {
  e0;
}

/**/@Meta(false)
//   ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
augment enum E {
  ;
}

class A {}

extension Ext on A {}

/**/@Meta(false)
//   ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
augment extension Ext {}

extension type ET(int id) {}

/**/@Meta(false)
//   ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
augment extension type ET {}

main() {
  print(C);
  print(M);
  print(E);
  print(A);
  print(ET);
}
