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

  Expect.equals("MC.pos", MC.p().v);
  Expect.equals("MC.nam", MC.n().v);
  Expect.equals(1, MC.p(1).v);
  Expect.equals(2, MC.n(v: 2).v);
  Expect.equals("MC.pos", ExtMC.p().v);
  Expect.equals("MC.nam", ExtMC.n().v);

  Expect.equals(E.e1, E.p());
  Expect.equals(E.e2, E.n());
  Expect.equals(E.e0, E.p(0));
  Expect.equals(E.e0, E.n(i: 0));
  Expect.equals(E.e1, ExtE.p());
  Expect.equals(E.e2, ExtE.n());

  Expect.equals("ET.pos", ET.p().v);
  Expect.equals("ET.nam", ET.n().v);
  Expect.equals(1, ET.p(1).v);
  Expect.equals(2, ET.n(v: 2).v);
  Expect.equals("ET.pos", ExtET.p().v);
  Expect.equals("ET.nam", ExtET.n().v);
}
