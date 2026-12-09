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
/// @description Checks that mixed `show` and `hide` combinators, three or
/// more combinators, and multiple combinators in an import directive with a
/// deferred prefix, metadata or a configurable URI produce a static warning in
/// a library where the experiment is not enabled.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=single-combinators
// @dart=3.14

import '../../Utils/expect.dart';
import 'single_combinators_lib.dart' show a, b hide b;
//                                   ^^^^^^^^^^^^^^^^
// [analyzer] STATIC_WARNING.MULTIPLE_COMBINATORS_DEPRECATED
import 'single_combinators_lib.dart' as p1 hide a show b, c;
//                                         ^^^^^^^^^^^^^^^^
// [analyzer] STATIC_WARNING.MULTIPLE_COMBINATORS_DEPRECATED
import 'single_combinators_lib.dart' as p2 show a, b, c show b, c hide c;
//                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
// [analyzer] STATIC_WARNING.MULTIPLE_COMBINATORS_DEPRECATED
import 'single_combinators_lib.dart' deferred as p3 show a, D hide a;
//                                                  ^^^^^^^^^^^^^^^^
// [analyzer] STATIC_WARNING.MULTIPLE_COMBINATORS_DEPRECATED
@deprecated
import 'single_combinators_lib.dart' as p4 hide a hide b;
//                                         ^^^^^^^^^^^^^
// [analyzer] STATIC_WARNING.MULTIPLE_COMBINATORS_DEPRECATED
import 'single_combinators_lib.dart'
    if (dart.library.io) 'single_combinators_lib.dart' as p5 show a show a, b;
//                                                           ^^^^^^^^^^^^^^^^
// [analyzer] STATIC_WARNING.MULTIPLE_COMBINATORS_DEPRECATED

main() async {
  Expect.equals('a', a);
  Expect.equals('b', p1.b);
  Expect.equals('c', p1.c());
  Expect.equals('b', p2.b);
  await p3.loadLibrary();
  Expect.equals('D', p3.D().id);
  Expect.equals('c', p4.c());
  Expect.equals('a', p5.a);
}
