// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion The dynamic semantics of static members of an extension is the
/// same as the dynamic semantics of other static functions.
///
/// @description Checks that static members declared in an extension can be
/// used in compound assignments, null-aware assignments, and prefix and
/// postfix increment and decrement expressions via the on-declaration of the
/// extension, and that these expressions have the same values and side effects
/// as for other static members. Test static variables and pairs of static
/// getters and setters. Test also on-declarations denoted by identifiers with
/// an import prefix.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';
import 'static_member_A06_lib.dart' as p;

class C {}

mixin M {}

mixin class MC {}

enum E { e0 }

extension type ET(int _) {}

extension ExtC on C {
  static int v = 0;
  static String? n;
  static String log = "";
  static int _p = 0;
  static int get p {
    log += "get;";
    return _p;
  }

  static set p(int value) {
    log += "set($value);";
    _p = value;
  }
}

extension ExtM on M {
  static int v = 0;
  static String? n;
  static String log = "";
  static int _p = 0;
  static int get p {
    log += "get;";
    return _p;
  }

  static set p(int value) {
    log += "set($value);";
    _p = value;
  }
}

extension ExtMC on MC {
  static int v = 0;
  static String? n;
  static String log = "";
  static int _p = 0;
  static int get p {
    log += "get;";
    return _p;
  }

  static set p(int value) {
    log += "set($value);";
    _p = value;
  }
}

extension ExtE on E {
  static int v = 0;
  static String? n;
  static String log = "";
  static int _p = 0;
  static int get p {
    log += "get;";
    return _p;
  }

  static set p(int value) {
    log += "set($value);";
    _p = value;
  }
}

extension ExtET on ET {
  static int v = 0;
  static String? n;
  static String log = "";
  static int _p = 0;
  static int get p {
    log += "get;";
    return _p;
  }

  static set p(int value) {
    log += "set($value);";
    _p = value;
  }
}

main() {
  Expect.equals(1, C.v = 1);
  Expect.equals(1, ExtC.v);
  Expect.equals(3, C.v += 2);
  Expect.equals(1, C.v -= 2);
  Expect.equals(5, C.v *= 5);
  Expect.equals(5, C.v++);
  Expect.equals(6, ExtC.v);
  Expect.equals(6, C.v--);
  Expect.equals(5, ExtC.v);
  Expect.equals(6, ++C.v);
  Expect.equals(5, --C.v);
  Expect.equals(5, ExtC.v);
  Expect.isNull(C.n);
  Expect.equals("a", C.n ??= "a");
  Expect.equals("a", C.n ??= "b");
  Expect.equals("a", ExtC.n);
  Expect.equals(2, C.p += 2);
  Expect.equals("get;set(2);", ExtC.log);
  Expect.equals(2, C.p++);
  Expect.equals("get;set(2);get;set(3);", ExtC.log);
  Expect.equals(4, ++C.p);
  Expect.equals("get;set(2);get;set(3);get;set(4);", ExtC.log);
  Expect.equals(4, ExtC.p);

  Expect.equals(1, M.v = 1);
  Expect.equals(1, ExtM.v);
  Expect.equals(3, M.v += 2);
  Expect.equals(1, M.v -= 2);
  Expect.equals(5, M.v *= 5);
  Expect.equals(5, M.v++);
  Expect.equals(6, ExtM.v);
  Expect.equals(6, M.v--);
  Expect.equals(5, ExtM.v);
  Expect.equals(6, ++M.v);
  Expect.equals(5, --M.v);
  Expect.equals(5, ExtM.v);
  Expect.isNull(M.n);
  Expect.equals("a", M.n ??= "a");
  Expect.equals("a", M.n ??= "b");
  Expect.equals("a", ExtM.n);
  Expect.equals(2, M.p += 2);
  Expect.equals("get;set(2);", ExtM.log);
  Expect.equals(2, M.p++);
  Expect.equals("get;set(2);get;set(3);", ExtM.log);
  Expect.equals(4, ++M.p);
  Expect.equals("get;set(2);get;set(3);get;set(4);", ExtM.log);
  Expect.equals(4, ExtM.p);

  Expect.equals(1, MC.v = 1);
  Expect.equals(1, ExtMC.v);
  Expect.equals(3, MC.v += 2);
  Expect.equals(1, MC.v -= 2);
  Expect.equals(5, MC.v *= 5);
  Expect.equals(5, MC.v++);
  Expect.equals(6, ExtMC.v);
  Expect.equals(6, MC.v--);
  Expect.equals(5, ExtMC.v);
  Expect.equals(6, ++MC.v);
  Expect.equals(5, --MC.v);
  Expect.equals(5, ExtMC.v);
  Expect.isNull(MC.n);
  Expect.equals("a", MC.n ??= "a");
  Expect.equals("a", MC.n ??= "b");
  Expect.equals("a", ExtMC.n);
  Expect.equals(2, MC.p += 2);
  Expect.equals("get;set(2);", ExtMC.log);
  Expect.equals(2, MC.p++);
  Expect.equals("get;set(2);get;set(3);", ExtMC.log);
  Expect.equals(4, ++MC.p);
  Expect.equals("get;set(2);get;set(3);get;set(4);", ExtMC.log);
  Expect.equals(4, ExtMC.p);

  Expect.equals(1, E.v = 1);
  Expect.equals(1, ExtE.v);
  Expect.equals(3, E.v += 2);
  Expect.equals(1, E.v -= 2);
  Expect.equals(5, E.v *= 5);
  Expect.equals(5, E.v++);
  Expect.equals(6, ExtE.v);
  Expect.equals(6, E.v--);
  Expect.equals(5, ExtE.v);
  Expect.equals(6, ++E.v);
  Expect.equals(5, --E.v);
  Expect.equals(5, ExtE.v);
  Expect.isNull(E.n);
  Expect.equals("a", E.n ??= "a");
  Expect.equals("a", E.n ??= "b");
  Expect.equals("a", ExtE.n);
  Expect.equals(2, E.p += 2);
  Expect.equals("get;set(2);", ExtE.log);
  Expect.equals(2, E.p++);
  Expect.equals("get;set(2);get;set(3);", ExtE.log);
  Expect.equals(4, ++E.p);
  Expect.equals("get;set(2);get;set(3);get;set(4);", ExtE.log);
  Expect.equals(4, ExtE.p);

  Expect.equals(1, ET.v = 1);
  Expect.equals(1, ExtET.v);
  Expect.equals(3, ET.v += 2);
  Expect.equals(1, ET.v -= 2);
  Expect.equals(5, ET.v *= 5);
  Expect.equals(5, ET.v++);
  Expect.equals(6, ExtET.v);
  Expect.equals(6, ET.v--);
  Expect.equals(5, ExtET.v);
  Expect.equals(6, ++ET.v);
  Expect.equals(5, --ET.v);
  Expect.equals(5, ExtET.v);
  Expect.isNull(ET.n);
  Expect.equals("a", ET.n ??= "a");
  Expect.equals("a", ET.n ??= "b");
  Expect.equals("a", ExtET.n);
  Expect.equals(2, ET.p += 2);
  Expect.equals("get;set(2);", ExtET.log);
  Expect.equals(2, ET.p++);
  Expect.equals("get;set(2);get;set(3);", ExtET.log);
  Expect.equals(4, ++ET.p);
  Expect.equals("get;set(2);get;set(3);get;set(4);", ExtET.log);
  Expect.equals(4, ExtET.p);

  p.C.v = "a";
  Expect.equals("ab", p.C.v += "b");
  Expect.equals("ab", p.ExtC.v);

  p.M.v = "a";
  Expect.equals("ab", p.M.v += "b");
  Expect.equals("ab", p.ExtM.v);

  p.MC.v = "a";
  Expect.equals("ab", p.MC.v += "b");
  Expect.equals("ab", p.ExtMC.v);

  p.E.v = "a";
  Expect.equals("ab", p.E.v += "b");
  Expect.equals("ab", p.ExtE.v);

  p.ET.v = "a";
  Expect.equals("ab", p.ET.v += "b");
  Expect.equals("ab", p.ExtET.v);
}
