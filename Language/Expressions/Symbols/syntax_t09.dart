// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A symbol literal denotes a name that would be either a valid
/// declaration name, a valid library name, or `void`.
///
/// <symbolLiteral> ::=
///   '#' (<identifier> ('.' <identifier>)* | <operator> | 'void')
/// ...
/// A symbol literal `#id1.id2...idn` where `id1, ..., idn` are identifiers
/// evaluates to an instance of `Symbol` representing that particular sequence
/// of identifiers.
///
/// @description Checks that in an expression of the form `#id1.id2` the
/// `.id2` part is a part of the symbol literal and not a member access on the
/// value of `#id1`.
/// @author sgrekhov22@gmail.com

import '../../../Utils/expect.dart';
import '../../../Utils/static_type_helper.dart';

main() {
  Expect.identical(const Symbol('foo.hashCode'), #foo.hashCode);
  Expect.identical(const Symbol('foo.runtimeType'), #foo.runtimeType);
  Expect.identical(const Symbol('foo.toString'), #foo.toString);
  var s = #foo.hashCode;
  s.expectStaticType<Exactly<Symbol>>();
  Expect.notEquals((#foo).hashCode, #foo.hashCode);
}
