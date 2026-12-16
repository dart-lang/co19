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
/// @description Library containing extensions which declare constructors named
/// `foo`. Used by the tests that check that extensions which are not
/// accessible in the importing library are not included in `M`. The extensions
/// with a public name can be hidden by a `hide` combinator or by a `show`
/// combinator that doesn't show them. The extensions with a private name and
/// the unnamed extensions are not imported at all.
/// @author sgrekhov22@gmail.com

class C<X> {
  final String id;
  C(this.id);
}

mixin M<X> {}

class MO<X> with M<X> {
  final String id;
  MO(this.id);
}

mixin class MC<X> {
  String id = "";
}

enum E<X> {
  e0<Never>(),
  e1<Never>();
}

extension type ET<X>(String id) {}

extension ExtC2<T> on C<T> {
  factory foo(String id) => C<T>("ExtC2.foo($id)");
}

extension _ExtC3<T> on C<T> {
  factory foo(String id) => C<T>("_ExtC3.foo($id)");
}

extension<T> on C<T> {
  factory foo(String id) => C<T>("UnnamedC.foo($id)");
}

extension ExtM2<T> on M<T> {
  factory foo(String id) => MO<T>("ExtM2.foo($id)");
}

extension _ExtM3<T> on M<T> {
  factory foo(String id) => MO<T>("_ExtM3.foo($id)");
}

extension<T> on M<T> {
  factory foo(String id) => MO<T>("UnnamedM.foo($id)");
}

extension ExtMC2<T> on MC<T> {
  factory foo(String id) => MC<T>()..id = "ExtMC2.foo($id)";
}

extension _ExtMC3<T> on MC<T> {
  factory foo(String id) => MC<T>()..id = "_ExtMC3.foo($id)";
}

extension<T> on MC<T> {
  factory foo(String id) => MC<T>()..id = "UnnamedMC.foo($id)";
}

extension ExtE2<T> on E<T> {
  factory foo() => E.e1;
}

extension _ExtE3<T> on E<T> {
  factory foo() => E.e1;
}

extension<T> on E<T> {
  factory foo() => E.e1;
}

extension ExtET2<T> on ET<T> {
  factory foo(String id) => ET<T>("ExtET2.foo($id)");
}

extension _ExtET3<T> on ET<T> {
  factory foo(String id) => ET<T>("_ExtET3.foo($id)");
}

extension<T> on ET<T> {
  factory foo(String id) => ET<T>("UnnamedET.foo($id)");
}
