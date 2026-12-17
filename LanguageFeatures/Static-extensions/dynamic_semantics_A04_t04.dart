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
  // Needed for redirection in ExtC2.rp.
  factory xp([Object? v = "ExtC.xp"]) => C.pos(v);
  // Needed for redirection in ExtC2.rn.
  factory xn({Object? v = "ExtC.xn"}) => C.nam(v: v);
}

extension ExtC2 on C {
  factory rp([Object? v]) = C.xp;
  factory rn({Object? v}) = C.xn;
}

extension ExtM on M {
  factory p([Object? v]) = MO.pos;
  factory n({Object? v}) = MO.nam;
  // Needed for redirection in ExtM2.rp.
  factory xp([Object? v = "ExtM.xp"]) => MO.pos(v);
  // Needed for redirection in ExtM2.rn.
  factory xn({Object? v = "ExtM.xn"}) => MO.nam(v: v);
}

extension ExtM2 on M {
  factory rp([Object? v]) = M.xp;
  factory rn({Object? v}) = M.xn;
}

extension ExtMC on MC {
  factory p([Object? v]) = MC.pos;
  factory n({Object? v}) = MC.nam;
  // Needed for redirection in ExtMC2.rp.
  factory xp([Object? v = "ExtMC.xp"]) => MC.pos(v);
  // Needed for redirection in ExtMC2.rn.
  factory xn({Object? v = "ExtMC.xn"}) => MC.nam(v: v);
}

extension ExtMC2 on MC {
  factory rp([Object? v]) = MC.xp;
  factory rn({Object? v}) = MC.xn;
}

extension ExtE on E {
  factory p([int i]) = E.pos;
  factory n({int i}) = E.nam;
  // Needed for redirection in ExtE2.rp.
  factory xp([int i = 0]) => E.pos(i);
  // Needed for redirection in ExtE2.rn.
  factory xn({int i = 1}) => E.nam(i: i);
}

extension ExtE2 on E {
  factory rp([int i]) = E.xp;
  factory rn({int i}) = E.xn;
}

extension ExtET on ET {
  factory p([Object? v]) = ET.pos;
  factory n({Object? v}) = ET.nam;
  // Needed for redirection in ExtET2.rp.
  factory xp([Object? v = "ExtET.xp"]) => ET.pos(v);
  // Needed for redirection in ExtET2.rn.
  factory xn({Object? v = "ExtET.xn"}) => ET.nam(v: v);
}

extension ExtET2 on ET {
  factory rp([Object? v]) = ET.xp;
  factory rn({Object? v}) = ET.xn;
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

  var fm5 = M.rp;
  Expect.equals("ExtM.xp", fm5().v);
  Expect.equals(3, fm5(3).v);
  var fm6 = M.rn;
  Expect.equals("ExtM.xn", fm6().v);
  Expect.equals(4, fm6(v: 4).v);
  var fm7 = ExtM2.rp;
  Expect.equals("ExtM.xp", fm7().v);
  var fm8 = ExtM2.rn;
  Expect.equals("ExtM.xn", fm8().v);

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

  var fmc5 = MC.rp;
  Expect.equals("ExtMC.xp", fmc5().v);
  Expect.equals(3, fmc5(3).v);
  var fmc6 = MC.rn;
  Expect.equals("ExtMC.xn", fmc6().v);
  Expect.equals(4, fmc6(v: 4).v);
  var fmc7 = ExtMC2.rp;
  Expect.equals("ExtMC.xp", fmc7().v);
  var fmc8 = ExtMC2.rn;
  Expect.equals("ExtMC.xn", fmc8().v);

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

  var fe5 = E.rp;
  Expect.equals(E.e0, fe5());
  Expect.equals(E.e2, fe5(2));
  var fe6 = E.rn;
  Expect.equals(E.e1, fe6());
  Expect.equals(E.e2, fe6(i: 2));
  var fe7 = ExtE2.rp;
  Expect.equals(E.e0, fe7());
  var fe8 = ExtE2.rn;
  Expect.equals(E.e1, fe8());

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

  var fet5 = ET.rp;
  Expect.equals("ExtET.xp", fet5().v);
  Expect.equals(3, fet5(3).v);
  var fet6 = ET.rn;
  Expect.equals("ExtET.xn", fet6().v);
  Expect.equals(4, fet6(v: 4).v);
  var fet7 = ExtET2.rp;
  Expect.equals("ExtET.xp", fet7().v);
  var fet8 = ExtET2.rn;
  Expect.equals("ExtET.xn", fet8().v);
}
