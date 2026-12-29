// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Cookie.fromSetCookieValue(String value)
/// Creates a new cookie by parsing a header value from a 'set-cookie' header.
///
/// @description Checks that an empty cookie value is allowed (see
/// `cookie-value` in RFC 6265, section 4.1.1).
/// @author sgrekhov22@gmail.com
/// @issue 65353

import "dart:io";

import "../../../Utils/expect.dart";

main() {
  for (var header in ["cname=;", "cname=; Path=/", "cname= ", "cname="]) {
    Cookie cookie = Cookie.fromSetCookieValue(header);
    Expect.equals("cname", cookie.name);
    Expect.equals("", cookie.value);
  }
}
