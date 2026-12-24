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
/// variable by a pattern assignment.
/// @author sgrekhov22@gmail.com

import '../../Utils/static_type_helper.dart';

class C {
  void test() {
    (_ as D) = this;
    this.expectStaticType<Exactly<D>>();
  }
}

class D extends C {}

mixin M {
  void test() {
    (_ as MO) = this;
    this.expectStaticType<Exactly<MO>>();
  }
}

class MO with M {}

mixin class MC {
  void test() {
    (_ as MCO) = this;
    this.expectStaticType<Exactly<MCO>>();
  }
}

class MCO extends MC {}

extension type ET(num n) implements Object {
  void test() {
    (_ as ET2) = this;
    this.expectStaticType<Exactly<ET2>>();
  }
}

extension type ET2(int n) implements ET {}

extension Ext on Object? {
  void testNullAssert() {
    (_!) = this;
    this.expectStaticType<Exactly<Object>>();
  }

  void testCast() {
    (_ as int) = this;
    this.expectStaticType<Exactly<int>>();
  }
}

main() {
  D().test();
  MO().test();
  MCO().test();
  ET2(2).test();
  3.testNullAssert();
  4.testCast();
}
