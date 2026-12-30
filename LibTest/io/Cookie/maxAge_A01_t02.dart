// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion int? maxAge
/// getter/setter pair
/// The number of seconds until the cookie expires. A zero or negative value
/// means the cookie has expired.
///
/// @description Checks that this property is `null` if there is no `Max-Age`
/// attribute, that it can be set to `null`, and that zero and negative values
/// are parsed.
/// @author sgrekhov22@gmail.com

import "dart:io";

import "../../../Utils/expect.dart";

main() {
  Expect.isNull(Cookie("cname", "cvalue").maxAge);
  Expect.isNull(Cookie.fromSetCookieValue("cname=cvalue").maxAge);

  Cookie cookie = Cookie.fromSetCookieValue("cname=cvalue; Max-Age=0");
  Expect.equals(0, cookie.maxAge);
  cookie = Cookie.fromSetCookieValue("cname=cvalue; Max-Age=-1");
  Expect.equals(-1, cookie.maxAge);

  cookie.maxAge = null;
  Expect.isNull(cookie.maxAge);
  Expect.isFalse(cookie.toString().contains("Max-Age"));
}
