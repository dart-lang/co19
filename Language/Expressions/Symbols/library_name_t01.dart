// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A symbol literal `#id1.id2...idn` where `id1, ..., idn` are
/// identifiers evaluates to an instance of `Symbol` representing that
/// particular sequence of identifiers.
///
/// This kind of symbol literal denotes the name of a library declaration, as
/// specified in a <libraryName>. Library names are not subject to library
/// privacy, even if some of its identifiers begin with an underscore.
///
/// @description Checks that a symbol literal of the form `#id1.id2...idn` is a
/// non-private symbol if some of its identifiers begin with an underscore. Test
/// the case where some of the identifiers, except the first one, begin with an
/// underscore. Test that it is identical to the corresponding constant `Symbol`
/// object and to the same symbol literal in another library.
/// @author sgrekhov22@gmail.com

import '../../../Utils/expect.dart';
import 'symbols_lib.dart';

main() {
  const CheckIdentical(const Symbol('foo._bar'), #foo._bar);
  const CheckIdentical(const Symbol('foo._bar.baz'), #foo._bar.baz);
  const CheckIdentical(const Symbol('foo._bar._baz'), #foo._bar._baz);
  const CheckIdentical(libLibraryName1, #foo._bar);

  Expect.identical(const Symbol('foo._bar'), #foo._bar);
  Expect.identical(const Symbol('foo._bar.baz'), #foo._bar.baz);
  Expect.identical(const Symbol('foo._bar._baz'), #foo._bar._baz);
  Expect.identical(libLibraryName1, #foo._bar);

  if (!isMinified) {
    Expect.equals(Symbol('foo._bar'), #foo._bar);
    Expect.equals(Symbol('foo._bar.baz'), #foo._bar.baz);
  }
  Expect.notEquals(#_bar, #foo._bar);
}
