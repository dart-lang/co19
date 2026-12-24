// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion The reserved word `this`, when defined, denotes the current
/// instance of the enclosing class, and hence it is known that if `this is T`
/// yields true then it is sound to promote the static type of `this` as if
/// `this` had been a local variable, and similarly for all other situations
/// where the local variable would be promoted.
///
/// @description Checks that `this` can be promoted in initializers of `late`
/// instance variables, in function literals and local functions, and that a
/// promotion of `this` is retained in function literals and local functions
/// created in the scope of the promotion, because `this` can never be
/// assigned. Also check promotion of `this` in loops and `try` statements.
/// @author sgrekhov22@gmail.com

import '../../Utils/expect.dart';
import '../../Utils/static_type_helper.dart';

class C {
  late Object v1 =
      this is D ? this.expectStaticType<Exactly<D>>() : 0;
  late final Object v2 = () {
    if (this is D) {
      return this.expectStaticType<Exactly<D>>();
    }
    return 0;
  }();

  void testFunctions() {
    var f1 = () {
      if (this is D) {
        this.expectStaticType<Exactly<D>>();
      }
      this.expectStaticType<Exactly<C>>();
    };
    f1();
    void f2() {
      if (this is! D) return;
      this.expectStaticType<Exactly<D>>();
    }
    f2();
    if (this is D) {
      var f3 = () => this;
      f3.expectStaticType<Exactly<D Function()>>();
      Expect.identical(this, f3());
      void f4() {
        this.expectStaticType<Exactly<D>>();
      }
      f4();
      var t = this;
      t.expectStaticType<Exactly<D>>();
      List<D> l = [this];
      Expect.identical(this, l[0]);
    }
  }

  void testLoops() {
    for (; this is D;) {
      this.expectStaticType<Exactly<D>>();
      break;
    }
    this.expectStaticType<Exactly<C>>();
    while (this is! D) {
      this.expectStaticType<Exactly<C>>();
      return;
    }
    this.expectStaticType<Exactly<D>>();
    for (var i = 0; i < 2; i++) {
      this.expectStaticType<Exactly<D>>();
    }
    do {
      this.expectStaticType<Exactly<D>>();
    } while (false);
  }

  void testTry() {
    try {
      this as D;
      this.expectStaticType<Exactly<D>>();
    } catch (_) {
      this.expectStaticType<Exactly<C>>();
    } finally {
      this.expectStaticType<Exactly<C>>();
    }
    try {
      if (this is! D) return;
      this.expectStaticType<Exactly<D>>();
    } finally {
      this.expectStaticType<Exactly<C>>();
    }
    this.expectStaticType<Exactly<D>>();
  }
}

class D extends C {}

extension Ext on num {
  int get v => (this is int) ? this.expectStaticType<Exactly<int>>() : 0;

  void testFunctions() {
    if (this is int) {
      var f = () => this;
      f.expectStaticType<Exactly<int Function()>>();
      Expect.equals(this, f());
    }
  }
}

main() {
  var c = C();
  Expect.equals(0, c.v1);
  Expect.equals(0, c.v2);
  var d = D();
  Expect.identical(d, d.v1);
  Expect.identical(d, d.v2);
  c.testFunctions();
  d.testFunctions();
  c.testLoops();
  d.testLoops();
  c.testTry();
  d.testTry();
  Expect.equals(0, 1.5.v);
  Expect.equals(2, 2.v);
  2.testFunctions();
}
