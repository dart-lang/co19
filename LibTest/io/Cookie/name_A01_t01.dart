// Copyright (c) 2017, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion String name
/// getter/setter pair
/// The name of the cookie.
///
/// Must be a `token` as specified in RFC 6265.
///
/// The allowed characters in a `token` are the visible ASCII characters,
/// U+0021 (`!`) through U+007E (`~`), except the separator characters:
/// `(`, `)`, `<`, `>`, `@`, `,`, `;`, `:`, `\`, `"`, `/`, `[`, `]`, `?`, `=`,
/// `{`, and `}`.
///
/// @description Checks that this property gets and sets the name.
/// @author sgrekhov@unipro.ru

import "dart:io";
import "../../../Utils/expect.dart";

main() {
  Cookie cookie = new Cookie.fromSetCookieValue(" cname = cval; " +
      "Domain=dartlang.org");
  Expect.equals("cname", cookie.name);

  cookie.name = "cname2";
  Expect.equals("cname2", cookie.name);
  Expect.throws(() {
    cookie.name = "";
  });
  Expect.equals("cname2", cookie.name);
}
