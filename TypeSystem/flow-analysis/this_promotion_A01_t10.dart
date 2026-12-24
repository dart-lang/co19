// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion The reserved word `this`, when defined, denotes the current
/// instance of the enclosing class, and hence it is known that if `this is T`
/// yields true then it is sound to promote the static type of `this` as if
/// `this` had been a local variable, and similarly for all other situations
/// where the local variable would be promoted.
///
/// @description Checks that `this` is not promoted where a local variable
/// would not be promoted: in the `false` continuation of `this is T`, in the
/// `true` continuation of `this is! T`, after the end of the scope of the
/// promotion, and when `T` is not a subtype of the static type of `this`.
/// @author sgrekhov22@gmail.com

class C<X> {
  void test1() {
    if (this is D) {
    } else {
      D d = this;
//          ^^^^
// [analyzer] unspecified
// [cfe] unspecified
    }
  }

  void test2() {
    if (this is! D) {
      D d = this;
//          ^^^^
// [analyzer] unspecified
// [cfe] unspecified
    }
  }

  void test3() {
    if (this is D) {}
    D d = this;
//        ^^^^
// [analyzer] unspecified
// [cfe] unspecified
  }

  void test4() {
    if (this is C<int>) {
      C<int> c = this;
//               ^^^^
// [analyzer] unspecified
// [cfe] unspecified
    }
  }

  void test5() {
    if (this is E) {
      this.foo();
//         ^^^
// [analyzer] unspecified
// [cfe] unspecified
    }
  }
}

class D extends C<int> {}

class E {
  void foo() {}
}

extension Ext on num {
  void test() {
    if (this is int) {}
    this.isEven;
//       ^^^^^^
// [analyzer] unspecified
// [cfe] unspecified
  }
}

main() {
  print(C);
  1.test();
}
