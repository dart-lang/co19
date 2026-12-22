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
/// Note that no attempt is made to determine that some constructors are "more
/// specific" or "less specific", it is simply a conflict if there are multiple
/// constructors with the requested name in the accessible extensions.
///
/// @description Checks that it is a compile-time error if `M` contains two or
/// more elements even if the actual type arguments of `C` match the on-type of
/// only one of the extensions, because the on-types have different structure
/// (`C<T>` and `C<List<T>>`). Test constructors without formal parameters, so
/// the type arguments of `C` are the only source of information for choosing
/// an extension.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

class C<X> {
  C._();
}

mixin M<X> {}

class MO<X> with M<X> {
  MO._();
}

mixin class MC<X> {
  MC._();
}

enum E<X> {
  e0<Never>._();

  const E._();
}

extension type ET<X>._(int _) {}

extension ExtC<T> on C<T> {
  factory ctx() => C<T>._();
  factory() => C<T>._();
}

extension ExtCList<T> on C<List<T>> {
  factory ctx() => C<List<T>>._();
  factory() => C<List<T>>._();
}

extension ExtM<T> on M<T> {
  factory ctx() => MO<T>._();
  factory() => MO<T>._();
}

extension ExtMList<T> on M<List<T>> {
  factory ctx() => MO<List<T>>._();
  factory() => MO<List<T>>._();
}

extension ExtMC<T> on MC<T> {
  factory ctx() => MC<T>._();
  factory() => MC<T>._();
}

extension ExtMCList<T> on MC<List<T>> {
  factory ctx() => MC<List<T>>._();
  factory() => MC<List<T>>._();
}

extension ExtE<T> on E<T> {
  factory ctx() => E.e0;
  factory() => E.e0;
}

extension ExtEList<T> on E<List<T>> {
  factory ctx() => E.e0;
  factory() => E.e0;
}

extension ExtET<T> on ET<T> {
  factory ctx() => ET<T>._(0);
  factory() => ET<T>._(0);
}

extension ExtETList<T> on ET<List<T>> {
  factory ctx() => ET<List<T>>._(0);
  factory() => ET<List<T>>._(0);
}

main() {
  C<int>.ctx();
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  C<int>();
//^
// [analyzer] unspecified
// [cfe] unspecified

  C<int>.new();
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  C<List<int>>.ctx();
//             ^^^
// [analyzer] unspecified
// [cfe] unspecified

  C<List<int>>();
//^
// [analyzer] unspecified
// [cfe] unspecified

  C<List<int>>.new();
//             ^^^
// [analyzer] unspecified
// [cfe] unspecified

  C<int>.ctx;
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  C<int>.new;
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  C<List<int>>.ctx;
//             ^^^
// [analyzer] unspecified
// [cfe] unspecified

  C<List<int>>.new;
//             ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M<int>.ctx();
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M<int>();
//^
// [analyzer] unspecified
// [cfe] unspecified

  M<int>.new();
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M<List<int>>.ctx();
//             ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M<List<int>>();
//^
// [analyzer] unspecified
// [cfe] unspecified

  M<List<int>>.new();
//             ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M<int>.ctx;
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M<int>.new;
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M<List<int>>.ctx;
//             ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M<List<int>>.new;
//             ^^^
// [analyzer] unspecified
// [cfe] unspecified

  MC<int>.ctx();
//        ^^^
// [analyzer] unspecified
// [cfe] unspecified

  MC<int>();
//^^
// [analyzer] unspecified
// [cfe] unspecified

  MC<int>.new();
//        ^^^
// [analyzer] unspecified
// [cfe] unspecified

  MC<List<int>>.ctx();
//              ^^^
// [analyzer] unspecified
// [cfe] unspecified

  MC<List<int>>();
//^^
// [analyzer] unspecified
// [cfe] unspecified

  MC<List<int>>.new();
//              ^^^
// [analyzer] unspecified
// [cfe] unspecified

  MC<int>.ctx;
//        ^^^
// [analyzer] unspecified
// [cfe] unspecified

  MC<int>.new;
//        ^^^
// [analyzer] unspecified
// [cfe] unspecified

  MC<List<int>>.ctx;
//              ^^^
// [analyzer] unspecified
// [cfe] unspecified

  MC<List<int>>.new;
//              ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E<int>.ctx();
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E<int>();
//^
// [analyzer] unspecified
// [cfe] unspecified

  E<int>.new();
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E<List<int>>.ctx();
//             ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E<List<int>>();
//^
// [analyzer] unspecified
// [cfe] unspecified

  E<List<int>>.new();
//             ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E<int>.ctx;
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E<int>.new;
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E<List<int>>.ctx;
//             ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E<List<int>>.new;
//             ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET<int>.ctx();
//        ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET<int>();
//^^
// [analyzer] unspecified
// [cfe] unspecified

  ET<int>.new();
//        ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET<List<int>>.ctx();
//              ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET<List<int>>();
//^^
// [analyzer] unspecified
// [cfe] unspecified

  ET<List<int>>.new();
//              ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET<int>.ctx;
//        ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET<int>.new;
//        ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET<List<int>>.ctx;
//              ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET<List<int>>.new;
//              ^^^
// [analyzer] unspecified
// [cfe] unspecified
}
