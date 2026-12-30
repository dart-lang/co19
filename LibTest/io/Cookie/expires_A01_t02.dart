// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion DateTime? expires
/// getter/setter pair
/// The time at which the cookie expires.
///
/// @description Checks that this property is `null` if there is no `Expires`
/// attribute, and that it can be set to `null`.
/// @author sgrekhov22@gmail.com

import "dart:io";

import "../../../Utils/expect.dart";

main() {
  Expect.isNull(Cookie("cname", "cvalue").expires);

  Cookie cookie = Cookie.fromSetCookieValue("cname=cvalue");
  Expect.isNull(cookie.expires);

  cookie.expires = DateTime.utc(2017, 7, 17, 16, 6);
  Expect.isNotNull(cookie.expires);
  cookie.expires = null;
  Expect.isNull(cookie.expires);
  Expect.isFalse(cookie.toString().contains("Expires"));
}
