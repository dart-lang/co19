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
/// @description Checks that it is a compile-time error if `M` is empty because
/// all extensions which declare a constructor named `name` are not accessible.
/// Test extensions that are declared in an imported library and are hidden by a
/// `hide` combinator, have a private name, or have no name.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=static-extensions

import 'constructor_A14_lib2.dart' hide ExtC2, ExtM2, ExtMC2, ExtE2, ExtET2;

main() {
  C.foo("1");
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  C<int>.foo("2");
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  C.foo;
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  C<int>.foo;
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M.foo("1");
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M<int>.foo("2");
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M.foo;
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  M<int>.foo;
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  MC.foo("1");
//   ^^^
// [analyzer] unspecified
// [cfe] unspecified

  MC<int>.foo("2");
//        ^^^
// [analyzer] unspecified
// [cfe] unspecified

  MC.foo;
//   ^^^
// [analyzer] unspecified
// [cfe] unspecified

  MC<int>.foo;
//        ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E.foo();
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E<int>.foo();
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E.foo;
//  ^^^
// [analyzer] unspecified
// [cfe] unspecified

  E<int>.foo;
//       ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET.foo("1");
//   ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET<int>.foo("2");
//        ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET.foo;
//   ^^^
// [analyzer] unspecified
// [cfe] unspecified

  ET<int>.foo;
//        ^^^
// [analyzer] unspecified
// [cfe] unspecified
}
