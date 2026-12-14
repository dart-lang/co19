// Copyright (c) 2011, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A symbol literal denotes a name that would be either a valid
/// declaration name, a valid library name, or `void`.
///
/// <symbolLiteral> ::=
///   '#' (<identifier> ('.' <identifier>)* | <operator> | 'void')
/// ...
/// A symbol literal `#op` where `op` is derived from <operator> evaluates to an
/// instance of `Symbol` representing that particular operator name.
///
/// @description Checks that symbol literals of the form `#op` can be used for
/// every operator derived from <operator> and are identical to the
/// corresponding constant `Symbol` objects.
/// @author ilya

import '../../../Utils/expect.dart';

main() {
  const CheckIdentical(const Symbol('~'), #~);
  const CheckIdentical(const Symbol('=='), #==);
  const CheckIdentical(const Symbol('[]'), #[]);
  const CheckIdentical(const Symbol('[]='), #[]=);

  const CheckIdentical(const Symbol('*'), #*);
  const CheckIdentical(const Symbol('/'), #/);
  const CheckIdentical(const Symbol('%'), #%);
  const CheckIdentical(const Symbol('~/'), #~/);

  const CheckIdentical(const Symbol('+'), #+);
  const CheckIdentical(const Symbol('-'), #-);

  const CheckIdentical(const Symbol('<<'), #<<);
  const CheckIdentical(const Symbol('>>'), #>>);
  const CheckIdentical(const Symbol('>>>'), #>>>);

  const CheckIdentical(const Symbol('<'), #<);
  const CheckIdentical(const Symbol('<='), #<=);
  const CheckIdentical(const Symbol('>'), #>);
  const CheckIdentical(const Symbol('>='), #>=);

  const CheckIdentical(const Symbol('&'), #&);
  const CheckIdentical(const Symbol('^'), #^);
  const CheckIdentical(const Symbol('|'), #|);

  Expect.identical(const Symbol('~'), #~);
  Expect.identical(const Symbol('=='), #==);
  Expect.identical(const Symbol('[]'), #[]);
  Expect.identical(const Symbol('[]='), #[]=);
  Expect.identical(const Symbol('*'), #*);
  Expect.identical(const Symbol('/'), #/);
  Expect.identical(const Symbol('%'), #%);
  Expect.identical(const Symbol('~/'), #~/);
  Expect.identical(const Symbol('+'), #+);
  Expect.identical(const Symbol('-'), #-);
  Expect.identical(const Symbol('<<'), #<<);
  Expect.identical(const Symbol('>>'), #>>);
  Expect.identical(const Symbol('>>>'), #>>>);
  Expect.identical(const Symbol('<'), #<);
  Expect.identical(const Symbol('<='), #<=);
  Expect.identical(const Symbol('>'), #>);
  Expect.identical(const Symbol('>='), #>=);
  Expect.identical(const Symbol('&'), #&);
  Expect.identical(const Symbol('^'), #^);
  Expect.identical(const Symbol('|'), #|);
}
