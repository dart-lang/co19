// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A symbol literal `#_id` where `_id` is an identifier evaluates
/// to an instance of `Symbol` representing the private identifier `_id` of the
/// enclosing library. All occurrences of `#_id` in the same library evaluate to
/// the same object, and no other symbol literal or `Symbol` constructor
/// invocation evaluates to the same object, nor to a `Symbol` instance that is
/// equal to that object according to the `==` operator.
///
/// @description Checks that `#_id` represents the private identifier `_id` of
/// the enclosing library. Test that it is equal to the member name of an
/// invocation of a member named `_id` performed in the same library, and that
/// it is not equal to the member name of such an invocation performed in
/// another library.
/// @author sgrekhov22@gmail.com

import '../../../Utils/expect.dart';
import 'symbols_lib.dart';

class MemberNameGetter {
  dynamic noSuchMethod(Invocation i) => i.memberName;
}

main() {
  dynamic o1 = MemberNameGetter();
  Expect.equals(#_foo, o1._foo());
  Expect.equals(#_foo, o1._foo);
  Expect.notEquals(#_foo, invokePrivateFoo(o1));
  Expect.equals(libPrivateFoo, invokePrivateFoo(o1));

  dynamic o2 = LibMemberNameGetter();
  Expect.equals(#_foo, o2._foo());
  Expect.notEquals(#_foo, invokePrivateFoo(o2));
  Expect.equals(libPrivateFoo, invokePrivateFoo(o2));
}
