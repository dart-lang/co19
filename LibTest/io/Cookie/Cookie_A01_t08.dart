// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Cookie(String name, String value)
/// Creates a new cookie setting the name and value.
///
/// [name] and [value] must be composed of valid characters according to RFC
/// 6265.
///
/// By default the value of `httpOnly` will be set to `true`.
///
/// @description Checks that it is a run-time error if the cookie value contains
/// a character which is not allowed, even if the value is quoted.
/// @author sgrekhov22@gmail.com

import "dart:io";

import "../../../Utils/expect.dart";

final invalidCharacters = [
  // CTL characters and space
  for (int i = 0; i <= 0x20; i++) String.fromCharCode(i),
  '"',
  ",",
  ";",
  r"\",
  // Del
  "\u007F",
  // Non-ASCII characters
  "\u0080",
  "\u00E9",
  "\u0416",
  "\u{1F36A}",
];

main() {
  for (var c in invalidCharacters) {
    for (var value in [c, "a${c}b", '"a${c}b"']) {
      Expect.throws(
        () {
          Cookie("cname", value);
        },
        null,
        "Exception expected for ${value.codeUnits}",
      );
    }
  }
}
