// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion If a declaration d named n is in the namespace induced by a
/// scope S, then d hides any declaration named n that is available in the
/// lexically enclosing scope of S.
///
/// @description Checks that a local variable and a type parameter can hide a
/// function type alias declared using the old function type syntax and no
/// error is produced.
/// @author sgrekhov22@gmail.com

// @dart=3.15

import "../../../Utils/expect.dart";

typedef foo();
typedef Foo();

class C<Foo> {
  Foo? f;
  C(Foo bar) {
    Foo x = bar;
    f = x;
  }
}

main() {
  var foo = 1;
  Expect.equals(1, foo);
  Expect.equals(1, C<int>(1).f);
}
