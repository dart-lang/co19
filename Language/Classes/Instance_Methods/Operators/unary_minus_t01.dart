// Copyright (c) 2011, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion The name of the unary operator `-` is `unary-`.
///
/// @description Checks that the name of unary operator `-` is `unary-`. Test
/// that `Invocation.memberName` passed to `noSuchMethod` for an invocation of
/// the unary operator `-` is `Symbol('unary-')`.
/// @author ilya
/// @author sgrekhov@unipro.ru

import '../../../../Utils/expect.dart';

abstract class A {
  Object? operator -();
}

class C implements A {
  @override
  Object? noSuchMethod(Invocation invocation) => invocation.memberName;
}

class D {
  @override
  Object? noSuchMethod(Invocation invocation) => invocation.memberName;
}

main() {
  // Invocation of a `noSuchMethod` forwarder.
  Expect.equals(const Symbol('unary-'), -C());
  // Dynamic invocation.
  dynamic d = D();
  Expect.equals(const Symbol('unary-'), -d);
}
