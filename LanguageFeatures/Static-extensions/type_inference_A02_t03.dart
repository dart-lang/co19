// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Consider an instance creation expression of the form
/// `C<TypeArguments>.name(arguments)` or `C<TypeArguments>(arguments)`, where
/// `E.name` is the fully resolved target of the constructor.
///
/// Type inference for such an invocation is done by performing inference on the
/// invocation `E.name(arguments)` as defined in the subsequent section, using
/// `C<TypeArguments>` as the downwards context.
///
/// @description Checks that it is a compile-time error if `E` declares a type
/// parameter that does not occur in the on-type of `E`, and the type argument
/// inferred for it from the actual arguments of
/// `C<TypeArguments>.name(arguments)` does not satisfy its bound.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

class C<X> {
  C._();
}

mixin M<X> {}

class MO<X> with M<X> {}

mixin class MC<X> {
  MC._();
}

extension type ET<X>._(int _) {}

extension ExtC<T, Y extends T> on C<T> {
  factory bar(Y _) => C<T>._();
  factory(Y _) => C<T>._();
}

extension ExtM<T, Y extends T> on M<T> {
  factory bar(Y _) => MO<T>();
  factory(Y _) => MO<T>();
}

extension ExtMC<T, Y extends T> on MC<T> {
  factory bar(Y _) => MC<T>._();
  factory(Y _) => MC<T>._();
}

extension ExtET<T, Y extends T> on ET<T> {
  factory bar(Y _) => ET<T>._(0);
  factory(Y _) => ET<T>._(0);
}

main() {
  C<int>.bar(3.14);
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

  C<int>("s");
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M<int>.bar(3.14);
//           ^^^^
// [analyzer] unspecified
// [cfe] unspecified

  M<int>("s");
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  MC<int>.bar(3.14);
//            ^^^^
// [analyzer] unspecified
// [cfe] unspecified

  MC<int>("s");
//        ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET<int>.bar(3.14);
//            ^^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET<int>("s");
//        ^^^
// [analyzer] unspecified
// [cfe] unspecified
}
