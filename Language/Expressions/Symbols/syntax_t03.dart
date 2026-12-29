// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A symbol literal denotes a name that would be either a valid
/// declaration name, a valid library name, or `void`.
///
/// <symbolLiteral> ::=
///   '#' (<identifier> ('.' <identifier>)* | <operator> | 'void')
/// ...
/// The symbol literal `#void` evaluates to an instance of `Symbol`
/// representing the reserved word `void`.
///
/// @description Checks that the symbol literal `#void` can be used and is
/// identical to `const Symbol('void')`.
/// @author sgrekhov22@gmail.com

import '../../../Utils/expect.dart';

main() {
  const CheckIdentical(const Symbol('void'), #void);
  Expect.identical(const Symbol('void'), #void);
  if (!isMinified) {
    Expect.equals(Symbol('void'), #void);
  }
  Expect.notEquals(#Void, #void);
}
