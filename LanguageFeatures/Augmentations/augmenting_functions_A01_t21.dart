// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A top-level function, static method, instance method, operator,
/// getter, or setter may be augmented to provide a body or add metadata.
/// ...
/// A complete declaration can be augmented as long as the augmentation itself
/// is incomplete. This can be useful for an augmentation to add metadata.
///
/// @description Checks that an incomplete getter or operator may be augmented
/// by a getter or operator with an `async`, `async*` or `sync*` body, and that
/// a complete getter or operator with such a body may be augmented by an
/// incomplete declaration.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

import 'dart:async';
import '../../Utils/expect.dart';

Future<String> get asyncGetter1;
augment Future<String> get asyncGetter1 async => "augmented";

Future<String> get asyncGetter2 async => "intro";
augment Future<String> get asyncGetter2;

Stream<String> get asyncStarGetter1;
augment Stream<String> get asyncStarGetter1 async* {
  yield "augmented";
}

Stream<String> get asyncStarGetter2 async* {
  yield "intro";
}
augment Stream<String> get asyncStarGetter2;

Iterable<String> get syncStarGetter1;
augment Iterable<String> get syncStarGetter1 sync* {
  yield "augmented";
}

Iterable<String> get syncStarGetter2 sync* {
  yield "intro";
}
augment Iterable<String> get syncStarGetter2;

class C {
  static Future<String> get staticAsyncGetter1;
  Future<String> get instanceAsyncGetter1;
  Future<String> operator +(String other);
  static Future<String> get staticAsyncGetter2 async => "intro";
  Future<String> get instanceAsyncGetter2 async => "intro";
  Future<String> operator -(String other) async => "intro $other";
  static Stream<String> get staticAsyncStarGetter1;
  Stream<String> get instanceAsyncStarGetter1;
  Stream<String> operator *(String other);
  static Stream<String> get staticAsyncStarGetter2 async* {
    yield "intro";
  }
  Stream<String> get instanceAsyncStarGetter2 async* {
    yield "intro";
  }
  Stream<String> operator /(String other) async* {
    yield "intro $other";
  }
  static Iterable<String> get staticSyncStarGetter1;
  Iterable<String> get instanceSyncStarGetter1;
  Iterable<String> operator %(String other);
  static Iterable<String> get staticSyncStarGetter2 sync* {
    yield "intro";
  }
  Iterable<String> get instanceSyncStarGetter2 sync* {
    yield "intro";
  }
  Iterable<String> operator ~/(String other) sync* {
    yield "intro $other";
  }
}

augment class C {
  augment static Future<String> get staticAsyncGetter1 async => "augmented";
  augment Future<String> get instanceAsyncGetter1 async => "augmented";
  augment Future<String> operator +(String other) async => "augmented $other";
  augment static Future<String> get staticAsyncGetter2;
  augment Future<String> get instanceAsyncGetter2;
  augment Future<String> operator -(String other);
  augment static Stream<String> get staticAsyncStarGetter1 async* {
    yield "augmented";
  }
  augment Stream<String> get instanceAsyncStarGetter1 async* {
    yield "augmented";
  }
  augment Stream<String> operator *(String other) async* {
    yield "augmented $other";
  }
  augment static Stream<String> get staticAsyncStarGetter2;
  augment Stream<String> get instanceAsyncStarGetter2;
  augment Stream<String> operator /(String other);
  augment static Iterable<String> get staticSyncStarGetter1 sync* {
    yield "augmented";
  }
  augment Iterable<String> get instanceSyncStarGetter1 sync* {
    yield "augmented";
  }
  augment Iterable<String> operator %(String other) sync* {
    yield "augmented $other";
  }
  augment static Iterable<String> get staticSyncStarGetter2;
  augment Iterable<String> get instanceSyncStarGetter2;
  augment Iterable<String> operator ~/(String other);
}

mixin M {
  static Future<String> get staticAsyncGetter1;
  Future<String> get instanceAsyncGetter1;
  Future<String> operator +(String other);
  static Future<String> get staticAsyncGetter2 async => "intro";
  Future<String> get instanceAsyncGetter2 async => "intro";
  Future<String> operator -(String other) async => "intro $other";
  static Stream<String> get staticAsyncStarGetter1;
  Stream<String> get instanceAsyncStarGetter1;
  Stream<String> operator *(String other);
  static Stream<String> get staticAsyncStarGetter2 async* {
    yield "intro";
  }
  Stream<String> get instanceAsyncStarGetter2 async* {
    yield "intro";
  }
  Stream<String> operator /(String other) async* {
    yield "intro $other";
  }
  static Iterable<String> get staticSyncStarGetter1;
  Iterable<String> get instanceSyncStarGetter1;
  Iterable<String> operator %(String other);
  static Iterable<String> get staticSyncStarGetter2 sync* {
    yield "intro";
  }
  Iterable<String> get instanceSyncStarGetter2 sync* {
    yield "intro";
  }
  Iterable<String> operator ~/(String other) sync* {
    yield "intro $other";
  }
}

augment mixin M {
  augment static Future<String> get staticAsyncGetter1 async => "augmented";
  augment Future<String> get instanceAsyncGetter1 async => "augmented";
  augment Future<String> operator +(String other) async => "augmented $other";
  augment static Future<String> get staticAsyncGetter2;
  augment Future<String> get instanceAsyncGetter2;
  augment Future<String> operator -(String other);
  augment static Stream<String> get staticAsyncStarGetter1 async* {
    yield "augmented";
  }
  augment Stream<String> get instanceAsyncStarGetter1 async* {
    yield "augmented";
  }
  augment Stream<String> operator *(String other) async* {
    yield "augmented $other";
  }
  augment static Stream<String> get staticAsyncStarGetter2;
  augment Stream<String> get instanceAsyncStarGetter2;
  augment Stream<String> operator /(String other);
  augment static Iterable<String> get staticSyncStarGetter1 sync* {
    yield "augmented";
  }
  augment Iterable<String> get instanceSyncStarGetter1 sync* {
    yield "augmented";
  }
  augment Iterable<String> operator %(String other) sync* {
    yield "augmented $other";
  }
  augment static Iterable<String> get staticSyncStarGetter2;
  augment Iterable<String> get instanceSyncStarGetter2;
  augment Iterable<String> operator ~/(String other);
}

enum E {
  e0;

  static Future<String> get staticAsyncGetter1;
  Future<String> get instanceAsyncGetter1;
  Future<String> operator +(String other);
  static Future<String> get staticAsyncGetter2 async => "intro";
  Future<String> get instanceAsyncGetter2 async => "intro";
  Future<String> operator -(String other) async => "intro $other";
  static Stream<String> get staticAsyncStarGetter1;
  Stream<String> get instanceAsyncStarGetter1;
  Stream<String> operator *(String other);
  static Stream<String> get staticAsyncStarGetter2 async* {
    yield "intro";
  }
  Stream<String> get instanceAsyncStarGetter2 async* {
    yield "intro";
  }
  Stream<String> operator /(String other) async* {
    yield "intro $other";
  }
  static Iterable<String> get staticSyncStarGetter1;
  Iterable<String> get instanceSyncStarGetter1;
  Iterable<String> operator %(String other);
  static Iterable<String> get staticSyncStarGetter2 sync* {
    yield "intro";
  }
  Iterable<String> get instanceSyncStarGetter2 sync* {
    yield "intro";
  }
  Iterable<String> operator ~/(String other) sync* {
    yield "intro $other";
  }
}

augment enum E {
  ;
  augment static Future<String> get staticAsyncGetter1 async => "augmented";
  augment Future<String> get instanceAsyncGetter1 async => "augmented";
  augment Future<String> operator +(String other) async => "augmented $other";
  augment static Future<String> get staticAsyncGetter2;
  augment Future<String> get instanceAsyncGetter2;
  augment Future<String> operator -(String other);
  augment static Stream<String> get staticAsyncStarGetter1 async* {
    yield "augmented";
  }
  augment Stream<String> get instanceAsyncStarGetter1 async* {
    yield "augmented";
  }
  augment Stream<String> operator *(String other) async* {
    yield "augmented $other";
  }
  augment static Stream<String> get staticAsyncStarGetter2;
  augment Stream<String> get instanceAsyncStarGetter2;
  augment Stream<String> operator /(String other);
  augment static Iterable<String> get staticSyncStarGetter1 sync* {
    yield "augmented";
  }
  augment Iterable<String> get instanceSyncStarGetter1 sync* {
    yield "augmented";
  }
  augment Iterable<String> operator %(String other) sync* {
    yield "augmented $other";
  }
  augment static Iterable<String> get staticSyncStarGetter2;
  augment Iterable<String> get instanceSyncStarGetter2;
  augment Iterable<String> operator ~/(String other);
}

class A {}

extension Ext on A {
  static Future<String> get staticAsyncGetter1;
  Future<String> get instanceAsyncGetter1;
  Future<String> operator +(String other);
  static Future<String> get staticAsyncGetter2 async => "intro";
  Future<String> get instanceAsyncGetter2 async => "intro";
  Future<String> operator -(String other) async => "intro $other";
  static Stream<String> get staticAsyncStarGetter1;
  Stream<String> get instanceAsyncStarGetter1;
  Stream<String> operator *(String other);
  static Stream<String> get staticAsyncStarGetter2 async* {
    yield "intro";
  }
  Stream<String> get instanceAsyncStarGetter2 async* {
    yield "intro";
  }
  Stream<String> operator /(String other) async* {
    yield "intro $other";
  }
  static Iterable<String> get staticSyncStarGetter1;
  Iterable<String> get instanceSyncStarGetter1;
  Iterable<String> operator %(String other);
  static Iterable<String> get staticSyncStarGetter2 sync* {
    yield "intro";
  }
  Iterable<String> get instanceSyncStarGetter2 sync* {
    yield "intro";
  }
  Iterable<String> operator ~/(String other) sync* {
    yield "intro $other";
  }
}

augment extension Ext {
  augment static Future<String> get staticAsyncGetter1 async => "augmented";
  augment Future<String> get instanceAsyncGetter1 async => "augmented";
  augment Future<String> operator +(String other) async => "augmented $other";
  augment static Future<String> get staticAsyncGetter2;
  augment Future<String> get instanceAsyncGetter2;
  augment Future<String> operator -(String other);
  augment static Stream<String> get staticAsyncStarGetter1 async* {
    yield "augmented";
  }
  augment Stream<String> get instanceAsyncStarGetter1 async* {
    yield "augmented";
  }
  augment Stream<String> operator *(String other) async* {
    yield "augmented $other";
  }
  augment static Stream<String> get staticAsyncStarGetter2;
  augment Stream<String> get instanceAsyncStarGetter2;
  augment Stream<String> operator /(String other);
  augment static Iterable<String> get staticSyncStarGetter1 sync* {
    yield "augmented";
  }
  augment Iterable<String> get instanceSyncStarGetter1 sync* {
    yield "augmented";
  }
  augment Iterable<String> operator %(String other) sync* {
    yield "augmented $other";
  }
  augment static Iterable<String> get staticSyncStarGetter2;
  augment Iterable<String> get instanceSyncStarGetter2;
  augment Iterable<String> operator ~/(String other);
}

extension type ET(int _) {
  static Future<String> get staticAsyncGetter1;
  Future<String> get instanceAsyncGetter1;
  Future<String> operator +(String other);
  static Future<String> get staticAsyncGetter2 async => "intro";
  Future<String> get instanceAsyncGetter2 async => "intro";
  Future<String> operator -(String other) async => "intro $other";
  static Stream<String> get staticAsyncStarGetter1;
  Stream<String> get instanceAsyncStarGetter1;
  Stream<String> operator *(String other);
  static Stream<String> get staticAsyncStarGetter2 async* {
    yield "intro";
  }
  Stream<String> get instanceAsyncStarGetter2 async* {
    yield "intro";
  }
  Stream<String> operator /(String other) async* {
    yield "intro $other";
  }
  static Iterable<String> get staticSyncStarGetter1;
  Iterable<String> get instanceSyncStarGetter1;
  Iterable<String> operator %(String other);
  static Iterable<String> get staticSyncStarGetter2 sync* {
    yield "intro";
  }
  Iterable<String> get instanceSyncStarGetter2 sync* {
    yield "intro";
  }
  Iterable<String> operator ~/(String other) sync* {
    yield "intro $other";
  }
}

augment extension type ET {
  augment static Future<String> get staticAsyncGetter1 async => "augmented";
  augment Future<String> get instanceAsyncGetter1 async => "augmented";
  augment Future<String> operator +(String other) async => "augmented $other";
  augment static Future<String> get staticAsyncGetter2;
  augment Future<String> get instanceAsyncGetter2;
  augment Future<String> operator -(String other);
  augment static Stream<String> get staticAsyncStarGetter1 async* {
    yield "augmented";
  }
  augment Stream<String> get instanceAsyncStarGetter1 async* {
    yield "augmented";
  }
  augment Stream<String> operator *(String other) async* {
    yield "augmented $other";
  }
  augment static Stream<String> get staticAsyncStarGetter2;
  augment Stream<String> get instanceAsyncStarGetter2;
  augment Stream<String> operator /(String other);
  augment static Iterable<String> get staticSyncStarGetter1 sync* {
    yield "augmented";
  }
  augment Iterable<String> get instanceSyncStarGetter1 sync* {
    yield "augmented";
  }
  augment Iterable<String> operator %(String other) sync* {
    yield "augmented $other";
  }
  augment static Iterable<String> get staticSyncStarGetter2;
  augment Iterable<String> get instanceSyncStarGetter2;
  augment Iterable<String> operator ~/(String other);
}

class MA = Object with M;

main() async {
  Expect.equals("augmented", await asyncGetter1);
  Expect.equals("intro", await asyncGetter2);
  Expect.equals("augmented", await asyncStarGetter1.single);
  Expect.equals("intro", await asyncStarGetter2.single);
  Expect.equals("augmented", syncStarGetter1.single);
  Expect.equals("intro", syncStarGetter2.single);
  Expect.equals("augmented", await C.staticAsyncGetter1);
  Expect.equals("augmented", await C().instanceAsyncGetter1);
  Expect.equals("augmented C", await (C() + "C"));
  Expect.equals("intro", await C.staticAsyncGetter2);
  Expect.equals("intro", await C().instanceAsyncGetter2);
  Expect.equals("intro C", await (C() - "C"));
  Expect.equals("augmented", await C.staticAsyncStarGetter1.single);
  Expect.equals("augmented", await C().instanceAsyncStarGetter1.single);
  Expect.equals("augmented C", await (C() * "C").single);
  Expect.equals("intro", await C.staticAsyncStarGetter2.single);
  Expect.equals("intro", await C().instanceAsyncStarGetter2.single);
  Expect.equals("intro C", await (C() / "C").single);
  Expect.equals("augmented", C.staticSyncStarGetter1.single);
  Expect.equals("augmented", C().instanceSyncStarGetter1.single);
  Expect.equals("augmented C", (C() % "C").single);
  Expect.equals("intro", C.staticSyncStarGetter2.single);
  Expect.equals("intro", C().instanceSyncStarGetter2.single);
  Expect.equals("intro C", (C() ~/ "C").single);

  Expect.equals("augmented", await M.staticAsyncGetter1);
  Expect.equals("augmented", await MA().instanceAsyncGetter1);
  Expect.equals("augmented M", await (MA() + "M"));
  Expect.equals("intro", await M.staticAsyncGetter2);
  Expect.equals("intro", await MA().instanceAsyncGetter2);
  Expect.equals("intro M", await (MA() - "M"));
  Expect.equals("augmented", await M.staticAsyncStarGetter1.single);
  Expect.equals("augmented", await MA().instanceAsyncStarGetter1.single);
  Expect.equals("augmented M", await (MA() * "M").single);
  Expect.equals("intro", await M.staticAsyncStarGetter2.single);
  Expect.equals("intro", await MA().instanceAsyncStarGetter2.single);
  Expect.equals("intro M", await (MA() / "M").single);
  Expect.equals("augmented", M.staticSyncStarGetter1.single);
  Expect.equals("augmented", MA().instanceSyncStarGetter1.single);
  Expect.equals("augmented M", (MA() % "M").single);
  Expect.equals("intro", M.staticSyncStarGetter2.single);
  Expect.equals("intro", MA().instanceSyncStarGetter2.single);
  Expect.equals("intro M", (MA() ~/ "M").single);

  Expect.equals("augmented", await E.staticAsyncGetter1);
  Expect.equals("augmented", await E.e0.instanceAsyncGetter1);
  Expect.equals("augmented E", await (E.e0 + "E"));
  Expect.equals("intro", await E.staticAsyncGetter2);
  Expect.equals("intro", await E.e0.instanceAsyncGetter2);
  Expect.equals("intro E", await (E.e0 - "E"));
  Expect.equals("augmented", await E.staticAsyncStarGetter1.single);
  Expect.equals("augmented", await E.e0.instanceAsyncStarGetter1.single);
  Expect.equals("augmented E", await (E.e0 * "E").single);
  Expect.equals("intro", await E.staticAsyncStarGetter2.single);
  Expect.equals("intro", await E.e0.instanceAsyncStarGetter2.single);
  Expect.equals("intro E", await (E.e0 / "E").single);
  Expect.equals("augmented", E.staticSyncStarGetter1.single);
  Expect.equals("augmented", E.e0.instanceSyncStarGetter1.single);
  Expect.equals("augmented E", (E.e0 % "E").single);
  Expect.equals("intro", E.staticSyncStarGetter2.single);
  Expect.equals("intro", E.e0.instanceSyncStarGetter2.single);
  Expect.equals("intro E", (E.e0 ~/ "E").single);

  Expect.equals("augmented", await Ext.staticAsyncGetter1);
  Expect.equals("augmented", await A().instanceAsyncGetter1);
  Expect.equals("augmented Ext", await (A() + "Ext"));
  Expect.equals("intro", await Ext.staticAsyncGetter2);
  Expect.equals("intro", await A().instanceAsyncGetter2);
  Expect.equals("intro Ext", await (A() - "Ext"));
  Expect.equals("augmented", await Ext.staticAsyncStarGetter1.single);
  Expect.equals("augmented", await A().instanceAsyncStarGetter1.single);
  Expect.equals("augmented Ext", await (A() * "Ext").single);
  Expect.equals("intro", await Ext.staticAsyncStarGetter2.single);
  Expect.equals("intro", await A().instanceAsyncStarGetter2.single);
  Expect.equals("intro Ext", await (A() / "Ext").single);
  Expect.equals("augmented", Ext.staticSyncStarGetter1.single);
  Expect.equals("augmented", A().instanceSyncStarGetter1.single);
  Expect.equals("augmented Ext", (A() % "Ext").single);
  Expect.equals("intro", Ext.staticSyncStarGetter2.single);
  Expect.equals("intro", A().instanceSyncStarGetter2.single);
  Expect.equals("intro Ext", (A() ~/ "Ext").single);

  Expect.equals("augmented", await ET.staticAsyncGetter1);
  Expect.equals("augmented", await ET(0).instanceAsyncGetter1);
  Expect.equals("augmented ET", await (ET(0) + "ET"));
  Expect.equals("intro", await ET.staticAsyncGetter2);
  Expect.equals("intro", await ET(0).instanceAsyncGetter2);
  Expect.equals("intro ET", await (ET(0) - "ET"));
  Expect.equals("augmented", await ET.staticAsyncStarGetter1.single);
  Expect.equals("augmented", await ET(0).instanceAsyncStarGetter1.single);
  Expect.equals("augmented ET", await (ET(0) * "ET").single);
  Expect.equals("intro", await ET.staticAsyncStarGetter2.single);
  Expect.equals("intro", await ET(0).instanceAsyncStarGetter2.single);
  Expect.equals("intro ET", await (ET(0) / "ET").single);
  Expect.equals("augmented", ET.staticSyncStarGetter1.single);
  Expect.equals("augmented", ET(0).instanceSyncStarGetter1.single);
  Expect.equals("augmented ET", (ET(0) % "ET").single);
  Expect.equals("intro", ET.staticSyncStarGetter2.single);
  Expect.equals("intro", ET(0).instanceSyncStarGetter2.single);
  Expect.equals("intro ET", (ET(0) ~/ "ET").single);
}
