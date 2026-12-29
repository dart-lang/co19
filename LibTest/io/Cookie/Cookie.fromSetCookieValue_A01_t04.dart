// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Cookie.fromSetCookieValue(String value)
/// Creates a new cookie by parsing a header value from a 'set-cookie' header.
///
/// @description Checks that unrecognized attributes are ignored, that
/// attributes which are not present have default values, and that the last one
/// of repeated attributes is used.
/// @author sgrekhov22@gmail.com

import "dart:io";

import "../../../Utils/expect.dart";

main() {
  Cookie cookie = Cookie.fromSetCookieValue("cname=cvalue; Foo=bar; Baz");
  Expect.equals("cname", cookie.name);
  Expect.equals("cvalue", cookie.value);
  Expect.isNull(cookie.expires);
  Expect.isNull(cookie.maxAge);
  Expect.isNull(cookie.domain);
  Expect.isNull(cookie.path);
  Expect.isFalse(cookie.secure);
  Expect.isFalse(cookie.httpOnly);
  Expect.isNull(cookie.sameSite);

  cookie = Cookie.fromSetCookieValue(
    "cname=cvalue; Path=/1; Max-Age=1; Path=/2; Max-Age=2",
  );
  Expect.equals("/2", cookie.path);
  Expect.equals(2, cookie.maxAge);
}
