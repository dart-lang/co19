// Copyright (c) 2017, the Dart project authors.  Please see the AUTHORS file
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
/// @description Checks that this property gets and sets the domain
/// @author sgrekhov@unipro.ru

import "dart:io";
import "../../../Utils/expect.dart";

main() {
  Cookie cookie = new Cookie.fromSetCookieValue("cn=cval; Domain=dartlang.org");
  Expect.equals("dartlang.org", cookie.domain);

  cookie.domain = "xxx";
  Expect.equals("xxx", cookie.domain);
  cookie.domain = "";
  Expect.equals("", cookie.domain);
}
