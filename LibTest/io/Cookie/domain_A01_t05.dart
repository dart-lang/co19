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
/// @description Checks that it is a run-time error to set the domain to a value
/// with a character other than an ASCII letter, a digit, `-` or `.`, and that
/// the previous value is preserved.
/// @author sgrekhov22@gmail.com

import "dart:io";

import "../../../Utils/expect.dart";

final validCharacter = RegExp(r"[a-zA-Z0-9.\-]");

main() {
  Cookie cookie = Cookie("cname", "cvalue");
  cookie.domain = "dart.dev";

  for (var c in [
    for (int i = 0; i <= 0xFF; i++) String.fromCharCode(i),
    "\u0416",
    "\u{1F36A}",
  ]) {
    if (validCharacter.hasMatch(c)) continue;
    Expect.throws(
      () {
        cookie.domain = "a${c}b";
      },
      null,
      "Exception expected for ${c.codeUnits}",
    );
    Expect.equals("dart.dev", cookie.domain);
  }
}
