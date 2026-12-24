// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion The reserved word `this`, when defined, denotes the current
/// instance of the enclosing class, and hence it is known that if `this is T`
/// yields true then it is sound to promote the static type of `this` as if
/// `this` had been a local variable, and similarly for all other situations
/// where the local variable would be promoted.
///
/// @description Checks that `this` is promoted by a type test `this is T` in
/// the same way as a local variable: in the `true` continuation of `this is T`
/// and in the `false` continuation of `this is! T`. Test classes, mixins, mixin
/// classes, enums, extension types and extensions.
/// @author sgrekhov22@gmail.com

import '../../Utils/static_type_helper.dart';

class C {
  void test() {
    if (this is D) {
      this.expectStaticType<Exactly<D>>();
    } else {
      this.expectStaticType<Exactly<C>>();
    }
    if (this is! D) {
      this.expectStaticType<Exactly<C>>();
    } else {
      this.expectStaticType<Exactly<D>>();
    }
    this is D
        ? this.expectStaticType<Exactly<D>>()
        : this.expectStaticType<Exactly<C>>();
    if (this is D && this.expectStaticType<Exactly<D>>() == this) {}
    if (this is! D || this.expectStaticType<Exactly<D>>() == this) {}
    this.expectStaticType<Exactly<C>>();
    if (this is! D) return;
    this.expectStaticType<Exactly<D>>();
  }
}

class D extends C {}

mixin M {
  void test() {
    if (this is MO) {
      this.expectStaticType<Exactly<MO>>();
    } else {
      this.expectStaticType<Exactly<M>>();
    }
    this is MO
        ? this.expectStaticType<Exactly<MO>>()
        : this.expectStaticType<Exactly<M>>();
    if (this is MO && this.expectStaticType<Exactly<MO>>() == this) {}
    if (this is! MO || this.expectStaticType<Exactly<MO>>() == this) {}
    this.expectStaticType<Exactly<M>>();
    if (this is! MO) return;
    this.expectStaticType<Exactly<MO>>();
  }
}

class MO with M {}

mixin class MC {
  void test() {
    if (this is MCO) {
      this.expectStaticType<Exactly<MCO>>();
    } else {
      this.expectStaticType<Exactly<MC>>();
    }
    this is MCO
        ? this.expectStaticType<Exactly<MCO>>()
        : this.expectStaticType<Exactly<MC>>();
    if (this is MCO && this.expectStaticType<Exactly<MCO>>() == this) {}
    if (this is! MCO || this.expectStaticType<Exactly<MCO>>() == this) {}
    this.expectStaticType<Exactly<MC>>();
    if (this is! MCO) return;
    this.expectStaticType<Exactly<MCO>>();
  }
}

class MCO extends MC {}

mixin EM {
  void test() {
    if (this is E) {
      this.expectStaticType<Exactly<E>>();
    } else {
      this.expectStaticType<Exactly<EM>>();
    }
    this.expectStaticType<Exactly<EM>>();
    if (this is! E) return;
    this.expectStaticType<Exactly<E>>();
  }
}

enum E with EM {
  e0;
}

extension type ET(num n) implements Object {
  void test() {
    if (this is ET2) {
      this.expectStaticType<Exactly<ET2>>();
    } else {
      this.expectStaticType<Exactly<ET>>();
    }
    this is ET2
        ? this.expectStaticType<Exactly<ET2>>()
        : this.expectStaticType<Exactly<ET>>();
    if (this is ET2 && this.expectStaticType<Exactly<ET2>>() == this) {}
    if (this is! ET2 || this.expectStaticType<Exactly<ET2>>() == this) {}
    this.expectStaticType<Exactly<ET>>();
    if (this is! ET2) return;
    this.expectStaticType<Exactly<ET2>>();
  }
}

extension type ET2(int n) implements ET {}

extension Ext on num {
  void test() {
    if (this is int) {
      this.expectStaticType<Exactly<int>>();
    } else {
      this.expectStaticType<Exactly<num>>();
    }
    this is int
        ? this.expectStaticType<Exactly<int>>()
        : this.expectStaticType<Exactly<num>>();
    if (this is int && this.expectStaticType<Exactly<int>>().isEven) {}
    if (this is! int || this.expectStaticType<Exactly<int>>().isEven) {}
    this.expectStaticType<Exactly<num>>();
    if (this is! int) return;
    this.expectStaticType<Exactly<int>>();
  }
}

main() {
  C().test();
  D().test();
  MO().test();
  MC().test();
  MCO().test();
  E.e0.test();
  ET(1.5).test();
  ET2(2).test();
  1.5.test();
  2.test();
}
