// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Consider an expression `e` which is a member invocation with
/// syntactic receiver `C` and an associated member name `m`. Assume that `m` is
/// a static member declared by `D`. The static analysis and dynamic semantics
/// of this expression is the same as in Dart before the introduction of this
/// feature.
/// ...
/// Assume that it is an extension `E` that declares a static member named `m`.
/// The invocation is then treated as `E.m()`.
///
/// @description Checks that if `C` is a type alias whose expansion is a type
/// of the form `D<U1, ..., Um>`, then `C.m` is treated as `E.m`, where `E` is
/// an extension with on-declaration `D` that declares a static member `m`, as
/// if the type alias was expanded. Test static variables, getters, setters,
/// methods and tearoffs.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';

class C<X> {}

mixin M {}

mixin class MC<X> {}

enum E {
  e0;
}

extension type ET<X>(int _) {}

typedef CInt = C<int>;
typedef CAlias<T> = C<T>;
typedef MAlias = M;
typedef MCInt = MC<int>;
typedef EAlias = E;
typedef ETAlias<T> = ET<T>;

extension ExtC on C {
  static String v = "ExtC.v";
  static String get g => "ExtC.g";
  static set s(String value) {
    v = value;
  }
  static String m() => "ExtC.m()";
}

extension ExtM on M {
  static String v = "ExtM.v";
  static String get g => "ExtM.g";
  static set s(String value) {
    v = value;
  }
  static String m() => "ExtM.m()";
}

extension ExtMC on MC {
  static String v = "ExtMC.v";
  static String get g => "ExtMC.g";
  static set s(String value) {
    v = value;
  }
  static String m() => "ExtMC.m()";
}

extension ExtE on E {
  static String v = "ExtE.v";
  static String get g => "ExtE.g";
  static set s(String value) {
    v = value;
  }
  static String m() => "ExtE.m()";
}

extension ExtET on ET {
  static String v = "ExtET.v";
  static String get g => "ExtET.g";
  static set s(String value) {
    v = value;
  }
  static String m() => "ExtET.m()";
}

main() {
  Expect.equals("ExtC.v", CInt.v);
  CAlias.s = "CAlias.s";
  Expect.equals("CAlias.s", ExtC.v);
  CInt.v = "CInt.v";
  Expect.equals("CInt.v", CAlias.v);
  Expect.equals("ExtC.g", CInt.g);
  Expect.equals("ExtC.m()", CAlias.m());
  const extCM = ExtC.m;
  const cIntM = CInt.m;
  Expect.identical(extCM, cIntM);

  Expect.equals("ExtM.v", MAlias.v);
  MAlias.s = "MAlias.s";
  Expect.equals("MAlias.s", ExtM.v);
  Expect.equals("ExtM.g", MAlias.g);
  Expect.equals("ExtM.m()", MAlias.m());
  const extMM = ExtM.m;
  const mAliasM = MAlias.m;
  Expect.identical(extMM, mAliasM);

  Expect.equals("ExtMC.v", MCInt.v);
  MCInt.s = "MCInt.s";
  Expect.equals("MCInt.s", ExtMC.v);
  Expect.equals("ExtMC.g", MCInt.g);
  Expect.equals("ExtMC.m()", MCInt.m());
  const extMCM = ExtMC.m;
  const mcIntM = MCInt.m;
  Expect.identical(extMCM, mcIntM);

  Expect.equals("ExtE.v", EAlias.v);
  EAlias.s = "EAlias.s";
  Expect.equals("EAlias.s", ExtE.v);
  Expect.equals("ExtE.g", EAlias.g);
  Expect.equals("ExtE.m()", EAlias.m());
  const extEM = ExtE.m;
  const eAliasM = EAlias.m;
  Expect.identical(extEM, eAliasM);

  Expect.equals("ExtET.v", ETAlias.v);
  ETAlias.s = "ETAlias.s";
  Expect.equals("ETAlias.s", ExtET.v);
  Expect.equals("ExtET.g", ETAlias.g);
  Expect.equals("ExtET.m()", ETAlias.m());
  const extETM = ExtET.m;
  const etAliasM = ETAlias.m;
  Expect.identical(extETM, etAliasM);
}
