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
/// @description Checks that all characters of a `token` are allowed in the
/// name.
/// @author sgrekhov22@gmail.com

import "dart:io";

import "../../../Utils/expect.dart";

const validCharacters =
    r"!#$%&'*+-.0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ^_`"
    "abcdefghijklmnopqrstuvwxyz|~";

main() {
  Cookie cookie = Cookie("cname", "cvalue");
  for (var name in [...validCharacters.split(""), validCharacters]) {
    cookie.name = name;
    Expect.equals(name, cookie.name);
  }
}
