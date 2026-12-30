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
/// Test setting unacceptable value.
/// @issue 29495
/// @author sgrekhov@unipro.ru

import "dart:io";

import "../../../Utils/expect.dart";

List<String> separators = [
  "(",
  ")",
  "<",
  ">",
  "@",
  ",",
  ";",
  ":",
  r"\",
  '"',
  "/",
  "[",
  "]",
  "?",
  "=",
  "{",
  "}",
  " ",
  "\t",
];

main() {
  Cookie cookie = Cookie.fromSetCookieValue(
    " cname = cval; Domain=dartlang.org",
  );
  Expect.equals("cname", cookie.name);

  List<String> invalidCharacters = [];

  // CTL characters
  for (int i = 0; i < 32; i++) {
    invalidCharacters.add(new String.fromCharCode(i));
  }
  // Del
  invalidCharacters.add(new String.fromCharCode(127));
  // separators
  invalidCharacters.addAll(separators);

  for (int i = 0; i < invalidCharacters.length; i++) {
    Expect.throws(() {
      cookie.name = invalidCharacters[i];
    });
    Expect.throws(() {
      cookie.name = "a${invalidCharacters[i]}b";
    });
  }

  Expect.throws(() {
    cookie.name = " cname ";
  });
}
