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
/// @description Checks that `#_id` in different libraries evaluate to objects
/// that are not identical and not equal, and that all occurrences of `#_id` in
/// another library evaluate to the same object.
/// @author sgrekhov22@gmail.com

import '../../../Utils/expect.dart';
import 'symbols_lib.dart';

main() {
  Expect.identical(libPrivateFoo, getLibPrivateFoo());

  Expect.isFalse(identical(#_foo, libPrivateFoo));
  Expect.isFalse(identical(#_foo, getLibPrivateFoo()));
  Expect.notEquals(#_foo, libPrivateFoo);
  Expect.notEquals(libPrivateFoo, #_foo);
  Expect.notEquals(#_foo, getLibPrivateFoo());

  Expect.notEquals(libPrivateFoo, const Symbol('_foo'));
  Expect.notEquals(libPrivateFoo, libSymbolUnderscoreFoo);
  Expect.notEquals(libPrivateFoo, #foo);
}
