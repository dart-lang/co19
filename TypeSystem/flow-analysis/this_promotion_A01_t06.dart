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
/// variable by a pattern in a switch statement.
/// @author sgrekhov22@gmail.com

import '../../Utils/static_type_helper.dart';

class C {
  void test() {
    switch (this) {
      case D():
        this.expectStaticType<Exactly<D>>();
      default:
        this.expectStaticType<Exactly<C>>();
    }
    this.expectStaticType<Exactly<C>>();
  }
}

class D extends C {}

mixin M {
  void test() {
    switch (this) {
      case MO():
        this.expectStaticType<Exactly<MO>>();
      default:
        this.expectStaticType<Exactly<M>>();
    }
    this.expectStaticType<Exactly<M>>();
  }
}

class MO with M {}

class MA with M {}

mixin class MC {
  void test() {
    switch (this) {
      case MCO():
        this.expectStaticType<Exactly<MCO>>();
      default:
        this.expectStaticType<Exactly<MC>>();
    }
    this.expectStaticType<Exactly<MC>>();
  }
}

class MCO extends MC {}

extension type ET(num n) implements Object {
  void test() {
    switch (this) {
      case ET2():
        this.expectStaticType<Exactly<ET2>>();
      default:
        this.expectStaticType<Exactly<ET>>();
    }
    this.expectStaticType<Exactly<ET>>();
  }
}

extension type ET2(int n) implements ET {}

extension Ext on Object? {
  void test() {
    switch (this) {
      case String():
        this.expectStaticType<Exactly<String>>();
      case _?:
        this.expectStaticType<Exactly<Object>>();
      default:
        this.expectStaticType<Exactly<Object?>>();
    }
  }
}

main() {
  C().test();
  D().test();
  MO().test();
  MA().test();
  MC().test();
  MCO().test();
  ET(1.5).test();
  ET2(2).test();
  null.test();
  1.test();
  "s".test();
}
