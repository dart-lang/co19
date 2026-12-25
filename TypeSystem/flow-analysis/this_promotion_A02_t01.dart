// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion The promotion of `this` implies that `this` gets a different
/// static type (when it is written explicitly, and when it is an implicit part
/// of an instance member access).
///
/// @description Checks that after a promotion of `this` an unqualified
/// identifier which denotes an instance member is treated as a member access on
/// the promoted `this`. Test getters, setters and methods whose signature is
/// changed by the promotion.
/// @author sgrekhov22@gmail.com

import '../../Utils/expect.dart';
import '../../Utils/static_type_helper.dart';

class C {
  num get g => 3.14;
  void set s(num _) {}
  num m(num x) => x;

  void test() {
    if (this is D) {
      g.expectStaticType<Exactly<int>>();
      Expect.equals(2, g);
      s = 'Zero';
      m.expectStaticType<Exactly<int Function(Object)>>();
    }
  }
}

class D extends C {
  int get g => 2;
  void set s(Object _) {}
  int m(Object _) => 0;
}

mixin M {
  num get g => 3.14;
  void set s(num _) {}
  num m(num x) => x;

  void test() {
    if (this is MO) {
      g.expectStaticType<Exactly<int>>();
      Expect.equals(2, g);
      s = 'Zero';
      m.expectStaticType<Exactly<int Function(Object)>>();
    }
  }
}

class MO with M {
  int get g => 2;
  void set s(Object _) {}
  int m(Object _) => 0;
}

mixin class MC {
  num get g => 3.14;
  void set s(num _) {}
  num m(num x) => x;

  void test() {
    if (this is MCO) {
      g.expectStaticType<Exactly<int>>();
      Expect.equals(2, g);
      s = 'Zero';
      m.expectStaticType<Exactly<int Function(Object)>>();
    }
  }
}

class MCO extends MC {
  int get g => 2;
  void set s(Object _) {}
  int m(Object _) => 0;
}

mixin EM {
  num get g => 3.14;
  void set s(num _) {}
  num m(num x) => x;

  void test() {
    if (this is E) {
      g.expectStaticType<Exactly<int>>();
      Expect.equals(2, g);
      s = 'Zero';
      m.expectStaticType<Exactly<int Function(Object)>>();
    }
  }
}

enum E with EM {
  e0;

  int get g => 2;
  void set s(Object _) {}
  int m(Object _) => 0;
}

extension type ET(num n) implements Object {
  num get g => 3.14;
  void set s(num _) {}
  num m(num x) => x;

  void test() {
    if (this is ET2) {
      g.expectStaticType<Exactly<int>>();
      Expect.equals(2, g);
      s = 'Zero';
      m.expectStaticType<Exactly<int Function(Object)>>();
    }
  }
}

extension type ET2(int n) implements ET {
  int get g => 2;
  void set s(Object _) {}
  int m(Object _) => 0;
}

extension Ext on C {
  void testExt() {
    if (this is D) {
      g.expectStaticType<Exactly<int>>();
      Expect.equals(2, g);
      s = 'Zero';
      m.expectStaticType<Exactly<int Function(Object)>>();
    }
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
  ET2(1).test();
  C().testExt();
  D().testExt();
}
