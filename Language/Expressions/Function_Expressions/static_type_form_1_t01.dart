// Copyright (c) 2011, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion The static type of a function literal of the form
/// (T1 a1,...,Tn an, [Tn+1 xn+1 = d1,...,Tn+k xn+k = dk]) => e is
/// (T1,...,Tn, [Tn+1 xn+1,...,Tn+k xn+k]) -> T0, where T0 is the static type
/// of e.
/// In any case where Ti, 1 <= i <= n + k, is not specified, it is considered
/// to have been specified as dynamic.
///
/// @description Checks that the static type of function literal of the form
/// (T1 a1,...,Tn an, [Tn+1 xn+1 = d1,...,Tn+k xn+k = dk]) => e or
/// id(T1 a1,...,Tn an, [Tn+1 xn+1 = d1,...,Tn+k xn+k = dk]) => e
/// is (T1,...,Tn, [Tn+1 xn+1,...,Tn+k xn+k]) -> T0.
/// @author msyabro

int libf() { return 1; }

typedef BoolFunc = bool Function();
typedef IntFunc = int Function();
typedef NumFunc = num Function();
typedef StringFunc = String Function();
typedef ListFunc = List Function();

typedef BoolFuncParam = bool Function(bool p1, [bool p2]);
typedef IntFuncParam = int Function(int p1, int p2);
typedef StringFuncParam = String Function(String s);
typedef ListFuncParam = List Function([Map m]);

main() {
  BoolFunc bf = () => true;
  bf = () => 1 < 2;
  bf = () => true || false;

  IntFunc intf = () => 1;
  intf = () => 1 + 2;
  intf = () => libf();

  NumFunc numf = () => 1;
  numf = () => 1.0;
  numf = () => 0;

  StringFunc sf = () => "";
  sf = () => "a""b";

  ListFunc lf = () => [];
  lf = () => const [1, 2, 3];

  BoolFuncParam bfp = (bool p1, [bool? p2]) => false;
  bfp = (bool p1, [bool p2 = false]) => false && true;

  IntFuncParam ifp = (int p1, int p2) => 0;
  ifp = (int i1, int i2) => 1 - 2;

  StringFuncParam sfp = (String s) => "string";
  sfp = (String p) => "";

  ListFuncParam lfp = ([Map m = const {}]) => [m];
  lfp = ([Map? m]) => [[m]];
}
