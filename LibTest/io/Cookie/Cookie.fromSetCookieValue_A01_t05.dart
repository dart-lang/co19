// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Cookie.fromSetCookieValue(String value)
/// Creates a new cookie by parsing a header value from a 'set-cookie' header.
///
/// @description Checks that it is a run-time error if there is no `=` after the
/// cookie name, or if the name or the value contains invalid characters.
/// @author sgrekhov22@gmail.com

import "dart:io";

import "../../../Utils/expect.dart";

main() {
  for (var header in [
    "",
    "cname",
    "cname; Secure",
    "cname; Path=/",
    " =cvalue",
    "c name=cvalue",
    "c@name=cvalue",
    "cname=c value",
    "cname=c,value",
    'cname=c"value',
    r"cname=c\value",
  ]) {
    Expect.throws(
      () {
        Cookie.fromSetCookieValue(header);
      },
      null,
      "Exception expected for '$header'",
    );
  }
}
