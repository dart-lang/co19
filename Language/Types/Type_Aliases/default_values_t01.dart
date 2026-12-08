// Copyright (c) 2019, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion It is a compile-time error if any default values are specified in
/// the signature of a function type in a type alias
///
/// @description Checks that it is a compile-time error if any default values are
/// specified in the signature of a function type in a type alias
/// @author sgrekhov@unipro.ru

typedef F1 = void Function(String s = "");
//                                  ^
// [analyzer] unspecified
// [cfe] unspecified
typedef F2 = String Function(String s, int i = -1);
//                                           ^
// [analyzer] unspecified
// [cfe] unspecified
typedef F3 = int Function(String s, [int i = -1]);
//                                         ^
// [analyzer] unspecified
// [cfe] unspecified
typedef F4 = dynamic Function(String s, {int i = -1});
//                                             ^
// [analyzer] unspecified
// [cfe] unspecified

main() {
}
