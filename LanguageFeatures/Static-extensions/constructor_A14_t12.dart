// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Let `M` be the set of accessible extensions with on-declaration
/// `D` that declare a constructor with uniform base constructor name `name` or
/// a static member with basename `name`.
/// ...
/// Otherwise, `M` only includes extensions containing constructors with the
/// requested name. A compile-time error occurs if `M` is empty, or `M` contains
/// two or more elements. Otherwise, the invocation or reference denotes an
/// invocation of or reference to the constructor with uniform base constructor
/// name `name` which is declared by the extension declaration that `M`
/// contains.
///
/// @description Checks that an extension which declares a constructor named
/// `name` is not included in `M` if it is not accessible. Test extensions that
/// are declared in an imported library and are hidden by a `hide` combinator,
/// have a private name, or have no name. Test that in this case there is no
/// compile-time error and `C.name(arguments)`,
/// `C<TypeArguments>.name(arguments)`, `C.name` and `C<TypeArguments>.name`
/// refer to the constructor declared in an accessible extension.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';
import 'constructor_A14_lib2.dart' hide ExtC2, ExtM2, ExtMC2, ExtE2, ExtET2;

extension ExtC1<T> on C<T> {
  factory foo(String id) => C<T>("ExtC1.foo($id)");
}

extension ExtM1<T> on M<T> {
  factory foo(String id) => MO<T>("ExtM1.foo($id)");
}

extension ExtMC1<T> on MC<T> {
  factory foo(String id) => MC<T>()..id = "ExtMC1.foo($id)";
}

extension ExtE1<T> on E<T> {
  factory foo() => E.e0;
}

extension ExtET1<T> on ET<T> {
  factory foo(String id) => ET<T>("ExtET1.foo($id)");
}

main() {
  Expect.equals("ExtC1.foo(1)", C.foo("1").id);
  Expect.equals("ExtC1.foo(2)", C<int>.foo("2").id);
  var fc1 = C.foo;
  Expect.equals("ExtC1.foo(3)", fc1("3").id);
  var fc2 = C<int>.foo;
  Expect.equals("ExtC1.foo(4)", fc2("4").id);

  Expect.equals("ExtM1.foo(1)", (M.foo("1") as MO).id);
  Expect.equals("ExtM1.foo(2)", (M<int>.foo("2") as MO).id);
  var fm1 = M.foo;
  Expect.equals("ExtM1.foo(3)", (fm1("3") as MO).id);
  var fm2 = M<int>.foo;
  Expect.equals("ExtM1.foo(4)", (fm2("4") as MO).id);

  Expect.equals("ExtMC1.foo(1)", MC.foo("1").id);
  Expect.equals("ExtMC1.foo(2)", MC<int>.foo("2").id);
  var fmc1 = MC.foo;
  Expect.equals("ExtMC1.foo(3)", fmc1("3").id);
  var fmc2 = MC<int>.foo;
  Expect.equals("ExtMC1.foo(4)", fmc2("4").id);

  Expect.equals(E.e0, E.foo());
  Expect.equals(E.e0, E<int>.foo());
  var fe1 = E.foo;
  Expect.equals(E.e0, fe1());
  var fe2 = E<int>.foo;
  Expect.equals(E.e0, fe2());

  Expect.equals("ExtET1.foo(1)", ET.foo("1").id);
  Expect.equals("ExtET1.foo(2)", ET<int>.foo("2").id);
  var fet1 = ET.foo;
  Expect.equals("ExtET1.foo(3)", fet1("3").id);
  var fet2 = ET<int>.foo;
  Expect.equals("ExtET1.foo(4)", fet2("4").id);
}
