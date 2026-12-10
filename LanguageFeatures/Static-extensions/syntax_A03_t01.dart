// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion It is no longer an error to declare a factory constructor,
/// redirecting or not, in an extension declaration that has an on-declaration.
/// ...
/// Such declarations may of course give rise to errors as usual, e.g., if a
/// redirecting factory constructor redirects to a constructor that does not
/// exist, or there is a redirection cycle.
///
/// @description Checks that it is a compile-time error if a non-redirecting
/// factory constructor declared in an extension is constant, has no body, or
/// has a body that may complete normally.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

class C<X> {
  const C();
}

mixin M<X> {}

class MO<X> with M<X> {
  const MO();
}

mixin class MC<X> {
  const MC();
}

enum E<X> {
  e0<Never>();
}

extension type const ET<X>(int _) implements Object {}

extension ExtC<T> on C<T> {
  const factory f1() => C<T>();
//^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const factory f2() {
//^^^^^
// [analyzer] unspecified
// [cfe] unspecified
    return C<T>();
  }

  factory f3();
//        ^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f4() {}
//        ^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension ExtM<T> on M<T> {
  const factory f1() => MO<T>();
//^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const factory f2() {
//^^^^^
// [analyzer] unspecified
// [cfe] unspecified
    return MO<T>();
  }

  factory f3();
//        ^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f4() {}
//        ^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension ExtMC<T> on MC<T> {
  const factory f1() => MC<T>();
//^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const factory f2() {
//^^^^^
// [analyzer] unspecified
// [cfe] unspecified
    return MC<T>();
  }

  factory f3();
//        ^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f4() {}
//        ^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension ExtE<T> on E<T> {
  const factory f1() => E.e0;
//^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const factory f2() {
//^^^^^
// [analyzer] unspecified
// [cfe] unspecified
    return E.e0;
  }

  factory f3();
//        ^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f4() {}
//        ^^
// [analyzer] unspecified
// [cfe] unspecified
}

extension ExtET<T> on ET<T> {
  const factory f1() => ET<T>(0);
//^^^^^
// [analyzer] unspecified
// [cfe] unspecified

  const factory f2() {
//^^^^^
// [analyzer] unspecified
// [cfe] unspecified
    return ET<T>(0);
  }

  factory f3();
//        ^^
// [analyzer] unspecified
// [cfe] unspecified

  factory f4() {}
//        ^^
// [analyzer] unspecified
// [cfe] unspecified
}

main() {
  print(C);
  print(M);
  print(MC);
  print(E);
  print(ET);
}
