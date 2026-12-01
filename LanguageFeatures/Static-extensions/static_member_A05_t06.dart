// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Consider an extension declaration of the form
/// `extension E<S1 .. Sj> on F<T1, ..., Tk> {...}`, including in this the case
/// where either or both of `j` or `k` is `0` (that is, where the extension
/// under consideration has no type parameters and/or the on type has no type
/// arguments). If `F<T1, ..., Tk>` resolves (after type alias expansion and
/// instantiation to bound if required) to a type of the form `C<U1, ..., Um>`
/// (where again, `m` may be `0`) and if `C` is a name introduced by a class,
/// mixin, enum, or extension type declaration, then we say that the
/// on-declaration of `E` is `C`.
/// ...
/// Assume that it is an extension `E` that declares a static member named `m`.
/// The invocation is then treated as `E.m()`.
///
/// @description Checks that `C.m` is treated as `E.m` if the on-type of `E` is
/// a parameterized type, a raw type which is instantiated to bound, or a type
/// alias whose expansion is a type of the form `C<U1, ..., Um>`.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';

class C<X> {}

mixin M<X extends num> {}

mixin class MC<X> {}

enum E<X> {
  e0<int>();
}

extension type ET<X>(int _) {}

typedef MCAlias = MC<String>;
typedef ETAlias<T> = ET<List<T>>;
typedef EAlias<T> = E<T>;

extension ExtC on C<int> {
  static String v = "ExtC.v";
  static String m() => "ExtC.m()";
}

extension ExtM on M {
  static String v = "ExtM.v";
  static String m() => "ExtM.m()";
}

extension ExtMC on MCAlias {
  static String v = "ExtMC.v";
  static String m() => "ExtMC.m()";
}

extension ExtE<T extends num> on EAlias<T> {
  static String v = "ExtE.v";
  static String m() => "ExtE.m()";
}

extension ExtET<T> on ETAlias<T> {
  static String v = "ExtET.v";
  static String m() => "ExtET.m()";
}

main() {
  Expect.equals("ExtC.v", C.v);
  Expect.equals("ExtC.m()", C.m());
  const extCM = ExtC.m;
  const cM = C.m;
  Expect.identical(extCM, cM);

  Expect.equals("ExtM.v", M.v);
  Expect.equals("ExtM.m()", M.m());
  const extMM = ExtM.m;
  const mM = M.m;
  Expect.identical(extMM, mM);

  Expect.equals("ExtMC.v", MC.v);
  Expect.equals("ExtMC.m()", MC.m());
  const extMCM = ExtMC.m;
  const mcM = MC.m;
  Expect.identical(extMCM, mcM);

  Expect.equals("ExtE.v", E.v);
  Expect.equals("ExtE.m()", E.m());
  const extEM = ExtE.m;
  const eM = E.m;
  Expect.identical(extEM, eM);

  Expect.equals("ExtET.v", ET.v);
  Expect.equals("ExtET.m()", ET.m());
  const extETM = ExtET.m;
  const etM = ET.m;
  Expect.identical(extETM, etM);
}
