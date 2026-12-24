// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion The reserved word `this`, when defined, denotes the current
/// instance of the enclosing class, and hence it is known that if `this is T`
/// yields true then it is sound to promote the static type of `this` as if
/// `this` had been a local variable, and similarly for all other situations
/// where the local variable would be promoted.
///
/// @description Checks that `this` is promoted in the same way as a local
/// variable by the comparisons `this != null` and `this == null`.
/// @author sgrekhov22@gmail.com

import '../../Utils/static_type_helper.dart';

extension Ext on Object? {
  void test() {
    if (this != null) {
      this.expectStaticType<Exactly<Object>>();
    } else {
      this.expectStaticType<Exactly<Object?>>();
    }
    if (this == null) {
      this.expectStaticType<Exactly<Object?>>();
    } else {
      this.expectStaticType<Exactly<Object>>();
    }
    if (this == null) return;
    this.expectStaticType<Exactly<Object>>();
  }
}

main() {
  1.test();
  null.test();
}
