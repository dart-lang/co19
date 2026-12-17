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
/// constructor declared in an extension is not passed in an invocation of the
/// constructor, then the default value of the corresponding parameter of the
/// redirectee is used.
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
  Expect.equals("C.pos", C.p().v);
  Expect.equals("C.nam", C.n().v);
  Expect.equals(1, C.p(1).v);
  Expect.equals(2, C.n(v: 2).v);
  Expect.isNull(C.p(null).v);
  Expect.isNull(C.n(v: null).v);
  Expect.equals("C.pos", ExtC.p().v);
  Expect.equals("C.nam", ExtC.n().v);

  Expect.equals("ExtC.xp", C.rp().v);
  Expect.equals("ExtC.xn", C.rn().v);
  Expect.equals(3, C.rp(3).v);
  Expect.equals(4, C.rn(v: 4).v);
  Expect.equals("ExtC.xp", ExtC2.rp().v);
  Expect.equals("ExtC.xn", ExtC2.rn().v);

  Expect.equals("MO.pos", M.p().v);
  Expect.equals("MO.nam", M.n().v);
  Expect.equals(1, M.p(1).v);
  Expect.equals(2, M.n(v: 2).v);
  Expect.equals("MO.pos", ExtM.p().v);
  Expect.equals("MO.nam", ExtM.n().v);

  Expect.equals("ExtM.xp", M.rp().v);
  Expect.equals("ExtM.xn", M.rn().v);
  Expect.equals(3, M.rp(3).v);
  Expect.equals(4, M.rn(v: 4).v);
  Expect.equals("ExtM.xp", ExtM2.rp().v);
  Expect.equals("ExtM.xn", ExtM2.rn().v);

  Expect.equals("MC.pos", MC.p().v);
  Expect.equals("MC.nam", MC.n().v);
  Expect.equals(1, MC.p(1).v);
  Expect.equals(2, MC.n(v: 2).v);
  Expect.equals("MC.pos", ExtMC.p().v);
  Expect.equals("MC.nam", ExtMC.n().v);

  Expect.equals("ExtMC.xp", MC.rp().v);
  Expect.equals("ExtMC.xn", MC.rn().v);
  Expect.equals(3, MC.rp(3).v);
  Expect.equals(4, MC.rn(v: 4).v);
  Expect.equals("ExtMC.xp", ExtMC2.rp().v);
  Expect.equals("ExtMC.xn", ExtMC2.rn().v);

  Expect.equals(E.e1, E.p());
  Expect.equals(E.e2, E.n());
  Expect.equals(E.e0, E.p(0));
  Expect.equals(E.e0, E.n(i: 0));
  Expect.equals(E.e1, ExtE.p());
  Expect.equals(E.e2, ExtE.n());

  Expect.equals(E.e0, E.rp());
  Expect.equals(E.e1, E.rn());
  Expect.equals(E.e2, E.rp(2));
  Expect.equals(E.e2, E.rn(i: 2));
  Expect.equals(E.e0, ExtE2.rp());
  Expect.equals(E.e1, ExtE2.rn());

  Expect.equals("ET.pos", ET.p().v);
  Expect.equals("ET.nam", ET.n().v);
  Expect.equals(1, ET.p(1).v);
  Expect.equals(2, ET.n(v: 2).v);
  Expect.equals("ET.pos", ExtET.p().v);
  Expect.equals("ET.nam", ExtET.n().v);

  Expect.equals("ExtET.xp", ET.rp().v);
  Expect.equals("ExtET.xn", ET.rn().v);
  Expect.equals(3, ET.rp(3).v);
  Expect.equals(4, ET.rn(v: 4).v);
  Expect.equals("ExtET.xp", ExtET2.rp().v);
  Expect.equals("ExtET.xn", ExtET2.rn().v);
}
