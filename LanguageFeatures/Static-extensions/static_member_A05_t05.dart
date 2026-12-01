// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion For the purpose of identifying the on-declaration of a given
/// extension, the types `FutureOr`, `void`, `dynamic`, and `Never` are not
/// considered to be classes, mixins, enums, or extension types, and neither are
/// record types or function types, with the exception of the types `Record` and
/// `Function`, which are considered to be classes.
/// ...
/// Assume that it is an extension `E` that declares a static member named `m`.
/// The invocation is then treated as `E.m()`.
///
/// @description Checks that `Record` and `Function` can be on-declarations of
/// extensions that declare static members, and that `Record.m` and
/// `Function.m` are treated as `E.m`. Test static variables, getters, setters,
/// methods and tearoffs.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';

extension ExtR on Record {
  static String v = "ExtR.v";
  static String get g => "ExtR.g";
  static set s(String value) {
    v = value;
  }
  static String m([String s = ""]) => "ExtR.m($s)";
}

extension ExtF on Function {
  static String v = "ExtF.v";
  static String get g => "ExtF.g";
  static set s(String value) {
    v = value;
  }
  static String m([String s = ""]) => "ExtF.m($s)";
}

main() {
  Expect.equals("ExtR.v", Record.v);
  Record.v = "Record.v = 1";
  Expect.equals("Record.v = 1", ExtR.v);
  Record.s = "Record.s = 2";
  Expect.equals("Record.s = 2", Record.v);
  Expect.equals("ExtR.g", Record.g);
  Expect.equals("ExtR.m()", Record.m());
  Expect.equals("ExtR.m(3)", Record.m("3"));
  const extRM = ExtR.m;
  const recordM = Record.m;
  Expect.identical(extRM, recordM);

  Expect.equals("ExtF.v", Function.v);
  Function.v = "Function.v = 1";
  Expect.equals("Function.v = 1", ExtF.v);
  Function.s = "Function.s = 2";
  Expect.equals("Function.s = 2", Function.v);
  Expect.equals("ExtF.g", Function.g);
  Expect.equals("ExtF.m()", Function.m());
  Expect.equals("ExtF.m(3)", Function.m("3"));
  const extFM = ExtF.m;
  const functionM = Function.m;
  Expect.identical(extFM, functionM);
}
