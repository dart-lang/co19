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
/// @description Checks that it is an error to set the domain to a value with
/// leading or trailing whitespace or with a trailing `.`, and that the previous
/// value is preserved.
/// @issue 29495
/// @author sgrekhov@unipro.ru

import "dart:io";

import "../../../Utils/expect.dart";

main() {
  Cookie cookie = Cookie.fromSetCookieValue("cn=cval; Domain = dartlang.org ");
  Expect.equals("dartlang.org", cookie.domain);

  for (var domain in [
    " dart.dev ",
    " dart.dev",
    "dart.dev ",
    "\tdart.dev",
    "dart.dev.",
    ".dart.dev.",
    ".",
  ]) {
    Expect.throws(() {
      cookie.domain = domain;
    });
    Expect.equals("dartlang.org", cookie.domain);
  }
}
