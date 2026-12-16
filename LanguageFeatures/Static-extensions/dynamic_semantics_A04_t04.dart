// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Invocations of redirecting factory constructors defined in
/// extensions (including const invocations) are evaluated by evaluating an
/// invocation of the underlying redirectee, with type arguments as provided by
/// type inference, and term arguments as taken from the declaration of the
/// enclosing constructor as usual.
///
/// @description Checks that if an optional parameter of a redirecting factory
/// constructor declared in an extension is not passed in an invocation of a
/// tearoff of the constructor, then the default value of the corresponding
/// parameter of the redirectee is used.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';

class C {
  final Object? v;
  C.pos([this.v = "C.pos"]);
  C.nam({this.v = "C.nam"});
}

mixin M {
  Object? get v;
}

class MO with M {
  final Object? v;
  MO.pos([this.v = "MO.pos"]);
  MO.nam({this.v = "MO.nam"});
}

mixin class MC {
  Object? v;
  MC();
  factory MC.pos([Object? v = "MC.pos"]) => MC()..v = v;
  factory MC.nam({Object? v = "MC.nam"}) => MC()..v = v;
}

enum E {
  e0,
  e1,
  e2;

  factory E.pos([int i = 1]) => values[i];
  factory E.nam({int i = 2}) => values[i];
}

extension type ET(Object? v) {
  ET.pos([Object? v = "ET.pos"]) : this(v);
  ET.nam({Object? v = "ET.nam"}) : this(v);
}

extension ExtC on C {
  factory p([Object? v]) = C.pos;
  factory n({Object? v}) = C.nam;
  factory xp([Object? v = "ExtC.xp"]) => C.pos(v);
  factory xn({Object? v = "ExtC.xn"}) => C.nam(v: v);
}

extension ExtC2 on C {
  factory rp([Object? v]) = C.xp;
  factory rn({Object? v}) = C.xn;
}

extension ExtM on M {
  factory p([Object? v]) = MO.pos;
  factory n({Object? v}) = MO.nam;
}

extension ExtMC on MC {
  factory p([Object? v]) = MC.pos;
  factory n({Object? v}) = MC.nam;
}

extension ExtE on E {
  factory p([int i]) = E.pos;
  factory n({int i}) = E.nam;
}

extension ExtET on ET {
  factory p([Object? v]) = ET.pos;
  factory n({Object? v}) = ET.nam;
}

main() {
  var fc1 = C.p;
  Expect.equals("C.pos", fc1().v);
  Expect.equals(1, fc1(1).v);
  var fc2 = C.n;
  Expect.equals("C.nam", fc2().v);
  Expect.equals(2, fc2(v: 2).v);
  var fc3 = ExtC.p;
  Expect.equals("C.pos", fc3().v);
  var fc4 = ExtC.n;
  Expect.equals("C.nam", fc4().v);

  var fc5 = C.rp;
  Expect.equals("ExtC.xp", fc5().v);
  Expect.equals(3, fc5(3).v);
  var fc6 = C.rn;
  Expect.equals("ExtC.xn", fc6().v);
  Expect.equals(4, fc6(v: 4).v);
  var fc7 = ExtC2.rp;
  Expect.equals("ExtC.xp", fc7().v);
  var fc8 = ExtC2.rn;
  Expect.equals("ExtC.xn", fc8().v);

  var fm1 = M.p;
  Expect.equals("MO.pos", fm1().v);
  Expect.equals(1, fm1(1).v);
  var fm2 = M.n;
  Expect.equals("MO.nam", fm2().v);
  Expect.equals(2, fm2(v: 2).v);
  var fm3 = ExtM.p;
  Expect.equals("MO.pos", fm3().v);
  var fm4 = ExtM.n;
  Expect.equals("MO.nam", fm4().v);

  var fmc1 = MC.p;
  Expect.equals("MC.pos", fmc1().v);
  Expect.equals(1, fmc1(1).v);
  var fmc2 = MC.n;
  Expect.equals("MC.nam", fmc2().v);
  Expect.equals(2, fmc2(v: 2).v);
  var fmc3 = ExtMC.p;
  Expect.equals("MC.pos", fmc3().v);
  var fmc4 = ExtMC.n;
  Expect.equals("MC.nam", fmc4().v);

  var fe1 = E.p;
  Expect.equals(E.e1, fe1());
  Expect.equals(E.e0, fe1(0));
  var fe2 = E.n;
  Expect.equals(E.e2, fe2());
  Expect.equals(E.e0, fe2(i: 0));
  var fe3 = ExtE.p;
  Expect.equals(E.e1, fe3());
  var fe4 = ExtE.n;
  Expect.equals(E.e2, fe4());

  var fet1 = ET.p;
  Expect.equals("ET.pos", fet1().v);
  Expect.equals(1, fet1(1).v);
  var fet2 = ET.n;
  Expect.equals("ET.nam", fet2().v);
  Expect.equals(2, fet2(v: 2).v);
  var fet3 = ExtET.p;
  Expect.equals("ET.pos", fet3().v);
  var fet4 = ExtET.n;
  Expect.equals("ET.nam", fet4().v);
}
