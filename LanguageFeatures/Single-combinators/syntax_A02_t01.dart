// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion For libraries where the experiment is not enabled, writing
/// multiple combinators already produces a static warning
/// (`WarningCode.multipleCombinators`, to be renamed
/// `WarningCode.multipleCombinatorsDeprecated`) alerting developers that
/// multiple combinators are deprecated and will not be supported in a future
/// version of Dart.
///
/// @description Checks that multiple combinators in an import directive
/// produce a static warning in a library where the experiment is not enabled.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=single-combinators
// @dart=3.14

import '../../Utils/expect.dart';
import 'single_combinators_lib.dart' show a, c show a, c;
//                                   ^^^^^^^^^^^^^^^^^^^
// [analyzer] STATIC_WARNING.MULTIPLE_COMBINATORS_DEPRECATED
import 'single_combinators_lib.dart' as p hide a hide b;
//                                        ^^^^^^^^^^^^^
// [analyzer] STATIC_WARNING.MULTIPLE_COMBINATORS_DEPRECATED

main() {
  Expect.equals('a', a);
  Expect.equals('c', c());
  Expect.equals('c', p.c());
}
