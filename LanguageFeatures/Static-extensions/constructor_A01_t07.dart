// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion It is a compile-time error to declare a constructor in an
/// extension whose on-type is not regular-bounded, assuming that the type
/// arguments substituted for the type parameters declared by the extension
/// satisfy the bounds on the parameters.
///
/// @description Checks that it is not an error to declare a factory
/// constructor in an extension whose on-type is regular-bounded assuming that
/// the type arguments substituted for the type parameters declared by the
/// extension satisfy their bounds.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import '../../Utils/expect.dart';

class C<X extends C<X>> {}

class D extends C<D> {}

mixin M<X extends M<X>> {}

class MO<X extends M<X>> with M<X> {}

class MD with M<MD> {}

mixin class MC<X extends MC<X>> {}

class MCD extends MC<MCD> {}

enum E<X extends E<X>> {
  e0<Never>();
}

extension type ET<X extends ET<X>>._(int id) {}

extension ExtC<T extends C<T>> on C<T> {
  factory foo() => C<T>();
  factory bar() = C<T>.new;
}

extension ExtM<T extends M<T>> on M<T> {
  factory foo() => MO<T>();
  factory bar() = MO<T>.new;
}

extension ExtMC<T extends MC<T>> on MC<T> {
  factory foo() => MC<T>();
  factory bar() = MC<T>.new;
}

extension ExtE<T extends E<T>> on E<T> {
  factory foo() => E.e0;
}

extension ExtET<T extends ET<T>> on ET<T> {
  factory foo(int id) => ET<T>._(id);
  factory bar(int id) = ET<T>._;
}

main() {
  Expect.runtimeIsType<C<D>>(ExtC<D>.foo());
  Expect.runtimeIsNotType<C<Never>>(ExtC<D>.foo());
  Expect.runtimeIsType<C<D>>(ExtC<D>.bar());
  Expect.runtimeIsNotType<C<Never>>(ExtC<D>.bar());
  C<D> c1 = C.foo();
  Expect.runtimeIsNotType<C<Never>>(c1);
  C<D> c2 = C.bar();
  Expect.runtimeIsNotType<C<Never>>(c2);

  Expect.runtimeIsType<MO<MD>>(ExtM<MD>.foo());
  Expect.runtimeIsType<MO<MD>>(ExtM<MD>.bar());
  M<MD> m = M.foo();
  Expect.runtimeIsType<MO<MD>>(m);
  Expect.runtimeIsNotType<M<Never>>(m);

  Expect.runtimeIsType<MC<MCD>>(ExtMC<MCD>.foo());
  Expect.runtimeIsType<MC<MCD>>(ExtMC<MCD>.bar());
  MC<MCD> mc = MC.foo();
  Expect.runtimeIsNotType<MC<Never>>(mc);

  Expect.identical(E.e0, ExtE<Never>.foo());
  E<Never> e = E.foo();
  Expect.identical(E.e0, e);

  Expect.equals(1, ExtET<Never>.foo(1).id);
  Expect.equals(2, ExtET<Never>.bar(2).id);
  ET<Never> et = ET.foo(3);
  Expect.equals(3, et.id);
}
