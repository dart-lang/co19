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
/// @description Checks that it is a run-time error if the cookie name contains
/// a non-ASCII character.
/// @author sgrekhov22@gmail.com

import "dart:io";

import "../../../Utils/expect.dart";

main() {
  for (var c in ["\u0080", "\u00E9", "\u0416", "\u{1F36A}"]) {
    for (var name in [c, "a${c}b"]) {
      Expect.throws(() {
        Cookie(name, "v");
      });
    }
  }
}
