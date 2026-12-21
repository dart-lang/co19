// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An augmenting declaration can have metadata attached to it.
///
/// @description Check that augmenting metadata does not replace the metadata of
/// the introductory declaration. Test that it is a compile-time error if an
/// annotation of the introductory declaration is a constant expression whose
/// evaluation throws, even if the augmenting declaration has metadata too. Test
/// class-like declarations.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

class Meta {
  const Meta(bool ok) : assert(ok);
}

/**/@Meta(false)
//   ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
class C {}

@Meta(true)
augment class C {}

/**/@Meta(false)
//   ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
mixin M {}

@Meta(true)
augment mixin M {}

/**/@Meta(false)
//   ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
enum E {
  e0;
}

@Meta(true)
augment enum E {
  ;
}

class A {}

/**/@Meta(false)
//   ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
extension Ext on A {}

@Meta(true)
augment extension Ext {}

/**/@Meta(false)
//   ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
extension type ET(int id) {}

@Meta(true)
augment extension type ET {}

main() {
  print(C);
  print(M);
  print(E);
  print(A);
  print(ET);
}
