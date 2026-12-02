// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion It is a syntax error if a built-in identifier is used as the
/// declared name of a prefix, class, mixin, enum, type parameter, type alias,
/// or extension.
///
/// @description Checks that it is a compile-time error if a built-in identifier
/// `augment` is used as the declared name of a type variable.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations

class C<augment> {
//      ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

mixin M<augment> {
//      ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
}

enum E<augment> {
//     ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  e1;
}

void foo<augment>() {}
//       ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

extension Ext<augment> on List {}
//            ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef F1<augment> = int Function();
//         ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

typedef F2<augment extends Comparable<augment>> = int Function();
//         ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

const void Function<augment>()? c = null;
//                  ^^^^^^^
// [analyzer] unspecified
// [cfe] unspecified

main() {
  print(C);
  print(M);
  print(E);
  print(foo);
  print(List);
  print(F1);
  print(F2);
  print(c);
}
