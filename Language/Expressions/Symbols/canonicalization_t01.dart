// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion For the value `o` of a symbol literal representing a source code
/// term as specified in the previous paragraphs, we say that `o` is a
/// non-private symbol based on the string whose contents is the characters of
/// that term, without whitespace.
/// ...
/// If `o` is the value of an invocation of the `Symbol` constructor of the form
/// `Symbol(e)`, `new Symbol(e)`, or `const Symbol(e)`, where `e` is an
/// expression (constant if necessary) that evaluates to a string `s`, we say
/// that `o` is a non-private symbol based on `s`.
/// ...
/// Assume that `i` is 1 or 2, and that `oi` is the value of a constant
/// expression which is a symbol based on the string `si`. If `s1 == s2` then
/// `o1` and `o2` is the same object.
///
/// @description Checks that constant symbols based on equal strings are
/// identical.
/// @author sgrekhov22@gmail.com

import '../../../Utils/expect.dart';
import 'symbols_lib.dart';

const foo = 'foo';
const fo = 'fo';
const o = 'o';
const dot = '.';
const bar = 'bar';

main() {
  const CheckIdentical(#foo, const Symbol(foo));
  const CheckIdentical(#foo, const Symbol(fo + o));
  const CheckIdentical(#foo, const Symbol('$fo$o'));
  const CheckIdentical(#foo, const Symbol('f' + 'oo'));
  const CheckIdentical(#foo.bar, const Symbol(foo + dot + bar));
  const CheckIdentical(#foo.bar, const Symbol('$foo.$bar'));
  const CheckIdentical(#void, const Symbol('vo' + 'id'));
  const CheckIdentical(#[]=, const Symbol('[' + ']' + '='));
  const CheckIdentical(const Symbol('_foo'), const Symbol('_' + foo));

  // Constant symbols from another library.
  const CheckIdentical(#foo, libFoo);
  const CheckIdentical(#foo, libSymbolFoo);
  const CheckIdentical(const Symbol('foo'), libFoo);
  const CheckIdentical(#foo.bar, libFooBar);
  const CheckIdentical(#+, libPlus);
  const CheckIdentical(#void, libVoid);
  const CheckIdentical(const Symbol('_foo'), libSymbolUnderscoreFoo);

  Expect.identical(#foo, const Symbol(foo));
  Expect.identical(#foo, const Symbol(fo + o));
  Expect.identical(#foo, const Symbol('$fo$o'));
  Expect.identical(#foo, const Symbol('f' + 'oo'));
  Expect.identical(#foo.bar, const Symbol(foo + dot + bar));
  Expect.identical(#foo.bar, const Symbol('$foo.$bar'));
  Expect.identical(#void, const Symbol('vo' + 'id'));
  Expect.identical(#[]=, const Symbol('[' + ']' + '='));
  Expect.identical(const Symbol('_foo'), const Symbol('_' + foo));

  // Constant symbols from another library.
  Expect.identical(#foo, libFoo);
  Expect.identical(#foo, libSymbolFoo);
  Expect.identical(const Symbol('foo'), libFoo);
  Expect.identical(#foo.bar, libFooBar);
  Expect.identical(#+, libPlus);
  Expect.identical(#void, libVoid);
  Expect.identical(const Symbol('_foo'), libSymbolUnderscoreFoo);
}
