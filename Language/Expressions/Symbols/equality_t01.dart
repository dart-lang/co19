// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion If `o` is the value of an invocation of the `Symbol` constructor
/// of the form `Symbol(e)`, `new Symbol(e)`, or `const Symbol(e)`, where `e` is
/// an expression (constant if necessary) that evaluates to a string `s`, we say
/// that `o` is a non-private symbol based on `s`.
/// ...
/// If `o1` and `o2` are non-private symbols (not necessarily constant) based on
/// strings `s1` and `s2` then `o1` and `o2` are equal according to operator
/// `==` if and only if `s1 == s2`.
///
/// @description Checks that non-constant non-private symbols are equal
/// according to operator `==` if and only if the strings on which they are
/// based are equal.
/// @author sgrekhov22@gmail.com

import '../../../Utils/expect.dart';

String runtime(String s) => s;

main() {
  var foo = runtime('foo');
  var fooBar = runtime('foo') + runtime('.bar');

  Expect.equals(Symbol(foo), new Symbol(runtime('fo') + runtime('o')));
  Expect.equals(Symbol(runtime('_foo')), Symbol(runtime('_foo')));
  Expect.equals(Symbol(foo).hashCode, Symbol(runtime('foo')).hashCode);

  // Constant symbols may be minified, so compare them with non-constant
  // symbols only if minification is off.
  if (!isMinified) {
    Expect.equals(#foo, Symbol(foo));
    Expect.equals(Symbol(foo), #foo);
    Expect.equals(#foo, new Symbol(foo));
    Expect.equals(const Symbol('foo'), Symbol(foo));
    Expect.equals(#foo.bar, Symbol(fooBar));
    Expect.equals(#void, Symbol(runtime('void')));
    Expect.equals(#+, Symbol(runtime('+')));
    Expect.equals(#[]=, Symbol(runtime('[]=')));
    Expect.equals(const Symbol('_foo'), Symbol(runtime('_foo')));

    // Equal objects must have equal hash codes.
    Expect.equals((#foo).hashCode, Symbol(foo).hashCode);
    Expect.equals((#foo.bar).hashCode, Symbol(fooBar).hashCode);
    Expect.equals((#+).hashCode, Symbol(runtime('+')).hashCode);
  }

  Expect.notEquals(#foo, Symbol(runtime('bar')));
  Expect.notEquals(#foo, Symbol(runtime('Foo')));
  Expect.notEquals(#foo, Symbol(fooBar));
  Expect.notEquals(#foo.bar, Symbol(runtime('foobar')));
  Expect.notEquals(#+, Symbol(runtime('-')));
  Expect.notEquals(#[], Symbol(runtime('[]=')));
  Expect.notEquals(#void, Symbol(runtime('Void')));
  Expect.notEquals(Symbol(foo), Symbol(runtime('_foo')));
}
