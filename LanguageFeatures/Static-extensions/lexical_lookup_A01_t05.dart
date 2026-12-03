// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion In addition to the member invocations specified above, it is also
/// possible to invoke a static member of the enclosing declaration based on
/// lexical lookup. This case is applicable when an expression in an extension
/// declaration resolves to an invocation of a static member of the enclosing
/// extension.
///
/// @description Checks that a static member of an extension can be invoked
/// based on lexical lookup in a factory constructor declared in the extension.
/// Test static variables, constants, getters, setters and methods used in the
/// body of the constructor and in default values of its parameters. Test also
/// that the static members of the extension shadow top-level declarations
/// with the same names.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';

const k = "top-level k";
String v = "top-level v";
String get g => "top-level g";
set s(String value) {
  v = value;
}
String m() => "top-level m()";

class C {
  final String id;
  C(this.id);
}

mixin M {
  String get id;
}

class MO with M {
  final String id;
  MO(this.id);
}

mixin class MC {
  String id = "";
}

enum E {
  e0, e1;
}

extension type ET(String id) {}

extension ExtC on C {
  static const k = "ExtC.k";
  static String v = "ExtC.v";
  static String get g => "ExtC.g";
  static set s(String value) {
    v = value;
  }
  static String m() => "ExtC.m()";

  factory named([String p = k]) {
    s = "$p;$v";
    return C("$v;$g;${m()}");
  }
}

extension ExtM on M {
  static const k = "ExtM.k";
  static String v = "ExtM.v";
  static String get g => "ExtM.g";
  static set s(String value) {
    v = value;
  }
  static String m() => "ExtM.m()";

  factory named([String p = k]) {
    s = "$p;$v";
    return MO("$v;$g;${m()}");
  }
}

extension ExtMC on MC {
  static const k = "ExtMC.k";
  static String v = "ExtMC.v";
  static String get g => "ExtMC.g";
  static set s(String value) {
    v = value;
  }
  static String m() => "ExtMC.m()";

  factory named([String p = k]) {
    s = "$p;$v";
    return MC()..id = "$v;$g;${m()}";
  }
}

extension ExtE on E {
  static const k = "ExtE.k";
  static String v = "ExtE.v";
  static String get g => "ExtE.g";
  static set s(String value) {
    v = value;
  }
  static String m() => "ExtE.m()";

  factory named([String p = k]) {
    s = "$p;$v";
    return "$v;$g;${m()}" == "ExtE.k;ExtE.v;ExtE.g;ExtE.m()" ? E.e1 : E.e0;
  }
}

extension ExtET on ET {
  static const k = "ExtET.k";
  static String v = "ExtET.v";
  static String get g => "ExtET.g";
  static set s(String value) {
    v = value;
  }
  static String m() => "ExtET.m()";

  factory named([String p = k]) {
    s = "$p;$v";
    return ET("$v;$g;${m()}");
  }
}

main() {
  Expect.equals("ExtC.k;ExtC.v;ExtC.g;ExtC.m()", C.named().id);
  Expect.equals("x;ExtC.k;ExtC.v;ExtC.g;ExtC.m()", C.named("x").id);

  Expect.equals("ExtM.k;ExtM.v;ExtM.g;ExtM.m()", M.named().id);
  Expect.equals("x;ExtM.k;ExtM.v;ExtM.g;ExtM.m()", M.named("x").id);

  Expect.equals("ExtMC.k;ExtMC.v;ExtMC.g;ExtMC.m()", MC.named().id);
  Expect.equals("x;ExtMC.k;ExtMC.v;ExtMC.g;ExtMC.m()", MC.named("x").id);

  Expect.equals(E.e1, E.named());

  Expect.equals("ExtET.k;ExtET.v;ExtET.g;ExtET.m()", ET.named().id);
  Expect.equals("x;ExtET.k;ExtET.v;ExtET.g;ExtET.m()", ET.named("x").id);

  Expect.equals("top-level v", v);
}
