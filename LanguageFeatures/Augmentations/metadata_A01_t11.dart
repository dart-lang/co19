// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An augmenting declaration can have metadata attached to it.
///
/// @description Check that metadata of an augmenting declaration is evaluated.
/// Test that it is a compile-time error if an annotation of an augmenting
/// declaration is a constant expression whose evaluation throws. Test enum
/// values.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

class Meta {
  const Meta(bool ok) : assert(ok);
}

enum E {
  @Meta(true)
  e0;
}

augment enum E {
  @Meta(false)
// ^^^^^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  e1;
}

main() {
  print(E);
}
