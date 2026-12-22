// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion It is no longer an error to declare a factory constructor,
/// redirecting or not, in an extension declaration that has an on-declaration.
///
/// @description Checks that that it is not an error to declare a
/// non-redirecting factory constructor in an extension declaration that has an
/// on-declaration. Test named extensions and non-redirecting factory
/// constructors.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';

class C.someName(var int v) {}

mixin M {}

class MO = Object with M;

mixin class MC() {}

enum E {
  e0;
}

extension type ET.someName(int v) implements num {}

extension ExtC on C {
  factory() => C.someName(1);
}

extension ExtM on M {
  factory someName() => MO();
}


extension ExtMC on MC {
  factory someName() => MC();
}

extension ExtE on E {
  factory someName() => E.e0;
}

extension ExtET on ET {
  factory() => ET.someName(2);
}

extension ExtR on Record {
  factory someName() => (42,);
}

extension ExtF on Function {
  factory someName() => foo;
}

void foo() {}

main() {
  Expect.equals(1, C().v);
  Expect.isTrue(M.someName() is MO);
  MC.someName();
  Expect.equals(E.e0, E.someName());
  Expect.equals(2, ET().v);
  Expect.equals((42,), Record.someName());
  Expect.equals(foo, Function.someName());
}
