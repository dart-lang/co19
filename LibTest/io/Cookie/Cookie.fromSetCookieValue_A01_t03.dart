// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Cookie.fromSetCookieValue(String value)
/// Creates a new cookie by parsing a header value from a 'set-cookie' header.
///
/// @description Checks that all attributes are parsed, that attribute names are
/// case-insensitive, and that whitespace around names and values is removed.
/// @author sgrekhov22@gmail.com

import "dart:io";

import "../../../Utils/expect.dart";

main() {
  for (var header in [
    "cname=cvalue; Expires=Mon, 17 Jul 2017 16:06:00 GMT; Max-Age=10; "
        "Domain=dart.dev; Path=/path; Secure; HttpOnly; SameSite=Lax",
    "cname=cvalue; EXPIRES=Mon, 17 Jul 2017 16:06:00 GMT; max-age=10; "
        "dOMAIN=dart.dev; PATH=/path; secure; HTTPONLY; samesite=Lax",
    "\t cname\t=\tcvalue ;Expires = Mon, 17 Jul 2017 16:06:00 GMT ; "
        "Max-Age\t=\t10\t;  Domain = dart.dev ;Path = /path ; Secure ;"
        "\tHttpOnly\t; SameSite = Lax ",
  ]) {
    Cookie cookie = Cookie.fromSetCookieValue(header);
    Expect.equals("cname", cookie.name);
    Expect.equals("cvalue", cookie.value);
    Expect.equals(DateTime.utc(2017, 7, 17, 16, 6), cookie.expires);
    Expect.equals(10, cookie.maxAge);
    Expect.equals("dart.dev", cookie.domain);
    Expect.equals("/path", cookie.path);
    Expect.isTrue(cookie.secure);
    Expect.isTrue(cookie.httpOnly);
    Expect.equals(SameSite.lax, cookie.sameSite);
  }
}
