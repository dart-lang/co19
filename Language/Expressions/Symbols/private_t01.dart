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
/// @description Checks that all occurrences of `#_id` in the same library,
/// including its parts, evaluate to the same object, and that this object is
/// not identical and not equal to any symbol created by another symbol literal
/// or by an invocation of the `Symbol` constructor in the same library.
/// @author sgrekhov22@gmail.com

library private_t01;

import '../../../Utils/expect.dart';

part 'private_t01_part.dart';

const c = #_foo;
Symbol getPrivateFoo() => #_foo;

String runtime(String s) => s;

main() {
  const CheckIdentical(#_foo, #_foo);
  const CheckIdentical(c, #_foo);
  const CheckIdentical(partPrivateFoo, #_foo);
  Expect.identical(#_foo, #_foo);
  Expect.identical(c, #_foo);
  Expect.identical(getPrivateFoo(), #_foo);
  Expect.identical(partPrivateFoo, #_foo);
  Expect.identical(getPartPrivateFoo(), #_foo);
  Expect.equals(#_foo, getPartPrivateFoo());
  Expect.equals((#_foo).hashCode, getPartPrivateFoo().hashCode);

  var others = <Symbol>[
    const Symbol('_foo'),
    Symbol('_foo'),
    new Symbol(runtime('_foo')),
    #foo,
    #_bar,
    #_foo.bar,
    #private_t01._foo,
  ];
  for (var other in others) {
    Expect.isFalse(identical(#_foo, other), '$other');
    Expect.notEquals(#_foo, other);
    Expect.notEquals(other, #_foo);
  }
  Expect.notEquals(#_foo, #_bar);
  Expect.notEquals(#_foo, #__foo);
}
