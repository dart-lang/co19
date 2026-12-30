// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion String? domain
/// getter/setter pair
/// The domain that the cookie applies to.
///
/// The allowed characters in a cookie domain are the ASCII letters, digits,
/// `-` and `.`. The domain must not end with `.`, and a leading `.` is
/// ignored.
///
/// @description Checks that leading `.` is ignored.
/// @author sgrekhov22@gmail.com
/// @issue 65352

import "dart:io";

import "../../../Utils/expect.dart";

main() {
  Cookie cookie = Cookie("name", "value");
  cookie.domain = ".dart.dev";
  Expect.equals("dart.dev", cookie.domain);
}
