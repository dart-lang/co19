// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A symbol literal denotes a name that would be either a valid
/// declaration name, a valid library name, or `void`.
///
/// <symbolLiteral> ::=
///   '#' (<identifier> ('.' <identifier>)* | <operator> | 'void')
/// ...
/// For the value `o` of a symbol literal representing a source code term as
/// specified in the previous paragraphs, we say that `o` is a non-private
/// symbol based on the string whose contents is the characters of that term,
/// without whitespace.
///
/// @description Checks that whitespace is allowed between the tokens of a
/// symbol literal, and that it is not a part of the string on which the symbol
/// is based.
/// @author sgrekhov22@gmail.com

import '../../../Utils/expect.dart';

main() {
  const CheckIdentical(const Symbol('foo'), # foo);
  const CheckIdentical(const Symbol('foo.bar'), #foo . bar);
  const CheckIdentical(const Symbol('foo.bar.baz'), #
      foo
      .
      bar.
      baz);
  const CheckIdentical(const Symbol('+'), #  +);
  const CheckIdentical(const Symbol('[]='), #	[]=);
  const CheckIdentical(const Symbol('void'), #
      void);

  Expect.identical(const Symbol('foo'), # foo);
  Expect.identical(const Symbol('foo.bar'), #foo . bar);
  Expect.identical(const Symbol('foo.bar.baz'), #
      foo
      .
      bar.
      baz);
  Expect.identical(const Symbol('+'), #  +);
  Expect.identical(const Symbol('[]='), #	[]=);
  Expect.identical(const Symbol('void'), #
      void);
}
