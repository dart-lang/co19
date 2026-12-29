// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Cookie.fromSetCookieValue(String value)
/// Creates a new cookie by parsing a header value from a 'set-cookie' header.
///
/// @description Checks that the value starts after the first `=`, and that
/// quotes are a part of the value.
/// @author sgrekhov22@gmail.com

import "dart:io";

import "../../../Utils/expect.dart";

main() {
  Expect.equals("b=c", Cookie.fromSetCookieValue("cname=b=c").value);
  Expect.equals("=", Cookie.fromSetCookieValue("cname==; Path=/").value);
  Expect.equals('"b"', Cookie.fromSetCookieValue('cname="b"').value);
  Expect.equals('""', Cookie.fromSetCookieValue('cname=""; Path=/').value);
}
