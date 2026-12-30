// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion DateTime? expires
/// getter/setter pair
/// The time at which the cookie expires.
///
/// @description Checks that all date formats listed in RFC 2616, section 3.3.1,
/// are parsed according to the algorithm from RFC 6265, section 5.1.1.
/// @author sgrekhov22@gmail.com

import "dart:io";

import "../../../Utils/expect.dart";

main() {
  DateTime expected = DateTime.utc(1994, 11, 6, 8, 49, 37);
  for (var date in [
    "Sun, 06 Nov 1994 08:49:37 GMT",
    "Sunday, 06-Nov-94 08:49:37 GMT",
    "Sun Nov  6 08:49:37 1994",
  ]) {
    Cookie cookie = Cookie.fromSetCookieValue("cname=cvalue; Expires=$date");
    Expect.equals(expected, cookie.expires);
  }
}
