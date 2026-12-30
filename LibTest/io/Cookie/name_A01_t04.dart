// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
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
/// @description Checks that it is a run-time error to set the name to a value
/// with a non-ASCII character, and that the previous name is preserved.
/// @author sgrekhov22@gmail.com

import "dart:io";

import "../../../Utils/expect.dart";

main() {
  Cookie cookie = Cookie("cname", "cvalue");
  for (var c in ["\u0080", "\u00E9", "\u0416", "\u{1F36A}"]) {
    for (var name in [c, "a${c}b"]) {
      Expect.throws(() {
        cookie.name = name;
      });
      Expect.equals("cname", cookie.name);
    }
  }
}
