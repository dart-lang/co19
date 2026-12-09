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
/// @description Checks that multiple combinators in an export directive
/// produce a static warning in a library where the experiment is not enabled.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=single-combinators
// @dart=3.14

export 'single_combinators_lib.dart' show a, b show a;
//                                   ^^^^^^^^^^^^^^^^
// [analyzer] STATIC_WARNING.MULTIPLE_COMBINATORS_DEPRECATED
export 'single_combinators_lib.dart' hide a hide b;
//                                   ^^^^^^^^^^^^^
// [analyzer] STATIC_WARNING.MULTIPLE_COMBINATORS_DEPRECATED

main() {}
