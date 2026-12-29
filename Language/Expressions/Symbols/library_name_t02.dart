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
/// non-private symbol if its first identifier begins with an underscore. Test
/// that it is identical to the corresponding constant `Symbol` object and to
/// the same symbol literal in another library.
/// @author sgrekhov22@gmail.com
/// @issue 34592,65244

import '../../../Utils/expect.dart';
import 'symbols_lib.dart';

main() {
  const CheckIdentical(const Symbol('_foo.bar'), #_foo.bar);
  const CheckIdentical(const Symbol('_foo._bar'), #_foo._bar);
  const CheckIdentical(libLibraryName2, #_foo.bar);
  const CheckIdentical(libLibraryName3, #_._bar);

  Expect.identical(const Symbol('_foo.bar'), #_foo.bar);
  Expect.identical(const Symbol('_foo._bar'), #_foo._bar);
  Expect.identical(libLibraryName2, #_foo.bar);
  Expect.identical(libLibraryName3, #_._bar);

  if (!isMinified) {
    Expect.equals(Symbol('_foo.bar'), #_foo.bar);
    Expect.equals(Symbol('_foo._bar'), #_foo._bar);
  }
}
