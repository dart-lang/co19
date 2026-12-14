// Copyright (c) 2011, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A symbol literal denotes a name that would be either a valid
/// declaration name, a valid library name, or `void`.
///
/// <symbolLiteral> ::=
///   '#' (<identifier> ('.' <identifier>)* | <operator> | 'void')
/// ...
/// Let `id` be an identifier that does not begin with an underscore (`_`).
/// The symbol literal `#id` evaluates to an instance of `Symbol` representing
/// the identifier `id`.
///
/// A symbol literal `#id1.id2...idn` where `id1, ..., idn` are identifiers
/// evaluates to an instance of `Symbol` representing that particular sequence
/// of identifiers.
///
/// @description Checks that symbol literals of the form `#id` and
/// `#id1.id2...idn` can be used and are identical to the corresponding constant
/// `Symbol` objects.
/// @author ilya

import '../../../Utils/expect.dart';

main() {
  const CheckIdentical(const Symbol('foo'), #foo);
  const CheckIdentical(const Symbol('Foo'), #Foo);
  const CheckIdentical(const Symbol(r'$'), #$);
  const CheckIdentical(const Symbol(r'foo$bar_123'), #foo$bar_123);
  const CheckIdentical(const Symbol('foo.bar'), #foo.bar);
  const CheckIdentical(const Symbol(r'foo_.bar123$'), #foo_.bar123$);
  const CheckIdentical(const Symbol('a.b.c.d.e'), #a.b.c.d.e);

  Expect.identical(const Symbol('foo'), #foo);
  Expect.identical(const Symbol('Foo'), #Foo);
  Expect.identical(const Symbol(r'$'), #$);
  Expect.identical(const Symbol(r'foo$bar_123'), #foo$bar_123);
  Expect.identical(const Symbol('foo.bar'), #foo.bar);
  Expect.identical(const Symbol(r'foo_.bar123$'), #foo_.bar123$);
  Expect.identical(const Symbol('a.b.c.d.e'), #a.b.c.d.e);
}
