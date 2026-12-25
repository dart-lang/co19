// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion The promotion of `this` implies that `this` gets a different
/// static type (when it is written explicitly, and when it is an implicit part
/// of an instance member access).
///
/// @description Checks that a promotion of `this` does not change the
/// resolution of an unqualified identifier which is found in the lexical scope:
/// a top-level declaration is still used, an instance member of an extension
/// type is invoked on the promoted `this`, and an instance member of an
/// extension is invoked on the same extension, whereas an explicit `this`
/// invokes the most specific extension for the promoted type.
/// @author sgrekhov22@gmail.com

import '../../Utils/expect.dart';

String name = "top level";

String foo() => "top level foo";

class C {
  void test() {
    if (this is D) {
      Expect.equals("top level", name);
      Expect.equals("in D", this.name);
      Expect.equals("top level foo", foo());
      Expect.equals("D.foo", this.foo());
    }
  }
}

class D extends C {
  String name = "in D";
  String foo() => "D.foo";
}

mixin M {
  void test() {
    if (this is MO) {
      Expect.equals("top level", name);
      Expect.equals("in MO", this.name);
      Expect.equals("top level foo", foo());
      Expect.equals("MO.foo", this.foo());
    }
  }
}

class MO with M {
  String name = "in MO";
  String foo() => "MO.foo";
}

mixin class MC {
  void test() {
    if (this is MCO) {
      Expect.equals("top level", name);
      Expect.equals("in MCO", this.name);
      Expect.equals("top level foo", foo());
      Expect.equals("MCO.foo", this.foo());
    }
  }
}

class MCO extends MC {
  String name = "in MCO";
  String foo() => "MCO.foo";
}

mixin EM {
  void test() {
    if (this is E) {
      Expect.equals("top level", name);
      Expect.equals("in E", this.name);
      Expect.equals("top level foo", foo());
      Expect.equals("E.foo", this.foo());
    }
  }
}

enum E with EM {
  e0;

  String get name => "in E";
  String foo() => "E.foo";
}

extension type ET(int n) implements Object {
  String bar() => "ET.bar";

  void test() {
    if (this is ET2) {
      Expect.equals("top level", name);
      Expect.equals("ET2.bar", bar());
      Expect.equals("ET2.bar", this.bar());
    }
  }
}

extension type ET2(int n) implements ET {
  String bar() => "ET2.bar";
}

extension E1 on num {
  String bar() => "E1.bar";

  void test() {
    if (this is int) {
      Expect.equals("top level", name);
      Expect.equals("E1.bar", bar());
      Expect.equals("E2.bar", this.bar());
    }
  }
}

extension E2 on int {
  String bar() => "E2.bar";
}

main() {
  D().test();
  MO().test();
  MCO().test();
  E.e0.test();
  ET(1).test();
  1.test();
}
