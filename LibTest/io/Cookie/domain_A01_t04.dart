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
/// @description Checks that ASCII letters, digits, `-` and `.` are allowed in
/// the domain, and that the domain can be set to `null`.
/// @author sgrekhov22@gmail.com

import "dart:io";

import "../../../Utils/expect.dart";

main() {
  Cookie cookie = Cookie("cname", "cvalue");
  Expect.isNull(cookie.domain);

  for (var domain in [
    "abcdefghijklmnopqrstuvwxyz",
    "ABCDEFGHIJKLMNOPQRSTUVWXYZ",
    "a0123456789",
    "my-site.dart.dev",
    "127.0.0.1",
  ]) {
    cookie.domain = domain;
    Expect.equals(domain, cookie.domain);
  }

  cookie.domain = null;
  Expect.isNull(cookie.domain);
}
